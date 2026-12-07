import { describe, expect, it } from "vitest";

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
