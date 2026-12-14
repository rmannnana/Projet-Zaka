import { db } from "../shared/config";

/**
 * Partie privée d'une organisation (`organizations/{orgId}/private/details`) :
 * téléphone, e-mail, adresse, identifiants légaux, pièces et motifs de
 * décision. Lue par ses membres et l'équipe ZAKA seulement. Le document
 * `organizations/{orgId}`, public, ne garde que le nom, la présentation, la
 * ville, le pays et le statut.
 */
export function orgPrivateRef(orgId: string) {
  return db.collection("organizations").doc(orgId).collection("private").doc("details");
}

type Fields = Record<string, unknown>;

/** Enlève les valeurs absentes (Firestore refuse `undefined`). */
const compact = (fields: Fields) =>
  Object.fromEntries(Object.entries(fields).filter(([, v]) => v !== undefined));

/** Sépare les coordonnées : ville et pays publics, le reste privé. */
export function splitContact(contact: Fields = {}) {
  const { city, country, ...rest } = contact;
  return { public: compact({ city, country }), private: compact(rest) };
}

/**
 * Sépare un ancien document d'organisation, qui contenait tout, entre sa
 * partie publique et sa partie privée. Renvoie null s'il est déjà séparé.
 */
export function splitLegacyOrg(org: Fields) {
  const contact = splitContact(org.contact as Fields | undefined);
  const { status, submittedAt, ...review } = (org.verification ?? {}) as Fields;
  const legal = org.legal as Fields | undefined;
  if (!legal && Object.keys(contact.private).length === 0 && Object.keys(review).length === 0) return null;
  return {
    public: { contact: contact.public, verification: compact({ status, submittedAt }) },
    private: {
      contact: contact.private,
      ...(legal ? { legal } : {}),
      verification: { documents: {}, ...compact(review) },
    },
  };
}
