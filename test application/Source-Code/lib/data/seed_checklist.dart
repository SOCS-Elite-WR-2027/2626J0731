import '../models/checklist_item.dart';

/// Bundled 4-phase accident response checklist (16 actionable items).
const List<ChecklistItem> seedChecklistItems = <ChecklistItem>[
  // Phase 1: Immediate Safety
  ChecklistItem(
    id: 'safe-stop',
    phase: 'Immediate Safety',
    title: 'Stop safely & switch on hazard lights',
    guidance:
        'Halt immediately in a safe location, activate hazard warning lights, and avoid blocking active lanes where safe to clear.',
    isRequired: true,
  ),
  ChecklistItem(
    id: 'safe-injuries',
    phase: 'Immediate Safety',
    title: 'Check everyone for injuries',
    guidance:
        'Assess yourself, passengers, and other road users from a safe vantage point. Do not move seriously injured people unless facing immediate danger.',
    isRequired: true,
  ),
  ChecklistItem(
    id: 'safe-emergency-call',
    phase: 'Immediate Safety',
    title: 'Call local emergency services if needed',
    guidance:
        'Contact emergency responders right away for injuries, fire/fuel hazards, road blockage, or suspected impairment.',
    isRequired: true,
  ),
  ChecklistItem(
    id: 'safe-clear-roadway',
    phase: 'Immediate Safety',
    title: 'Move to a safe waiting spot & mark the scene',
    guidance:
        'Stand well off the roadway behind barriers when possible and place warning triangles or flares if available.',
    isRequired: false,
  ),

  // Phase 2: Evidence & Info Gathering
  ChecklistItem(
    id: 'info-exchange',
    phase: 'Evidence & Info Gathering',
    title: 'Exchange driver & insurance details',
    guidance:
        'Collect full names, phone numbers, license plate numbers, vehicle makes/models, and insurance provider/policy numbers.',
    isRequired: true,
  ),
  ChecklistItem(
    id: 'info-photos',
    phase: 'Evidence & Info Gathering',
    title: 'Take wide-angle & close-up scene photos',
    guidance:
        'Capture vehicle damage, positions, traffic signs, signals, road surface, lighting, and weather conditions before moving vehicles if safe.',
    isRequired: true,
  ),
  ChecklistItem(
    id: 'info-witnesses',
    phase: 'Evidence & Info Gathering',
    title: 'Record witness contacts & brief facts',
    guidance:
        'Ask consenting independent bystanders for a name, phone number, and a short factual summary of what they observed.',
    isRequired: false,
  ),
  ChecklistItem(
    id: 'info-notes',
    phase: 'Evidence & Info Gathering',
    title: 'Write down date, time, location & conditions',
    guidance:
        'Save a calm, factual note while details are fresh. Stick to observable facts and avoid guessing speeds or blaming others.',
    isRequired: false,
  ),

  // Phase 3: Reporting & Insurance
  ChecklistItem(
    id: 'report-police',
    phase: 'Reporting & Insurance',
    title: 'Notify police & note the report reference',
    guidance:
        'Report injuries, disputes, major damage, or hit-and-run events. Save officer details and the incident reference number.',
    isRequired: true,
  ),
  ChecklistItem(
    id: 'report-neutral',
    phase: 'Reporting & Insurance',
    title: 'Keep statements factual & calm',
    guidance:
        'Provide honest, plain-language observations without making premature admissions of legal fault or signing informal roadside settlements.',
    isRequired: true,
  ),
  ChecklistItem(
    id: 'report-insurer',
    phase: 'Reporting & Insurance',
    title: 'Notify your insurance provider promptly',
    guidance:
        'Follow your policy notification window, share accurate basic facts, and save your assigned claim reference number.',
    isRequired: true,
  ),
  ChecklistItem(
    id: 'report-folder',
    phase: 'Reporting & Insurance',
    title: 'Back up photos, receipts & reference numbers',
    guidance:
        'Store unmodified photos, towing bills, repair estimates, and written communications together in one secure folder.',
    isRequired: false,
  ),

  // Phase 4: Medical & Legal Follow-Up
  ChecklistItem(
    id: 'followup-medical',
    phase: 'Medical & Legal Follow-Up',
    title: 'Schedule a medical checkup if symptomatic',
    guidance:
        'Some collision injuries appear hours or days later. Get evaluated promptly and save discharge notes and receipts.',
    isRequired: false,
  ),
  ChecklistItem(
    id: 'followup-deadlines',
    phase: 'Medical & Legal Follow-Up',
    title: 'Verify reporting & claim filing deadlines',
    guidance:
        'Check any follow-up paperwork dates issued by police, transport authorities, or your insurer so nothing lapses.',
    isRequired: true,
  ),
  ChecklistItem(
    id: 'followup-log',
    phase: 'Medical & Legal Follow-Up',
    title: 'Track insurer calls & key takeaways in your log',
    guidance:
        'Use the Personal Learning Log in the Progress tab to record dates, contact names, open questions, and next actions.',
    isRequired: false,
  ),
  ChecklistItem(
    id: 'followup-advice',
    phase: 'Medical & Legal Follow-Up',
    title: 'Review releases carefully or seek legal advice',
    guidance:
        'Before signing final settlement releases or if liability/injury is disputed, consider consulting a qualified local legal professional.',
    isRequired: false,
  ),
];
