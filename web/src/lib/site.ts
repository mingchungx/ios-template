/// Single source of truth for anything that appears in more than one place —
/// or that changes the day the app ships. `setup.sh` fills most of this in;
/// everything left is yours to write.
export const site = {
  name: "iOS Template",
  tagline: "One line on what the app does, in the user's words.",
  description:
    "A sentence or two for search results and link previews. Say what the app does and who it is for, not how it was built.",
  url: "https://ios-template.vercel.app",
  /// If the app is open source, the footer links here so the privacy claims on
  /// this site can be checked against the source rather than taken on trust.
  /// Set to null to drop the link.
  repository: "https://github.com/your-org/ios-template" as string | null,
  email: "support@example.com",
  company: {
    /// Shown in the footer and links out.
    name: "Example",
    /// The legal entity named in the Privacy Policy and Terms.
    legalName: "Example Inc.",
    url: "https://example.com",
  },
  /// Set this the day the app is approved; every CTA switches from
  /// "coming soon" to a live App Store link on its own.
  appStore: null as string | null,
  /// The jurisdiction clauses in /terms. Set these for where you actually are,
  /// and have a lawyer read the result — nothing in this repo is legal advice.
  legal: {
    governingLaw:
      "the Province of Ontario and the federal laws of Canada applicable in it",
    courts: "the courts of Ontario",
    /// Caps liability at the greater of what the user paid (zero, for a free
    /// app) and this amount.
    liabilityCap: "CAD $50",
  },
} as const;
