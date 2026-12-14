import { getAuth, type UserRecord } from "firebase-admin/auth";
import { FieldValue } from "firebase-admin/firestore";
import { HttpsError, onCall } from "firebase-functions/v2/https";
import { z } from "zod";

import { adminUrl } from "../shared/appConfig";
import { writeAudit } from "../shared/audit";
import { db } from "../shared/config";
import type { StaffRole } from "../shared/constants";
import { parseInput, requireAdmin, requireAuth } from "../shared/guards";
import { notifyUser } from "../shared/notify";
import { inviteRef } from "./staffInvites";

export const SetUserRoleInput = z
  .object({
    uid: z.string().min(1).optional(),
    email: z.string().trim().toLowerCase().pipe(z.email()).optional(),
    role: z.enum(["admin", "moderator", "none"]),
  })
  .refine((v) => (v.uid === undefined) !== (v.email === undefined), {
    message: "Indiquer soit l'identifiant, soit l'adresse e-mail.",
  });

const roleOf = (user: UserRecord) => (user.customClaims?.role as string | undefined) ?? "none";

/** Pose le custom claim, la copie lisible dans Firestore et la ligne d'audit. */
async function applyRole(user: UserRecord, role: StaffRole | "none", actorUid: string) {
  const previous = roleOf(user);
  const { role: _old, ...otherClaims } = user.customClaims ?? {};
  await getAuth().setCustomUserClaims(user.uid, role === "none" ? otherClaims : { ...otherClaims, role });

  // Copie lisible dans Firestore pour lister l'équipe dans le back-office.
  const batch = db.batch();
  batch.set(
    db.collection("users").doc(user.uid),
    { staffRole: role === "none" ? null : role, updatedAt: FieldValue.serverTimestamp() },
    { merge: true },
  );
  if (user.email) batch.delete(inviteRef(user.email));
  if (role !== "none" && role !== previous) {
    notifyUser(batch, user.uid, {
      title: "Équipe ZAKA",
      body: `Vous êtes maintenant ${role === "admin" ? "administrateur" : "modérateur"} de ZAKA.`,
      link: adminUrl(),
    });
  }
  writeAudit(batch, {
    actorUid,
    action: "user.setRole",
    targetRef: `users/${user.uid}`,
    before: { role: previous },
    after: { role },
  });
  await batch.commit();
}

/**
 * Donne ou retire un rôle staff (custom claim `role`), à partir d'un compte
 * (`uid`) ou d'une adresse e-mail. Réservé aux admins. Un admin ne peut pas
 * modifier son propre rôle, pour éviter de se bloquer.
 *
 * Par e-mail, le rôle n'est posé tout de suite que si l'adresse est confirmée.
 * Sinon n'importe qui pourrait créer un compte avec l'adresse d'un futur admin
 * et recevoir ses droits : le rôle attend dans `staffInvites`, et la personne
 * l'obtient en ouvrant le back-office (claimStaffInvite).
 */
export const setUserRole = onCall(async (request) => {
  const adminUid = requireAdmin(request);
  const { uid, email, role } = parseInput(SetUserRoleInput, request.data);

  const auth = getAuth();
  const user = await (uid !== undefined ? auth.getUser(uid) : auth.getUserByEmail(email!)).catch(
    (e: { code?: string }) => {
      if (e.code === "auth/user-not-found") return null;
      throw e;
    },
  );
  if (!user && uid !== undefined) throw new HttpsError("not-found", "Utilisateur introuvable.");
  if (user?.uid === adminUid) {
    throw new HttpsError("failed-precondition", "Vous ne pouvez pas modifier votre propre rôle.");
  }

  // Retrait, confirmation d'un rôle existant ou adresse confirmée : effet immédiat.
  if (user && (role === "none" || user.emailVerified || roleOf(user) !== "none")) {
    await applyRole(user, role, adminUid);
    return { role, status: "granted" };
  }

  const address = email ?? user?.email?.toLowerCase();
  if (!address) throw new HttpsError("failed-precondition", "Ce compte n'a pas d'adresse e-mail.");
  const ref = inviteRef(address);
  const batch = db.batch();
  if (role === "none") batch.delete(ref);
  else {
    batch.set(ref, {
      email: address,
      role,
      invitedBy: adminUid,
      createdAt: FieldValue.serverTimestamp(),
    });
  }
  writeAudit(batch, {
    actorUid: adminUid,
    action: role === "none" ? "staffInvite.cancel" : "staffInvite.create",
    targetRef: ref.path,
    after: { role },
  });
  await batch.commit();
  return { role, status: role === "none" ? "cancelled" : "pending", hasAccount: user !== null };
});

/**
 * Appelée par le back-office quand le jeton de la personne connectée ne porte
 * pas de rôle : lui donne celui qui l'attend, si son adresse est confirmée.
 */
export const claimStaffInvite = onCall(async (request) => {
  const uid = requireAuth(request);
  // Fiche à jour : le jeton de l'appelant peut dater d'avant la confirmation.
  const user = await getAuth().getUser(uid);
  // Rôle donné pendant que la personne était connectée : son jeton est à renouveler.
  if (roleOf(user) !== "none") return { status: "granted", role: roleOf(user) };
  if (!user.email) return { status: "none" };
  if (!user.emailVerified) return { status: "unverified" };

  const invite = await inviteRef(user.email).get();
  if (!invite.exists) return { status: "none" };
  const role = invite.get("role") as StaffRole;
  await applyRole(user, role, invite.get("invitedBy") as string);
  return { status: "granted", role };
});
