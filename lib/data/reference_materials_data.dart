import 'package:flutter/material.dart';

class GlossaryEntry {
  const GlossaryEntry({
    required this.term,
    required this.definition,
  });

  final String term;
  final String definition;
}

class FaqEntry {
  const FaqEntry({
    required this.question,
    required this.answer,
  });

  final String question;
  final String answer;
}

class OfficialLinkEntry {
  const OfficialLinkEntry({
    required this.title,
    required this.organization,
    required this.url,
    required this.purpose,
    required this.region,
    required this.icon,
  });

  final String title;
  final String organization;
  final String url;
  final String purpose;
  final String region;
  final IconData icon;
}

class ReferenceMaterialsData {
  ReferenceMaterialsData._();

  static const List<String> sections = [
    'All',
    'Definitions',
    'Terminology',
    'Guidelines',
    'FAQs',
    'Official Links',
  ];

  static const List<GlossaryEntry> definitions = [
    GlossaryEntry(
      term: 'Primary Source',
      definition:
          'An original document, official record, raw dataset, law text, or firsthand statement created directly at the time of an event or decision.',
    ),
    GlossaryEntry(
      term: 'Secondary Source',
      definition:
          'An article, summary, commentary, or analysis that interprets, explains, or quotes from a primary source.',
    ),
    GlossaryEntry(
      term: 'Public Information',
      definition:
          'Records, statistics, notices, policies, and service rules published for open inspection and everyday citizen use.',
    ),
    GlossaryEntry(
      term: 'Misinformation',
      definition:
          'Inaccurate or misleading information shared without verifying context, dates, or original sources—often spread unintentionally.',
    ),
    GlossaryEntry(
      term: 'Disinformation',
      definition:
          'False or manipulated information created deliberately to deceive readers, trigger panic, or promote scams.',
    ),
    GlossaryEntry(
      term: 'Corroboration',
      definition:
          'Confirming a factual claim across at least two independent, credible, and accountable sources.',
    ),
  ];

  static const List<GlossaryEntry> governmentTerminology = [
    GlossaryEntry(
      term: 'Official Gazette',
      definition:
          'An authorized public journal published by a government to formally announce laws, appointments, rules, and legal notices.',
    ),
    GlossaryEntry(
      term: 'Circular / Notification',
      definition:
          'A numbered official memo issued by a department explaining policy updates, instructions, deadlines, or rule changes.',
    ),
    GlossaryEntry(
      term: 'ARN (Application Reference Number)',
      definition:
          'A unique tracking ID issued after submitting an online or desk application so you can verify status and download receipts.',
    ),
    GlossaryEntry(
      term: 'Citizen / Service Charter',
      definition:
          'A published commitment listing public service standards, required documents, official fees, processing timelines, and escalation desks.',
    ),
    GlossaryEntry(
      term: 'RTI (Right to Information)',
      definition:
          'A legal transparency framework allowing citizens to formally request copies of existing records held by public authorities.',
    ),
    GlossaryEntry(
      term: 'Appellate Authority',
      definition:
          'The designated senior officer or body that reviews formal appeals when an application or information request is delayed or denied.',
    ),
    GlossaryEntry(
      term: 'Provisional Data',
      definition:
          'Preliminary official figures released before final verification or audit; subject to revision in subsequent releases.',
    ),
    GlossaryEntry(
      term: 'Affidavit / Self-Attestation',
      definition:
          'A signed declaration confirming that submitted statements or photocopies of supporting documents are true and accurate.',
    ),
  ];

  static const List<String> verificationGuidelines = [
    'Always read the domain right before the first "/" to verify the true site owner (for example, .gov, .gov.in, or .nic.in).',
    'Prefer primary official PDFs, signed circulars, and structured CSV datasets over cropped screenshots or chat forwards.',
    'Confirm both original publication date and last-updated date before acting on fees, eligibility, or deadlines.',
    'Trace inline citations back to the original source rather than relying on circular links between third-party blogs.',
    'Check for accountable ownership—named departments, authors, official addresses, and domain-matched contact emails.',
    'Never share OTPs, banking PINs, or extra "processing fees" through shortened links or unofficial messaging groups.',
    'When two sources disagree, prioritize the most recent signed official record and note any provisional qualifiers.',
  ];

