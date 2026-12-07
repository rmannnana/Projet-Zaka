import { FieldValue } from "firebase-admin/firestore";
import { onDocumentUpdated, onDocumentWritten } from "firebase-functions/v2/firestore";

import { adminUrl } from "../shared/appConfig";
import { db } from "../shared/config";
import { money } from "../shared/format";
import { notifyUser, staffUids } from "../shared/notify";
import { ListingKinds, listingCollection, listingTitle, publicStatuses } from "./status";

/**
 * Bien en ligne modifié par son publieur : les règles Firestore le renvoient en
 * validation. Il reprend sa place dans la file d'attente et l'équipe est prévenue
 * (un premier envoi passe par publishListing, qui s'en charge lui-même).
 */
export const onPropertyUpdated = onDocumentUpdated("properties/{propertyId}", async (event) => {
  const before = event.data?.before.data();
  const after = event.data?.after.data();
  if (!before || !after) return;
  if (after.status !== "pending_review" || !publicStatuses.property.includes(before.status)) return;

  const staff = await staffUids();
  const batch = db.batch();
  batch.update(event.data!.after.ref, { submittedAt: FieldValue.serverTimestamp() });
  for (const uid of staff) {
    notifyUser(batch, uid, {
      title: "Annonce modifiée à valider",
      body:
        `${after.orgName ?? "Un publieur"} a modifié « ${listingTitle(after)} » : ` +
        "l'annonce est retirée du site jusqu'à votre décision.",
      link: `${adminUrl()}/annonces`,
    });
  }
  await batch.commit();
});

/**
 * Prix « à partir de » et capacité maximale d'un hôtel, recalculés à chaque
 * modification d'un type de chambre (servent aux filtres de recherche).
 */
export const onRoomTypeWritten = onDocumentWritten("hotels/{hotelId}/roomTypes/{roomTypeId}", async (event) => {
  const hotelRef = db.collection("hotels").doc(event.params.hotelId);
  const rooms = await hotelRef.collection("roomTypes").where("active", "==", true).get();
  const prices = rooms.docs
    .map((d) => d.get("pricePerNight.amount"))
    .filter((p): p is number => typeof p === "number" && p > 0);
  const guests = rooms.docs.map((d) => (d.get("capacityAdults") ?? 0) + (d.get("capacityChildren") ?? 0));
  if (!(await hotelRef.get()).exists) return;
  await hotelRef.update({
    minPricePerNight: prices.length ? money(Math.min(...prices)) : null,
    maxGuests: guests.length ? Math.max(...guests) : 0,
    roomTypesCount: rooms.size,
  });
});

/** Prix « à partir de » et lots disponibles d'un programme, recalculés à chaque modification d'un lot. */
export const onUnitWritten = onDocumentWritten("projects/{projectId}/units/{unitId}", async (event) => {
  const projectRef = db.collection("projects").doc(event.params.projectId);
  const units = await projectRef.collection("units").get();
  const available = units.docs.filter((d) => d.get("status") === "available");
  const prices = available
    .map((d) => d.get("price.amount"))
    .filter((p): p is number => typeof p === "number" && p > 0);
  if (!(await projectRef.get()).exists) return;
  await projectRef.update({
    priceFrom: prices.length ? money(Math.min(...prices)) : null,
    unitsCount: units.size,
    unitsAvailable: available.length,
  });
});

/**
 * Compte pro suspendu (ou données effacées) : ses annonces sont retirées ;
 * elles reviennent dans leur état précédent quand le compte est rétabli.
 */
export async function setOrgListingsSuspended(orgId: string, suspended: boolean) {
  const writer = db.bulkWriter();
  for (const kind of ListingKinds) {
    const collection = db.collection(listingCollection[kind]);
    const snap = suspended
      ? await collection.where("orgId", "==", orgId).get()
      : await collection.where("orgId", "==", orgId).where("suspendedWithOrg", "==", true).get();
    for (const doc of snap.docs) {
      if (suspended) {
        if (doc.get("status") === "suspended") continue;
        writer.update(doc.ref, {
          status: "suspended",
          previousStatus: doc.get("status"),
          suspendedWithOrg: true,
          featured: false,
          updatedAt: FieldValue.serverTimestamp(),
        });
      } else {
        writer.update(doc.ref, {
          status: doc.get("previousStatus") ?? "inactive",
          previousStatus: null,
          suspendedWithOrg: FieldValue.delete(),
          updatedAt: FieldValue.serverTimestamp(),
        });
      }
    }
  }
  await writer.close();
}
