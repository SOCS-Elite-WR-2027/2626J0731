import '../models/legal_topic.dart';

/// Bundled jurisdiction-neutral, plain-English legal awareness topics.
const List<LegalTopic> seedLegalTopics = <LegalTopic>[
  LegalTopic(
    id: 'scene-safety-duty-to-stop',
    title: 'Immediate Scene Safety & Duty to Stop',
    category: 'Scene Safety',
    summary:
        'Stopping safely at the scene protects lives and meets basic legal duties in most jurisdictions.',
    readMinutes: 3,
    keyPoints: <String>[
      'Most regions require drivers involved in a collision to stop immediately or as soon as it is safe to do so.',
      'Turn on hazard lights and move out of active traffic lanes only when vehicles are operable and injuries allow safe movement.',
      'Use reflective triangles or flares if available and stand well off the roadway while waiting for help.',
      'Leaving an accident scene without stopping or sharing required details may lead to serious legal penalties.',
    ],
    dos: <String>[
      'Stop immediately at a safe spot near the scene.',
      'Switch on hazard warning lights right away.',
      'Check yourself, passengers, and others for injuries from a safe position.',
      'Keep calm and stay visible away from moving vehicles.',
    ],
    donts: <String>[
      'Do not drive away before assessing damage and fulfilling reporting duties.',
      'Do not stand between vehicles or directly in active traffic lanes.',
      'Do not move severely injured people unless there is immediate danger such as fire.',
    ],
    references: <String>[
      'Local road traffic laws governing duty to stop after a collision',
      'Official driver handbook section on emergency stops and roadside safety',
      'Emergency roadside assistance guidelines from national transport authorities',
    ],
    glossary: <GlossaryTerm>[
      GlossaryTerm(
        term: 'Duty to Stop',
        definition:
            'The legal obligation requiring a driver involved in a crash to halt, render reasonable aid, and share required identification.',
      ),
      GlossaryTerm(
        term: 'Secondary Collision',
        definition:
            'A follow-up crash caused by approaching traffic failing to see a stopped vehicle or people in the roadway.',
      ),
    ],
  ),
  LegalTopic(
    id: 'emergency-medical-aid',
    title: 'Emergency Services & Medical Aid',
    category: 'Scene Safety',
    summary:
        'Requesting medical help promptly prioritizes health and creates an accurate record of the event.',
    readMinutes: 3,
    keyPoints: <String>[
      'Call your local emergency number immediately if anyone is injured, disoriented, trapped, or if the road is blocked.',
      'Some injuries such as concussions, whiplash, or internal bleeding may not feel severe immediately after impact.',
      'Share clear location details such as street names, kilometer markers, landmarks, and number of vehicles involved.',
      'Many jurisdictions include Good Samaritan protections that encourage bystanders to provide reasonable first aid in good faith.',
    ],
    dos: <String>[
      'Call local emergency services promptly when injuries or hazards exist.',
      'Stay on the line and follow the dispatcher instructions carefully.',
      'Seek a medical evaluation after a crash even if symptoms feel mild at first.',
      'Keep copies of medical discharge notes, receipts, and follow-up plans.',
    ],
    donts: <String>[
      'Do not refuse to call emergency services simply because someone insists they feel fine.',
      'Do not administer medical procedures outside your training.',
      'Do not delay seeking care for head, neck, chest, or abdominal pain.',
    ],
    references: <String>[
      'Local emergency response number directory (e.g., 112, 911, 999 depending on region)',
      'Good Samaritan / emergency aid protection principles in local statutes',
      'Basic first-aid guidance from recognized national health organizations',
    ],
    glossary: <GlossaryTerm>[
      GlossaryTerm(
        term: 'Good Samaritan Law',
        definition:
            'Legal protection in many regions shielding bystanders who give reasonable, good-faith emergency assistance from liability.',
      ),
      GlossaryTerm(
        term: 'Delayed-Onset Injury',
        definition:
            'An injury whose symptoms appear hours or days after a collision once adrenaline wears off.',
      ),
    ],
  ),
  LegalTopic(
    id: 'documenting-evidence-photos',
    title: 'Documenting Evidence & Photos',
    category: 'Evidence',
    summary:
        'Objective, timestamped notes and photos preserve facts before vehicles are moved or memories fade.',
    readMinutes: 4,
    keyPoints: <String>[
      'Capture both wide-angle context shots and close-up damage photos before vehicles are repositioned, when safe.',
      'Include traffic signs, signals, lane markings, weather, lighting, skid marks, and debris positions.',
      'Write down date, exact time, direction of travel, and short factual observations immediately afterward.',
      'Ask consenting witnesses for their name, phone number, and a brief summary of what they saw.',
    ],
    dos: <String>[
      'Photograph all sides of every involved vehicle from multiple angles.',
      'Record license plates, road signs, and visibility conditions clearly.',
      'Back up photos and voice memos to a secure location after leaving the scene.',
      'Note the contact details of independent witnesses who agree to share them.',
    ],
    donts: <String>[
      'Do not step into live traffic just to get a closer camera angle.',
      'Do not edit, filter, or delete original photos taken at the scene.',
      'Do not record private conversations secretly where local law forbids it.',
    ],
    references: <String>[
      'Evidentiary best practices published by consumer insurance regulators',
      'Local privacy and recording consent rules for public spaces',
    ],
    glossary: <GlossaryTerm>[
      GlossaryTerm(
        term: 'Metadata',
        definition:
            'Embedded details such as date, time, and approximate location stored automatically in original digital photos.',
      ),
      GlossaryTerm(
        term: 'Independent Witness',
        definition:
            'A bystander not involved in the crash or related to the drivers who can provide an impartial account.',
      ),
    ],
  ),
  LegalTopic(
    id: 'exchanging-information-safely',
    title: 'Exchanging Information Safely',
    category: 'Evidence',
    summary:
        'Know which essential details to exchange after a collision and how to keep interactions respectful and secure.',
    readMinutes: 3,
    keyPoints: <String>[
      'Core exchange items typically include full name, contact number, license plate, vehicle make/model, and insurance provider/policy number.',
      'Stay calm, polite, and focused strictly on collecting factual information.',
      'Avoid sharing sensitive personal data such as bank details, passwords, or national ID numbers unless legally required by officers.',
      'If another driver becomes aggressive or refuses to cooperate, return to a safe area and wait for law enforcement.',
    ],
    dos: <String>[
      'Exchange names, phone numbers, plate numbers, and insurance details.',
      'Confirm vehicle color, make, model, and registered owner if different from driver.',
      'Keep interactions neutral and brief in a well-lit, safe spot.',
      'Note any commercial company branding if a work vehicle is involved.',
    ],
    donts: <String>[
      'Do not argue, threaten, or escalate tension at the roadside.',
      'Do not post photos of another person ID or crash details publicly on social media.',
      'Do not agree to informal cash settlements on the spot before checking damage or injuries.',
    ],
    references: <String>[
      'Local motor vehicle collision information-exchange requirements',
      'Personal data protection guidance for roadside documentation',
    ],
    glossary: <GlossaryTerm>[
      GlossaryTerm(
        term: 'Policy Number',
        definition:
            'The unique identifier linking a vehicle owner or driver to an active insurance contract.',
      ),
      GlossaryTerm(
        term: 'Registered Owner',
        definition:
            'The individual or company legally listed on the vehicle registration record, who may differ from the driver.',
      ),
    ],
  ),
  LegalTopic(
    id: 'police-reporting-basics',
    title: 'Police Reporting Basics',
    category: 'Reporting',
    summary:
        'An official police report provides a neutral record that is often required for injuries, major damage, or disputes.',
    readMinutes: 3,
    keyPoints: <String>[
      'Laws commonly mandate reporting crashes involving injuries, fatalities, suspected impairment, hit-and-run, or property damage above a set threshold.',
      'When speaking with officers, stick to plain, verifiable facts without guessing speeds or distances.',
      'Ask for the officer name, badge/station details, and the incident or report reference number.',
      'Reporting deadlines vary widely by jurisdiction, so verify whether a written self-report is required after leaving the scene.',
    ],
    dos: <String>[
      'Report crashes involving injuries, hazards, disputes, or major damage.',
      'Give calm, concise, factual answers to officer questions.',
      'Write down the incident or case reference number before leaving.',
      'Request a copy of the finalized report for personal and insurance records.',
    ],
    donts: <String>[
      'Do not speculate about what you did not directly see or measure.',
      'Do not leave before officers confirm you are cleared if police were called.',
      'Do not ignore follow-up paperwork deadlines listed on the incident slip.',
    ],
    references: <String>[
      'Local police department traffic collision reporting instructions',
      'Municipal or state self-reporting forms for minor property-damage incidents',
    ],
    glossary: <GlossaryTerm>[
      GlossaryTerm(
        term: 'Incident Reference Number',
        definition:
            'The official tracking number assigned by law enforcement so you can retrieve the finalized crash report later.',
      ),
      GlossaryTerm(
        term: 'Threshold Amount',
        definition:
            'The minimum estimated repair cost above which a jurisdiction legally requires reporting a crash to authorities.',
      ),
    ],
  ),
  LegalTopic(
    id: 'insurance-notification-claims',
    title: 'Insurance Notification & Claims',
    category: 'Reporting',
    summary:
        'Notifying your insurer promptly and keeping organized records helps protect coverage and avoid claim delays.',
    readMinutes: 4,
    keyPoints: <String>[
      'Most insurance policies contain a prompt-notice clause requiring you to report incidents within a specified window.',
      'Even if you do not plan to claim immediately, filing a factual notice protects you if the other party later submits a claim or injury notice.',
      'Keep a dedicated folder containing photos, police report numbers, repair estimates, towing bills, and medical receipts.',
      'Read settlement documents carefully before signing because many releases permanently close future claims for the same event.',
    ],
    dos: <String>[
      'Review your insurance card or app for emergency claim instructions.',
      'Report basic facts promptly and record your claim reference number.',
      'Keep itemized receipts for towing, alternate transport, repairs, and care.',
      'Log dates and summaries of every phone call or email with adjusters.',
    ],
    donts: <String>[
      'Do not miss policy notification deadlines after a collision.',
      'Do not exaggerate damage or omit relevant factual details.',
      'Do not sign a final release until you understand what claims it closes.',
    ],
    references: <String>[
      'Your motor insurance policy terms and claims-reporting guide',
      'Consumer guidance from your national or regional insurance ombudsman/regulator',
    ],
    glossary: <GlossaryTerm>[
      GlossaryTerm(
        term: 'Deductible / Excess',
        definition:
            'The out-of-pocket amount a policyholder agrees to pay on a covered claim before the insurer pays the remainder.',
      ),
      GlossaryTerm(
        term: 'Release Form',
        definition:
            'A legal document agreeing to settle a claim, usually waiving the right to ask for additional compensation later.',
      ),
    ],
  ),
  LegalTopic(
    id: 'fault-liability-fundamentals',
    title: 'Fault & Liability Fundamentals',
    category: 'Legal Concepts',
    summary:
        'Understanding how responsibility is evaluated helps you follow discussions with insurers and legal professionals.',
    readMinutes: 4,
    keyPoints: <String>[
      'Liability generally examines whether someone breached a duty of care (such as obeying signals or keeping safe distance) and caused loss or injury.',
      'Many legal systems allow fault to be shared proportionally between multiple parties rather than assigned entirely to one driver.',
      'Fault determinations rely on physical evidence, traffic laws, witness accounts, and official reports — not just roadside opinions.',
      'Strict liability or no-fault insurance rules apply in certain jurisdictions, especially for medical benefits.',
    ],
    dos: <String>[
      'Separate objective observations from personal opinions about blame.',
      'Preserve evidence that clarifies right-of-way, signals, and road conditions.',
      'Ask your insurer to explain which evidence supports their assessment.',
      'Seek qualified legal advice if fault is disputed or injuries are serious.',
    ],
    donts: <String>[
      'Do not assume that a verbal promise at the scene settles legal responsibility.',
      'Do not ignore written notices regarding disputed liability or deadlines.',
      'Do not rely on informal online comments to decide complex legal rights.',
    ],
    references: <String>[
      'General principles of negligence and comparative fault in civil law',
      'Local no-fault vs. fault-based motor insurance explainers',
    ],
    glossary: <GlossaryTerm>[
      GlossaryTerm(
        term: 'Duty of Care',
        definition:
            'The legal responsibility to act with reasonable caution to avoid harming other road users.',
      ),
      GlossaryTerm(
        term: 'Comparative Fault',
        definition:
            'A rule dividing responsibility and compensation by percentage when more than one party contributed to a crash.',
      ),
    ],
  ),
  LegalTopic(
    id: 'avoiding-premature-admissions',
    title: 'Avoiding Premature Admissions',
    category: 'Legal Concepts',
    summary:
        'Stress immediately after an accident makes it easy to guess wrong about what happened; stick to clear facts.',
    readMinutes: 3,
    keyPoints: <String>[
      'In the moments after a shock, you may not know every factor that contributed to a collision, such as mechanical failure or another driver speed.',
      'Being polite and showing concern for someone well-being does not require admitting legal fault.',
      'Recorded statements to another party insurer are often optional or can wait until you have reviewed your own notes or received advice.',
      'Consistent, accurate wording protects your credibility across police reports and insurance files.',
    ],
    dos: <String>[
      'Express genuine concern politely without assigning legal blame.',
      'Wait until you feel calm and oriented before giving detailed statements.',
      'Correct innocent factual mistakes promptly in writing when discovered.',
      'Say clearly when you do not know or did not see a specific detail.',
    ],
    donts: <String>[
      'Do not blurt out blanket statements like "it was completely my fault" while shaken.',
      'Do not sign roadside handwritten notes declaring who owes payment.',
      'Do not feel pressured into giving an immediate recorded statement to an opposing insurer.',
    ],
    references: <String>[
      'Consumer rights guides on post-collision statements and claim handling',
      'Basic guidance on accuracy in official and insurance declarations',
    ],
    glossary: <GlossaryTerm>[
      GlossaryTerm(
        term: 'Admission of Liability',
        definition:
            'A statement accepting legal responsibility for causing loss or injury, which may affect insurance or court outcomes.',
      ),
      GlossaryTerm(
        term: 'Recorded Statement',
        definition:
            'A formal audio or written account taken by an insurer to evaluate facts and coverage during a claim.',
      ),
    ],
  ),
  LegalTopic(
    id: 'hit-and-run-procedures',
    title: 'Hit-and-Run Procedures',
    category: 'Reporting',
    summary:
        'If another driver leaves the scene, focus on safety first, record fleeting details quickly, and notify police.',
    readMinutes: 3,
    keyPoints: <String>[
      'Never pursue a fleeing driver — chasing creates high risk of a severe secondary crash or confrontation.',
      'Immediately write or voice-record anything remembered: partial plate characters, color, make, body type, damage area, and direction of travel.',
      'Look around for nearby businesses, dashcams, traffic cameras, or witnesses who may have recorded the vehicle.',
      'Many regions offer uninsured motorist coverage or statutory victim-assistance funds for reported hit-and-run events.',
    ],
    dos: <String>[
      'Stay at the scene in a safe position and call emergency services if injured.',
      'Record vehicle description details immediately while memory is fresh.',
      'Ask nearby shops or bystanders whether cameras may have captured the road.',
      'File a police report promptly so coverage or support programs remain eligible.',
    ],
    donts: <String>[
      'Do not chase a fleeing vehicle or attempt to block its path.',
      'Do not wait days to notify police or your insurer.',
      'Do not assume you lack options if the other driver cannot be identified.',
    ],
    references: <String>[
      'Local hit-and-run reporting statutes and police filing instructions',
      'Uninsured / unidentified motorist coverage explanations from insurers',
    ],
    glossary: <GlossaryTerm>[
      GlossaryTerm(
        term: 'Hit-and-Run',
        definition:
            'A collision in which an involved driver leaves without stopping to share required information or assist injured people.',
      ),
      GlossaryTerm(
        term: 'Uninsured Motorist Coverage',
        definition:
            'An insurance protection that may help cover losses caused by an uninsured or unidentified fleeing driver.',
      ),
    ],
  ),
  LegalTopic(
    id: 'pedestrian-cyclist-protections',
    title: 'Pedestrian & Cyclist Protections',
    category: 'Vulnerable Users',
    summary:
        'Pedestrians and cyclists face higher injury risk in collisions and receive special consideration under many traffic laws.',
    readMinutes: 3,
    keyPoints: <String>[
      'Drivers generally owe heightened vigilance near crosswalks, school zones, bike lanes, and poorly lit intersections.',
      'Injured pedestrians and cyclists should prioritize medical care, document visible gear or bicycle damage, and request an official incident report.',
      'Preserve damaged helmets, clothing, and mobility equipment unaltered until claim or legal questions are resolved.',
      'Even without driving a car, vulnerable road users may be covered by third-party motor insurance or local compensation schemes.',
    ],
    dos: <String>[
      'Move out of the roadway only if safe and call medical help promptly.',
      'Collect the driver license plate, name, contact, and insurance details.',
      'Photograph the crossing, bike lane markings, lighting, and damaged gear.',
      'Keep damaged helmets, bikes, or torn items as evidence without repairing them first.',
    ],
    donts: <String>[
      'Do not brush off impact injuries because no broken bones are visible.',
      'Do not discard damaged safety gear before documenting it thoroughly.',
      'Do not leave without recording driver details or calling authorities when injured.',
    ],
    references: <String>[
      'Local road rules protecting pedestrians, cyclists, and mobility-aid users',
      'Public transport and road safety authority vulnerable-road-user guides',
    ],
    glossary: <GlossaryTerm>[
      GlossaryTerm(
        term: 'Vulnerable Road User',
        definition:
            'A road participant without the physical protection of an enclosed vehicle, such as a pedestrian, cyclist, or motorcyclist.',
      ),
      GlossaryTerm(
        term: 'Right-of-Way',
        definition:
            'The legal priority determining which road user is permitted to proceed first at a crossing, junction, or lane merge.',
      ),
    ],
  ),
];
