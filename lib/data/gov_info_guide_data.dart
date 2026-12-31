import 'package:flutter/material.dart';

class GovDepartmentItem {
  const GovDepartmentItem({
    required this.name,
    required this.responsibility,
    required this.example,
    required this.icon,
  });

  final String name;
  final String responsibility;
  final String example;
  final IconData icon;
}

class GovSimpleItem {
  const GovSimpleItem({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}

class GovProcedureStep {
  const GovProcedureStep({
    required this.title,
    required this.detail,
  });

  final String title;
  final String detail;
}

class GovDocumentGroup {
  const GovDocumentGroup({
    required this.category,
    required this.examples,
    required this.icon,
  });

  final String category;
  final List<String> examples;
  final IconData icon;
}

class GovStatusStage {
  const GovStatusStage({
    required this.status,
    required this.meaning,
    required this.action,
    required this.isWarning,
  });

  final String status;
  final String meaning;
  final String action;
  final bool isWarning;
}

class GovInfoGuideData {
  GovInfoGuideData._();

  static const String overviewText =
      'Government departments deliver public services through structured rules for eligibility, documents, and tracking. Always verify current forms, deadlines, and fee schedules directly on the responsible department\'s official portal.';

  static const List<GovDepartmentItem> departments = [
    GovDepartmentItem(
      name: 'Municipal & Civil Registration',
      responsibility:
          'Local civic records, sanitation, building permits, and vital event registration.',
      example: 'Example: Birth or death certificate issuance through the local municipal corporation.',
      icon: Icons.location_city_rounded,
    ),
    GovDepartmentItem(
      name: 'Transport & Licensing Authority',
      responsibility:
          'Vehicle registration, learner permits, driving licenses, and road safety compliance.',
      example: 'Example: Applying for a driving license renewal or address update via the official transport portal.',
      icon: Icons.directions_car_rounded,
    ),
    GovDepartmentItem(
      name: 'Revenue & Citizen Welfare',
      responsibility:
          'Land records, income or residence certificates, pensions, and local welfare delivery.',
      example: 'Example: Requesting an income certificate for college admission or scholarship verification.',
      icon: Icons.account_balance_rounded,
    ),
    GovDepartmentItem(
      name: 'Education & Scholarship Boards',
      responsibility:
          'Public examinations, academic transcripts, institutional accreditation, and student grants.',
      example: 'Example: Submitting an annual renewal on an official national or state scholarship portal.',
      icon: Icons.school_rounded,
    ),
  ];

  static const List<GovSimpleItem> publicServices = [
    GovSimpleItem(
      title: 'Vital Certificates',
      description:
          'Birth, marriage, residence, community, and income certificates used for legal and civic verification.',
      icon: Icons.badge_rounded,
    ),
    GovSimpleItem(
      title: 'Identity & Travel Documents',
      description:
          'Official photo ID updates, passport applications, renewals, and address corrections.',
      icon: Icons.flight_takeoff_rounded,
    ),
    GovSimpleItem(
      title: 'Licenses & Permits',
      description:
          'Driving licenses, local shop/trade registrations, and renovation or event approvals.',
      icon: Icons.assignment_turned_in_rounded,
    ),
    GovSimpleItem(
      title: 'Welfare & Financial Support',
      description:
          'Public scholarships, healthcare enrollment, pensions, and targeted citizen subsidies.',
      icon: Icons.volunteer_activism_rounded,
    ),
  ];

  static const List<GovProcedureStep> procedureSteps = [
    GovProcedureStep(
      title: 'Check the Official Notice',
      detail:
          'Locate the latest circular on the responsible department portal to confirm dates, online vs. in-person filing, and exact fees.',
    ),
    GovProcedureStep(
      title: 'Confirm Eligibility First',
      detail:
          'Read age, residency, income, or prior-document requirements before completing forms or making any payment.',
    ),
    GovProcedureStep(
      title: 'Prepare Required Documents',
      detail:
          'Gather clear scans matching accepted formats (commonly PDF or JPEG within listed file-size limits) and check names match exactly.',
    ),
    GovProcedureStep(
      title: 'Submit & Pay Officially',
      detail:
          'Fill the official form, review every entry, pay only through the listed government gateway, and download the fee receipt.',
    ),
    GovProcedureStep(
      title: 'Save Reference ID & Track',
      detail:
          'Record your Application Reference Number (ARN) or acknowledgement slip to check progress and respond promptly to queries.',
    ),
  ];

  static const List<GovSimpleItem> eligibilityExamples = [
    GovSimpleItem(
      title: 'Age & Residency',
      description:
          'Example: Driving license applicants must meet the minimum legal age for the vehicle class and submit valid local address proof.',
      icon: Icons.person_pin_circle_rounded,
    ),
    GovSimpleItem(
      title: 'Income or Enrollment Thresholds',
      description:
          'Example: Public scholarships often require verified annual family income within a published limit plus active institutional enrollment.',
      icon: Icons.verified_rounded,
    ),
    GovSimpleItem(
      title: 'Prior Records & Prerequisites',
      description:
          'Example: A passport renewal usually asks for the previous passport number and details, while a duplicate certificate needs the original record reference.',
      icon: Icons.history_edu_rounded,
    ),
  ];

  static const List<GovDocumentGroup> documentGroups = [
    GovDocumentGroup(
      category: 'Proof of Identity',
      examples: [
        'Government-issued photo ID card',
        'Valid passport or voter ID',
        'Student/employee ID (when accepted)',
      ],
      icon: Icons.credit_card_rounded,
    ),
    GovDocumentGroup(
      category: 'Proof of Address',
      examples: [
        'Recent electricity, water, or gas bill',
        'Registered rental agreement or property tax receipt',
        'Official bank statement showing current address',
      ],
      icon: Icons.home_work_rounded,
    ),
    GovDocumentGroup(
      category: 'Age & Civil Status',
      examples: [
        'Birth certificate issued by the municipal registrar',
        'School leaving or secondary exam certificate',
        'Marriage certificate (for name or spouse updates)',
      ],
      icon: Icons.event_note_rounded,
    ),
    GovDocumentGroup(
      category: 'Service-Specific Proofs',
      examples: [
        'Income certificate or latest tax acknowledgement',
        'Recent passport-size photograph',
        'Official application fee receipt or challan',
      ],
      icon: Icons.folder_copy_rounded,
    ),
  ];

  static const List<GovStatusStage> statusStages = [
    GovStatusStage(
      status: 'Submitted / Pending Review',
      meaning:
          'Your form and acknowledgement ID were recorded in the department queue.',
      action: 'Save your ARN receipt and allow standard initial intake time.',
      isWarning: false,
    ),
    GovStatusStage(
      status: 'Under Document Verification',
      meaning:
          'An officer is checking that your uploaded IDs, dates, and form entries match.',
      action: 'Keep original documents ready if an in-person check is scheduled.',
      isWarning: false,
    ),
    GovStatusStage(
      status: 'Action Required / Query Raised',
      meaning:
          'A file is blurry, expired, or missing information (e.g., an older utility bill).',
      action: 'Log in to the official portal promptly and upload the requested correction.',
      isWarning: true,
    ),
    GovStatusStage(
      status: 'Approved & Issued',
      meaning:
          'Verification is complete and your certificate, permit, or benefit is finalized.',
      action: 'Download the signed digital copy and verify spelling of all personal details.',
      isWarning: false,
    ),
  ];
}