  static const List<FaqEntry> faqs = [
    FaqEntry(
      question: 'Does Sourceva automatically verify or scan websites for me?',
      answer:
          'No. Sourceva is an educational companion and offline checklist tool. It helps you learn how to evaluate sources manually and stores your checklist and quiz progress locally on your device.',
    ),
    FaqEntry(
      question: 'Why does a site with HTTPS still need domain checking?',
      answer:
          'HTTPS encrypts the connection between your phone and a website, but anyone can obtain an HTTPS certificate—even lookalike pages. Always check the actual domain suffix and publisher ownership.',
    ),
    FaqEntry(
      question: 'What should I do if a government portal looks slightly different from last year?',
      answer:
          'Verify the URL directly from the national or ministry directory portal rather than clicking search ads or forwarded links. Check official press releases for announced redesigns or portal migrations.',
    ),
    FaqEntry(
      question: 'How many independent sources should I check before trusting a major claim?',
      answer:
          'Start with the primary official record whenever one exists, then corroborate with at least one or two independent, accountable sources that do not simply copy the same post.',
    ),
    FaqEntry(
      question: 'What if I cannot find an official email or phone number on a service page?',
      answer:
          'Treat the missing contact details as a caution signal. Navigate directly to the parent department\'s official directory to confirm whether the page is genuine before sharing personal documents.',
    ),
  ];

  static const List<OfficialLinkEntry> officialLinks = [
    OfficialLinkEntry(
      title: 'National Portal of India',
      organization: 'National Informatics Centre (NIC), Ministry of Electronics & IT',
      url: 'https://www.india.gov.in',
      purpose: 'Central single-window gateway linking official central and state government portals.',
      region: 'India',
      icon: Icons.public_rounded,
    ),
    OfficialLinkEntry(
      title: 'Open Government Data (OGD) Platform',
      organization: 'National Informatics Centre (NIC), Government of India',
      url: 'https://data.gov.in',
      purpose: 'Official repository of public datasets, APIs, and statistical tables across ministries.',
      region: 'India',
      icon: Icons.dataset_rounded,
    ),
    OfficialLinkEntry(
      title: 'Press Information Bureau (PIB)',
      organization: 'Ministry of Information & Broadcasting, Government of India',
      url: 'https://pib.gov.in',
      purpose: 'Official press releases, policy briefs, and verified government announcements.',
      region: 'India',
      icon: Icons.campaign_rounded,
    ),
    OfficialLinkEntry(
      title: 'National Government Services Portal',
      organization: 'National Informatics Centre (NIC), Government of India',
      url: 'https://services.india.gov.in',
      purpose: 'Directory of verified citizen services, certificates, registrations, and applications.',
      region: 'India',
      icon: Icons.support_agent_rounded,
    ),
    OfficialLinkEntry(
      title: 'RTI Online Portal',
      organization: 'Department of Personnel & Training (DoPT), Government of India',
      url: 'https://rtionline.gov.in',
      purpose: 'Official portal for filing Right to Information requests and first appeals to central authorities.',
      region: 'India',
      icon: Icons.gavel_rounded,
    ),
    OfficialLinkEntry(
      title: 'DigiLocker',
      organization: 'Ministry of Electronics & IT (MeitY), Government of India',
      url: 'https://www.digilocker.gov.in',
      purpose: 'Official digital wallet for accessing and verifying issuer-signed public documents.',
      region: 'India',
      icon: Icons.verified_user_rounded,
    ),
    OfficialLinkEntry(
      title: 'National Cyber Crime Reporting Portal',
      organization: 'Ministry of Home Affairs, Government of India',
      url: 'https://cybercrime.gov.in',
      purpose: 'Official portal to report online scams, phishing websites, and cyber fraud incidents.',
      region: 'India',
      icon: Icons.shield_rounded,
    ),
    OfficialLinkEntry(
      title: 'USA.gov Official Guide',
      organization: 'U.S. General Services Administration (GSA)',
      url: 'https://www.usa.gov',
      purpose: 'Official U.S. government gateway for agency directories, services, and benefits.',
      region: 'United States',
      icon: Icons.account_balance_rounded,
    ),
    OfficialLinkEntry(
      title: 'GOV.UK Official Services',
      organization: 'Government Digital Service (GDS), United Kingdom',
      url: 'https://www.gov.uk',
      purpose: 'Central official portal for UK government departments, guidance, and public services.',
      region: 'United Kingdom',
      icon: Icons.language_rounded,
    ),
  ];
}
