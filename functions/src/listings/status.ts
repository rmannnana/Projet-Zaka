import { z } from "zod";

import { DayString } from "../bookings/stay";
import type { OrgType } from "../organizations/schema";
import type { StaffRole } from "../shared/constants";

export const ListingKinds = ["hotel", "property", "project"] as const;
export type ListingKind = (typeof ListingKinds)[number];

export const listingCollection: Record<ListingKind, string> = {
  hotel: "hotels",
  property: "properties",
  project: "projects",
};

/** Hôtel : comptes hôtels ; programme : promoteurs ; bien : particuliers, agences, promoteurs. */
export function kindFitsOrg(kind: ListingKind, orgType: OrgType): boolean {
  if (kind === "hotel") return orgType === "hotel";
  if (kind === "project") return orgType === "developer";
  return orgType !== "hotel";
}

/** Statuts visibles des visiteurs (mêmes listes que firestore.rules). */
export const publicStatuses: Record<ListingKind, readonly string[]> = {
  hotel: ["published"],
  property: ["published", "under_offer"],
  project: ["published", "in_progress", "delivered"],
};

/** Statuts qui comptent dans la limite d'annonces publiées du plan. */
export const countedStatuses: Record<ListingKind, readonly string[]> = {
  hotel: ["published"],
  property: ["published", "under_offer", "pending_review"],
  project: ["published", "in_progress", "delivered"],
};

const publishableFrom: Record<ListingKind, readonly string[]> = {
  hotel: ["draft", "inactive"],
  property: ["draft", "inactive", "rejected", "rented", "sold"],
  project: ["draft", "inactive"],
};

/**
 * Statut obtenu en publiant. Un bien à louer ou à vendre attend toujours
 * l'approbation de ZAKA, quel que soit le publieur ; un hôtel ou un programme
 * est mis en ligne directement. null : publication impossible.
 */
export function publishTarget(kind: ListingKind, status: string): "published" | "pending_review" | null {
  // Sous offre → de nouveau disponible : le contenu n'a pas changé, pas de nouvelle validation.
  if (kind === "property" && status === "under_offer") return "published";
  if (!publishableFrom[kind].includes(status)) return null;
  return kind === "property" ? "pending_review" : "published";
}

export type InspectionAction = "request" | "cancel" | "report";

/**
 * Visite sur place d'un bien en attente de validation. [inspection] est l'état
 * de la visite en cours ("requested", "done") ou null. Renvoie ce qui empêche
 * l'action, ou null.
 */
export function inspectionProblem(
  action: InspectionAction,
  listingStatus: string,
  inspection: string | null,
  role: StaffRole,
): string | null {
  if (listingStatus !== "pending_review") return "Cette annonce n'est plus en attente de validation.";
  if (action === "request") {
    return inspection === "requested" ? "Une visite sur place est déjà demandée pour cette annonce." : null;
  }
  if (inspection !== "requested") return "Aucune visite sur place n'est en attente pour cette annonce.";
  if (action === "cancel" && role !== "admin") return "Seul un administrateur peut annuler une visite sur place.";
  return null;
}

/** Une annonce ne s'approuve pas tant qu'une visite demandée n'a pas son compte rendu. */
export function approvalProblem(inspection: string | null): string | null {
  return inspection === "requested"
    ? "Une visite sur place est demandée : attendez son compte rendu, ou annulez la visite."
    : null;
}

/** Contenu minimal d'une annonce publiée. Renvoie ce qui manque, ou null. */
export function missingContent(kind: ListingKind, d: Record<string, unknown>): string | null {
  const photos = Array.isArray(d.photos) ? d.photos.length : 0;
  const price = (d.price as { amount?: number } | undefined)?.amount ?? 0;
  if (kind === "hotel") {
    if (!d.name || !d.city) return "Indiquez le nom et la ville de l'hôtel.";
    if (!d.minPricePerNight) return "Ajoutez au moins un type de chambre actif, avec son prix.";
  } else if (kind === "property") {
    if (!d.title || !d.city) return "Indiquez le titre et la ville du bien.";
    if (price <= 0) return "Indiquez le prix du bien.";
  } else if (!d.title || !d.city) {
    return "Indiquez le nom et la ville du programme.";
  }
  if (photos === 0) return "Ajoutez au moins une photo.";
  return null;
}

/** Limite du plan : null = illimité. */
export function limitProblem(published: number, max: number | null): string | null {
  if (max === null || published < max) return null;
  if (max === 0) return "Votre plan ne permet pas de publier d'annonce. Choisissez un abonnement.";
  const s = max > 1 ? "s" : "";
  return (
    `Votre plan permet ${max} annonce${s} publiée${s} à la fois. ` +
    "Retirez une annonce ou passez à un plan supérieur."
  );
}

export function featuredProblem(featured: number, max: number): string | null {
  if (featured < max) return null;
  if (max === 0) return "Votre plan ne comprend pas de mise en avant. Choisissez un abonnement.";
  const s = max > 1 ? "s" : "";
  return `Votre plan permet ${max} annonce${s} mise${s} en avant.`;
}

export const listingTitle = (d: Record<string, unknown>) =>
  (d.name as string | undefined) ?? (d.title as string | undefined) ?? "Annonce";

export const ListingRef = z.object({ kind: z.enum(ListingKinds), id: z.string().min(1) });

export const ReviewListingInput = ListingRef.extend({
  decision: z.enum(["publish", "reject"]),
  note: z.string().trim().max(1000).optional(),
});

/** Visite sur place : demande (consigne facultative), annulation ou compte rendu. */
export const InspectListingInput = z.discriminatedUnion("action", [
  z.object({
    id: z.string().min(1),
    action: z.literal("request"),
    instructions: z.string().trim().max(1000).optional(),
  }),
  z.object({ id: z.string().min(1), action: z.literal("cancel") }),
  z.object({
    id: z.string().min(1),
    action: z.literal("report"),
    visitedOn: DayString,
    favorable: z.boolean(),
    report: z.string().trim().min(10).max(3000),
  }),
]);

export const ModerateListingInput = ListingRef.extend({
  decision: z.enum(["suspend", "reinstate"]),
  note: z.string().trim().max(1000).optional(),
});

export const SetFeaturedInput = ListingRef.extend({ featured: z.boolean() });
