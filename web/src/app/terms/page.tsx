import type { Metadata } from "next";
import { LegalPage } from "@/components/legal-page";
import { site } from "@/lib/site";

export const metadata: Metadata = {
  title: `Terms of Use — ${site.name}`,
  description: `The terms for using ${site.name}.`,
};

/*
  ⚠️ READ BEFORE SHIPPING

  Section 9 (Apple as third-party beneficiary) is required of any custom EULA —
  do not remove it. Jurisdiction, courts, and the liability cap come from
  `site.legal` in web/src/lib/site.ts; set them for where you actually are.

  If the App gives advice, handles money, touches health, or takes user-generated
  content, this document is missing sections you need. It is a starting point
  drafted for a free, offline utility app, and it is not legal advice. Have a
  lawyer read it.
*/
export default function Terms() {
  return (
    <LegalPage
      title="Terms of Use"
      updated="January 1, 2026"
      summary={`These are the terms for using ${site.name}. The short version: it is provided free and as-is, you use it at your own discretion, and the people who wrote it are not liable for what you do with it.`}
    >
      <h2>1. Agreement</h2>
      <p>
        These Terms of Use (the &ldquo;Terms&rdquo;) are an agreement between you
        and {site.company.legalName} (&ldquo;we,&rdquo; &ldquo;us,&rdquo;
        &ldquo;our&rdquo;) governing your use of the {site.name} mobile
        application (the &ldquo;App&rdquo;) and this website (the
        &ldquo;Site&rdquo;). By downloading or using the App, you agree to these
        Terms. If you do not agree, please do not use the App.
      </p>

      <h2>2. Licence</h2>
      <p>
        The App is free. We grant you a personal, non-exclusive, non-transferable,
        revocable licence to use the App on Apple-branded devices you own or
        control, as permitted by the App Store Terms of Service. You may not sell,
        rent, sublicense, or redistribute the App, and you may not reverse
        engineer, decompile, or disassemble it except to the extent that
        applicable law expressly permits despite this limitation.
      </p>

      <h2>3. What the App does</h2>
      <p>
        {/* TODO: describe plainly what the App does with what the user gives it.
            Be specific — this section is what the rest of the document limits. */}
        You enter information and the App produces a result from it on your
        device.
      </p>

      <h2>4. Your responsibilities</h2>
      <ul>
        <li>Use the App lawfully, and for your own personal, non-commercial use.</li>
        <li>
          Do not misrepresent the App&rsquo;s output as professional advice, or as
          ours, to anyone else.
        </li>
        <li>
          Do not interfere with the App or attempt to derive its source code
          beyond what the law permits.
        </li>
      </ul>

      <h2>5. Privacy</h2>
      <p>
        The App collects no data. Everything you enter stays on your device. Our{" "}
        <a href="/privacy">Privacy Policy</a> explains this in full, and it is
        part of these Terms.
      </p>

      <h2>6. Intellectual property</h2>
      <p>
        The App, the Site, and their content — including the name, design, and
        code — are owned by us and protected by intellectual property laws. These
        Terms grant you a licence to use the App, not any ownership of it.
      </p>

      <h2>7. No warranty</h2>
      <p>
        To the fullest extent permitted by law, the App and the Site are provided{" "}
        <strong>&ldquo;as is&rdquo; and &ldquo;as available,&rdquo;</strong>{" "}
        without warranties of any kind, whether express, implied, or statutory —
        including any implied warranties of merchantability, fitness for a
        particular purpose, accuracy, and non-infringement. We do not warrant that
        the App&rsquo;s output is accurate, complete, or suitable for your
        circumstances, or that the App will be uninterrupted or error-free.
      </p>
      <p>
        Some jurisdictions do not allow the exclusion of implied warranties, so
        parts of this section may not apply to you. Nothing in these Terms limits
        any consumer rights you have that cannot be waived under the law of your
        country of residence.
      </p>

      <h2>8. Limitation of liability</h2>
      <p>
        To the fullest extent permitted by law, we will not be liable for any
        indirect, incidental, special, consequential, exemplary, or punitive
        damages, or for any loss of profits, savings, data, or goodwill, arising
        out of or relating to your use of — or inability to use — the App or the
        Site, even if we have been advised of the possibility of such damages.
      </p>
      <p>
        The App is provided free of charge. To the fullest extent permitted by
        law, our total aggregate liability arising out of or relating to the App
        or these Terms will not exceed the greater of (a) the amount you paid us
        for the App, which is zero, and (b) {site.legal.liabilityCap}.
      </p>

      <h2>9. Apple</h2>
      <p>
        You acknowledge that these Terms are between you and us only, and not with
        Apple Inc. (&ldquo;Apple&rdquo;), and that Apple is not responsible for
        the App or its content. Apple has no obligation to furnish any maintenance
        or support for the App, and no warranty obligation whatsoever with respect
        to it; any claim that the App fails to conform to an applicable warranty
        may be directed to Apple, which will refund the purchase price (if any) —
        and, to the maximum extent permitted by law, Apple has no other warranty
        obligation regarding the App. Apple is not responsible for addressing any
        claim by you or a third party relating to the App, including product
        liability claims, claims that the App fails to conform to a legal or
        regulatory requirement, and claims arising under consumer protection or
        similar legislation. Apple and its subsidiaries are third-party
        beneficiaries of these Terms, and upon your acceptance, Apple will have
        the right (and will be deemed to have accepted the right) to enforce these
        Terms against you.
      </p>
      <p>
        You represent that you are not located in a country subject to a U.S.
        Government embargo or designated as a &ldquo;terrorist supporting&rdquo;
        country, and that you are not listed on any U.S. Government list of
        prohibited or restricted parties.
      </p>

      <h2>10. Changes</h2>
      <p>
        We may update the App or these Terms. If we make a material change to
        these Terms, we will revise the &ldquo;Last updated&rdquo; date and post
        the new version here. Continuing to use the App after a change means you
        accept the revised Terms; if you do not accept them, delete the App.
      </p>

      <h2>11. Termination</h2>
      <p>
        This licence lasts until terminated. It ends automatically if you breach
        these Terms, and you may end it at any time by deleting the App. Sections
        6, 7, 8, 9, and 12 survive termination.
      </p>

      <h2>12. Governing law</h2>
      <p>
        These Terms are governed by the laws of {site.legal.governingLaw}, without
        regard to conflict-of-laws rules, and {site.legal.courts} will have
        exclusive jurisdiction — except that if you are a consumer, you keep the
        benefit of any mandatory protections and any right to bring proceedings in
        the courts of the country where you live.
      </p>

      <h2>13. Everything else</h2>
      <p>
        If any provision of these Terms is held unenforceable, the rest remains in
        force and the unenforceable provision is limited to the minimum extent
        necessary. Our failure to enforce a provision is not a waiver of it. These
        Terms, together with the <a href="/privacy">Privacy Policy</a>, are the
        entire agreement between you and us regarding the App.
      </p>

      <h2>14. Contact</h2>
      <p>
        Questions about these Terms:{" "}
        <a href={`mailto:${site.email}`}>{site.email}</a>.
      </p>
    </LegalPage>
  );
}
