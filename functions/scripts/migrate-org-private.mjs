// Déplace les coordonnées, données légales et pièces des organisations vers
// `organizations/{orgId}/private/details` (le document principal est public).
// Sans effet sur une organisation déjà migrée : le script peut être relancé.
//
// Compiler d'abord (npm run build). Sur les émulateurs (par défaut) :
//   node scripts/migrate-org-private.mjs            (simulation)
//   node scripts/migrate-org-private.mjs --apply
// Sur un vrai projet, en PowerShell : mêmes variables que scripts/set-role.mjs.
if (process.env.USE_EMULATORS !== "false") {
  process.env.FIRESTORE_EMULATOR_HOST ??= "127.0.0.1:8080";
  process.env.GCLOUD_PROJECT ??= "demo-zaka";
}
const apply = process.argv.includes("--apply");
console.log(`Projet : ${process.env.GCLOUD_PROJECT}${apply ? "" : " (simulation)"}`);

// Initialise firebase-admin, comme les fonctions.
const { default: config } = await import("../lib/shared/config.js");
const { default: details } = await import("../lib/organizations/privateDetails.js");
const { FieldValue } = await import("firebase-admin/firestore");
const { db } = config;

let migrated = 0;
const orgs = await db.collection("organizations").get();
for (const { ref } of orgs.docs) {
  const done = await db.runTransaction(async (tx) => {
    const split = details.splitLegacyOrg((await tx.get(ref)).data());
    if (!split) return false;
    if (apply) {
      tx.set(details.orgPrivateRef(ref.id), { ...split.private, updatedAt: FieldValue.serverTimestamp() }, { merge: true });
      tx.update(ref, { ...split.public, legal: FieldValue.delete() });
    }
    return true;
  });
  if (done) migrated++;
  // Pas de nom ni de coordonnées dans la sortie.
  console.log(`${ref.id} : ${done ? (apply ? "migrée" : "à migrer") : "déjà séparée"}`);
}
console.log(`${migrated} organisation(s) sur ${orgs.size}.`);
