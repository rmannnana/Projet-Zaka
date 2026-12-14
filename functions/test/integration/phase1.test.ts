import { addDoc, collection, doc, serverTimestamp, updateDoc } from "firebase/firestore";
import { ref, uploadBytes } from "firebase/storage";
import { afterAll, beforeAll, describe, expect, it } from "vitest";

import { adminAuth, adminDb, client, closeClients, errorCode, suffix, type Client } from "./support";

// Parcours complet de la phase 1 sur les émulateurs (Auth, Firestore, Storage, Functions).
// Lancer avec : npm run test:integration

const pdf = new Uint8Array([37, 80, 68, 70]);

async function uploadDossier(c: Client, orgId: string) {
  const documents: Record<string, string> = {};
  for (const kind of ["ifu", "rccm", "proofOfAddress"]) {
    const path = `private/verification/${orgId}/${kind}_${Date.now()}.pdf`;
    await uploadBytes(ref(c.storage, path), pdf, { contentType: "application/pdf" });
    documents[kind] = path;
  }
  return documents;
}

let ali: Client;
let moussa: Client;
let modo: Client;
let boss: Client;
let orgId: string;

beforeAll(async () => {
  ali = await client("ali");
  moussa = await client("moussa");
  modo = await client("modo", { claims: { role: "moderator" } });
  boss = await client("boss", { claims: { role: "admin" } });
});

afterAll(closeClients);

describe("vérification d'un compte pro", () => {
  it("création de l'hôtel en brouillon", async () => {
    const result = await ali.call("createOrganization", {
      type: "hotel",
      name: "Hôtel Nazemse",
      contact: { phone: "+22670000000", city: "Ouagadougou" },
    });
    orgId = result.orgId as string;
    const org = await adminDb.doc(`organizations/${orgId}`).get();
    expect(org.get("verification.status")).toBe("draft");
    expect(org.get("contact")).toEqual({ city: "Ouagadougou", country: "BF" });
  });

  it("le dossier est refusé tant que les données légales manquent", async () => {
    const documents = await uploadDossier(ali, orgId);
    expect(await errorCode(ali.call("submitOrgVerification", { orgId, documents }))).toBe(
      "functions/failed-precondition",
    );
  });

  it("un dossier complet passe en attente et les pièces sont verrouillées", async () => {
    await updateDoc(doc(ali.db, `organizations/${orgId}/private/details`), {
      legal: { ifuNumber: "00012345A", rccmNumber: "BF-OUA-2026-B-1234", representativeName: "Ali Ouédraogo" },
    });
    const documents = await uploadDossier(ali, orgId);
    expect(await ali.call("submitOrgVerification", { orgId, documents })).toEqual({ status: "pending" });
    expect(await errorCode(uploadDossier(ali, orgId))).toBe("storage/unauthorized");
  });

  it("seul le staff décide, et un refus exige un motif", async () => {
    expect(await errorCode(ali.call("reviewOrg", { orgId, decision: "verify" }))).toBe(
      "functions/permission-denied",
    );
    expect(await errorCode(modo.call("reviewOrg", { orgId, decision: "reject" }))).toBe(
      "functions/invalid-argument",
    );
    await modo.call("reviewOrg", { orgId, decision: "reject", note: "RCCM illisible" });

    const notifications = await adminDb.collection(`users/${ali.uid}/notifications`).get();
    expect(notifications.docs.map((d) => d.get("title"))).toContain("Dossier refusé");
  });

  it("après correction, le dossier est renvoyé puis validé", async () => {
    const documents = await uploadDossier(ali, orgId);
    await ali.call("submitOrgVerification", { orgId, documents });
    expect(await modo.call("reviewOrg", { orgId, decision: "verify" })).toEqual({ status: "verified" });

    // Rien de privé dans le document public ; pièces et décision dans la partie privée.
    const org = (await adminDb.doc(`organizations/${orgId}`).get()).data()!;
    expect(org.legal).toBeUndefined();
    expect(Object.keys(org.verification).sort()).toEqual(["status", "submittedAt"]);
    const details = (await adminDb.doc(`organizations/${orgId}/private/details`).get()).data()!;
    expect(details.contact).toEqual({ phone: "+22670000000" });
    expect(details.legal.ifuNumber).toBe("00012345A");
    expect(details.verification).toMatchObject({ documents, reviewedBy: modo.uid, note: null });

    const audit = await adminDb.collection("auditLogs").where("targetRef", "==", `organizations/${orgId}`).get();
    const actions = audit.docs.map((d) => d.get("action"));
    expect(actions).toEqual(
      expect.arrayContaining(["organization.create", "organization.reject", "organization.verify"]),
    );
  });
});

