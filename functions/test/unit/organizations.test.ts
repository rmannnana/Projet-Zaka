import { describe, expect, it } from "vitest";

import { SetUserRoleInput } from "../../src/admin/setUserRole";
import { inviteId } from "../../src/admin/staffInvites";
import { splitContact, splitLegacyOrg } from "../../src/organizations/privateDetails";
import { CreateOrganizationInput, initialVerificationStatus } from "../../src/organizations/schema";

describe("initialVerificationStatus", () => {
  it("un particulier est vérifié d'office, sans document", () => {
    expect(initialVerificationStatus("individual_owner")).toBe("verified");
  });

  it.each(["hotel", "agency", "developer"] as const)(
    "un pro (%s) commence en brouillon, en attente de ses pièces",
    (type) => {
      expect(initialVerificationStatus(type)).toBe("draft");
    },
  );
});

describe("CreateOrganizationInput", () => {
  const valid = {
    type: "agency",
    name: "  Agence Faso Immo ",
    contact: { phone: "+22670000000", city: "ouagadougou" },
  };

  it("nettoie les champs et applique le Burkina Faso par défaut", () => {
    const parsed = CreateOrganizationInput.parse(valid);
    expect(parsed.name).toBe("Agence Faso Immo");
    expect(parsed.contact.country).toBe("BF");
    expect(parsed.description).toBe("");
  });

  it("refuse un pays hors UEMOA", () => {
    const result = CreateOrganizationInput.safeParse({
      ...valid,
      contact: { ...valid.contact, country: "FR" },
    });
    expect(result.success).toBe(false);
  });

  it("refuse un type inconnu", () => {
    expect(CreateOrganizationInput.safeParse({ ...valid, type: "bank" }).success).toBe(false);
  });
});

describe("partie privée d'une organisation", () => {
  it("seuls la ville et le pays sont publics", () => {
    expect(splitContact({ phone: "+22670000000", email: undefined, address: "Zone du Bois", city: "Ouagadougou", country: "BF" })).toEqual({
      public: { city: "Ouagadougou", country: "BF" },
      private: { phone: "+22670000000", address: "Zone du Bois" },
    });
  });

  it("sépare un ancien document, et laisse tel quel un document déjà séparé", () => {
    const split = splitLegacyOrg({
      name: "Faso Immo",
      contact: { phone: "+22670000000", city: "Ouagadougou", country: "BF" },
      legal: { ifuNumber: "00012345A" },
      verification: { status: "rejected", submittedAt: 1, documents: { ifu: "x" }, reviewedBy: "modo", note: "RCCM illisible" },
    })!;
    expect(split.public).toEqual({
      contact: { city: "Ouagadougou", country: "BF" },
      verification: { status: "rejected", submittedAt: 1 },
    });
    expect(split.private).toEqual({
      contact: { phone: "+22670000000" },
      legal: { ifuNumber: "00012345A" },
      verification: { documents: { ifu: "x" }, reviewedBy: "modo", note: "RCCM illisible" },
    });
    expect(splitLegacyOrg({ name: "Faso Immo", ...split.public })).toBeNull();
  });
});

describe("rôle donné par e-mail", () => {
  it("accepte une adresse ou un identifiant, jamais les deux", () => {
    expect(SetUserRoleInput.parse({ email: " Moussa@Exemple.BF ", role: "admin" }).email).toBe("moussa@exemple.bf");
    expect(SetUserRoleInput.safeParse({ uid: "u1", role: "none" }).success).toBe(true);
    expect(SetUserRoleInput.safeParse({ uid: "u1", email: "a@b.bf", role: "admin" }).success).toBe(false);
    expect(SetUserRoleInput.safeParse({ role: "admin" }).success).toBe(false);
    expect(SetUserRoleInput.safeParse({ email: "pas-une-adresse", role: "admin" }).success).toBe(false);
  });

  it("l'identifiant de l'invitation ignore la casse et ne contient pas l'adresse", () => {
    expect(inviteId("Moussa@Exemple.bf")).toBe(inviteId("moussa@exemple.bf "));
    expect(inviteId("moussa@exemple.bf")).not.toContain("moussa");
  });
});
