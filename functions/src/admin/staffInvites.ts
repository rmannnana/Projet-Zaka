import { createHash } from "node:crypto";

import { db } from "../shared/config";

/**
 * Rôle en attente pour une adresse e-mail (`staffInvites/{id}`) : la personne
 * n'a pas encore de compte, ou n'a pas confirmé son adresse. L'identifiant est
 * une empreinte de l'adresse, pour ne pas l'écrire en clair dans le journal.
 */
export function inviteId(email: string): string {
  return createHash("sha256").update(email.trim().toLowerCase()).digest("hex");
}

export function inviteRef(email: string) {
  return db.collection("staffInvites").doc(inviteId(email));
}