describe("particulier", () => {
  it("un compte e-mail suffit : l'espace est créé vérifié d'office, un seul par personne", async () => {
    const awa = await client("awa");
    const input = {
      type: "individual_owner",
      name: "Awa K.",
      contact: { phone: "+2250701020304", city: "Abidjan", country: "CI" },
    };
    const { orgId: ownerOrg } = await awa.call("createOrganization", input);
    const org = await adminDb.doc(`organizations/${ownerOrg}`).get();
    expect(org.get("verification.status")).toBe("verified");
    expect(org.get("contact.phone")).toBeUndefined();
    const details = await adminDb.doc(`organizations/${ownerOrg}/private/details`).get();
    expect(details.get("contact.phone")).toBe("+2250701020304");
    expect(await errorCode(awa.call("createOrganization", input))).toBe("functions/already-exists");
  });
});

describe("membres et rôles", () => {
  it("le propriétaire ajoute un membre, mais ne peut pas retirer le dernier propriétaire", async () => {
    await ali.call("addOrgMember", { orgId, email: moussa.email, role: "editor" });
    const member = await adminDb.doc(`organizations/${orgId}/members/${moussa.uid}`).get();
    expect(member.get("role")).toBe("editor");
    expect(await errorCode(ali.call("removeOrgMember", { orgId, uid: ali.uid }))).toBe(
      "functions/failed-precondition",
    );
  });

  it("seul un admin attribue les rôles, et jamais à lui-même", async () => {
    expect(await errorCode(modo.call("setUserRole", { uid: moussa.uid, role: "moderator" }))).toBe(
      "functions/permission-denied",
    );
    expect(await errorCode(boss.call("setUserRole", { uid: boss.uid, role: "none" }))).toBe(
      "functions/failed-precondition",
    );
    await boss.call("setUserRole", { uid: modo.uid, role: "moderator" });
    expect((await adminAuth.getUser(modo.uid)).customClaims).toEqual({ role: "moderator" });
  });

  it("par e-mail : le rôle est immédiat si l'adresse est confirmée", async () => {
    const zoe = await client("zoe");
    await adminAuth.updateUser(zoe.uid, { emailVerified: true });
    expect(await boss.call("setUserRole", { email: zoe.email.toUpperCase(), role: "admin" })).toEqual({
      role: "admin",
      status: "granted",
    });
    expect((await adminAuth.getUser(zoe.uid)).customClaims).toEqual({ role: "admin" });
    expect((await adminDb.doc(`users/${zoe.uid}`).get()).get("staffRole")).toBe("admin");
    // Déjà connectée : le back-office apprend le rôle et renouvelle le jeton.
    expect(await zoe.call("claimStaffInvite")).toEqual({ status: "granted", role: "admin" });
    expect(await errorCode(boss.call("setUserRole", { email: boss.email, role: "none" }))).toBe(
      "functions/failed-precondition",
    );
  });

  it("par e-mail : sans adresse confirmée, le rôle attend et n'est pas donné", async () => {
    const email = `invite-${suffix}@exemple.bf`;
    expect(await boss.call("setUserRole", { email, role: "moderator" })).toEqual({
      role: "moderator",
      status: "pending",
      hasAccount: false,
    });
    // Quelqu'un s'inscrit avec cette adresse sans la confirmer : aucun droit.
    const invited = await client("invite");
    expect(invited.email).toBe(email);
    expect(await invited.call("claimStaffInvite")).toEqual({ status: "unverified" });
    expect((await adminAuth.getUser(invited.uid)).customClaims?.role).toBeUndefined();

    await adminAuth.updateUser(invited.uid, { emailVerified: true });
    expect(await invited.call("claimStaffInvite")).toEqual({ status: "granted", role: "moderator" });
    expect((await adminAuth.getUser(invited.uid)).customClaims).toEqual({ role: "moderator" });
    expect((await adminDb.collection("staffInvites").where("email", "==", email).get()).empty).toBe(true);
  });

  it("recherche d'une adresse : compte existant, adresse inconnue, rôle en attente", async () => {
    const lea = await client("lea");
    expect(await boss.call("findStaffCandidate", { email: ` ${lea.email.toUpperCase()} ` })).toMatchObject({
      exists: true,
      emailVerified: false,
      role: "none",
      isSelf: false,
      pendingRole: null,
    });
    await boss.call("setUserRole", { email: lea.email, role: "moderator" });
    expect(await boss.call("findStaffCandidate", { email: lea.email })).toMatchObject({
      role: "none",
      pendingRole: "moderator",
    });
    expect(await boss.call("findStaffCandidate", { email: boss.email })).toMatchObject({ role: "admin", isSelf: true });
    expect(await boss.call("findStaffCandidate", { email: `inconnu-${suffix}@exemple.bf` })).toEqual({
      exists: false,
      pendingRole: null,
    });
    // Ni un modérateur ni un client ne peuvent savoir qui est inscrit.
    for (const other of [modo, lea]) {
      expect(await errorCode(other.call("findStaffCandidate", { email: boss.email }))).toBe(
        "functions/permission-denied",
      );
    }
  });

  it("un rôle en attente s'annule, et personne d'autre ne l'obtient", async () => {
    const email = `annule-${suffix}@exemple.bf`;
    await boss.call("setUserRole", { email, role: "admin" });
    expect(await boss.call("setUserRole", { email, role: "none" })).toMatchObject({ status: "cancelled" });
    const cancelled = await client("annule");
    await adminAuth.updateUser(cancelled.uid, { emailVerified: true });
    expect(await cancelled.call("claimStaffInvite")).toEqual({ status: "none" });
    expect(await errorCode(cancelled.call("setUserRole", { email, role: "admin" }))).toBe("functions/permission-denied");
  });
});

