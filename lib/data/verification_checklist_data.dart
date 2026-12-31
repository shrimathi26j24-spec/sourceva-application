import 'package:sourceva/models/checklist_item.dart';

class VerificationChecklistData {
  VerificationChecklistData._();

  static const String manualCheckNotice =
      'Manual self-check only: Sourceva saves your checklist progress locally on this device. It does not automatically scan, verify, or certify any website.';

  static const List<String> categoryOrder = [
    'Domain & URL',
    'Publisher & Date',
    'Official Evidence & Contacts',
    'Safety & Comparison',
  ];

  static const List<ChecklistItem> items = [
    ChecklistItem(
      id: 'chk-domain-suffix',
      category: 'Domain & URL',
      title: 'I checked the real domain ending',
      hint: 'Read before the first "/" for official suffixes like .gov, .gov.in, or .nic.in.',
    ),
    ChecklistItem(
      id: 'chk-https-connection',
      category: 'Domain & URL',
      title: 'I confirmed HTTPS and no suspicious typos',
      hint: 'Watch for extra hyphens, misspellings, or shortened redirect links.',
    ),
    ChecklistItem(
      id: 'chk-publisher-identified',
      category: 'Publisher & Date',
      title: 'I identified the responsible organization or author',
      hint: 'Check the "About Us" page, department header, or named signatory.',
    ),
    ChecklistItem(
      id: 'chk-publication-date',
      category: 'Publisher & Date',
      title: 'I verified the publication or last-updated date',
      hint: 'Confirm the information is still current and not an outdated notice.',
    ),
    ChecklistItem(
      id: 'chk-official-reference',
      category: 'Official Evidence & Contacts',
      title: 'I traced claims to an official document or dataset',
      hint: 'Look for circular numbers, signed PDFs, primary reports, or linked data.',
    ),
    ChecklistItem(
      id: 'chk-contact-details',
      category: 'Official Evidence & Contacts',
      title: 'I found legitimate contact or helpline details',
      hint: 'Official addresses, phone desks, or domain-matched email addresses.',
    ),
    ChecklistItem(
      id: 'chk-no-red-flags',
      category: 'Safety & Comparison',
      title: 'I saw no urgent scare tactics or unusual fee demands',
      hint: 'Be wary of countdown timers, personal payment links, or OTP requests.',
    ),
    ChecklistItem(
      id: 'chk-no-risky-downloads',
      category: 'Safety & Comparison',
      title: 'Forms and files use standard document formats',
      hint: 'Official forms are usually PDF/web pages—not unexpected APK/EXE files.',
    ),
    ChecklistItem(
      id: 'chk-cross-checked',
      category: 'Safety & Comparison',
      title: 'I compared the key facts with a second credible source',
      hint: 'Verify dates, eligibility rules, and figures independently.',
    ),
    ChecklistItem(
      id: 'chk-context-read',
      category: 'Safety & Comparison',
      title: 'I read beyond the headline for full context',
      hint: 'Check footnotes, exceptions, sample sizes, and exact wording.',
    ),
  ];

  static List<ChecklistItem> itemsForCategory(String category) {
    return items.where((item) => item.category == category).toList();
  }
}