describe("effacement des données personnelles", () => {
  it("bloqué si l'utilisateur est le seul propriétaire d'un compte pro", async () => {
    const req = await addDoc(collection(ali.db, "deletionRequests"), {
      uid: ali.uid,
      status: "pending",
      requestedAt: serverTimestamp(),
    });
    expect(await errorCode(modo.call("processDataDeletion", { requestId: req.id, decision: "done" }))).toBe(
      "functions/failed-precondition",
    );
  });

  it("efface le profil et le compte, et retire la personne du compte pro", async () => {
    const own = (await moussa.call("createOrganization", {
      type: "individual_owner",
      name: "Moussa",
      contact: { phone: "+22670000003", address: "Zone du Bois", city: "Ouagadougou" },
    })).orgId as string;
    await adminDb.collection("mail").add({ to: moussa.email, message: { subject: "Bonjour", text: "x" } });
    await adminDb.collection("mail").add({ to: ali.email, message: { subject: "Bonjour", text: "x" } });

    const req = await addDoc(collection(moussa.db, "deletionRequests"), {
      uid: moussa.uid,
      status: "pending",
      requestedAt: serverTimestamp(),
    });
    expect(await modo.call("processDataDeletion", { requestId: req.id, decision: "done" })).toEqual({
      status: "done",
    });

    expect((await adminDb.doc(`users/${moussa.uid}`).get()).exists).toBe(false);
    expect((await adminDb.collection("mail").where("to", "==", moussa.email).get()).empty).toBe(true);
    expect((await adminDb.collection("mail").where("to", "==", ali.email).get()).empty).toBe(false);
    expect((await adminDb.doc(`organizations/${own}/private/details`).get()).get("contact")).toEqual({});
    expect((await adminDb.doc(`organizations/${own}`).get()).get("contact")).toEqual({ country: "BF" });
    expect((await adminDb.doc(`organizations/${orgId}/members/${moussa.uid}`).get()).exists).toBe(false);
    expect(await errorCode(adminAuth.getUser(moussa.uid))).toBe("auth/user-not-found");
    expect((await adminDb.doc(`deletionRequests/${req.id}`).get()).get("status")).toBe("done");
  });
});
