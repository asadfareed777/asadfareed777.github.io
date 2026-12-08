// ───────────────────────────────────────────────────────────────────────────
//  ALL PORTFOLIO CONTENT LIVES HERE.
//  To add a skill / job / project later, edit this file only.
//  Source of truth: cv/Asad_Fareed_CV.pdf
// ───────────────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

// ── Personal ────────────────────────────────────────────────────────────────
const name = 'Asad Fareed';
const initials = 'AF';
const title = 'Senior Android & Flutter Developer';
const tagline =
    'Building secure, scalable mobile systems for the public sector and transit.';
const email = 'asadfareed047@gmail.com';
const phone = '+92 303 9466175';
const phoneRaw = '+923039466175';
const location = 'Lahore, Punjab, Pakistan';
/// Set to true to show the "Request a demo" buttons again.
const showDemoButtons = false;
const githubUrl = 'https://github.com/asadfareed777';
const linkedinUrl = 'https://www.linkedin.com/in/asad-fareed-a9660b193';

/// Shows the green "open to opportunities" pill in the hero.
const openToWork = true;

/// Words typed out under the name in the hero.
const roles = <String>[
  'Senior Android Developer',
  'Flutter Engineer',
  'AFC & NFC Specialist',
  'Facial Recognition & Anti-Spoofing',
];

// ── Stats (all taken from the CV) ───────────────────────────────────────────
class Stat {
  final String value;
  final String label;
  const Stat(this.value, this.label);
}

const stats = <Stat>[
  Stat('6+', 'Years Experience'),
  Stat('3', 'Organisations'),
  Stat('7', 'Play Store Apps'),
  Stat('5', 'OS & Platforms'),
];

// ── About ───────────────────────────────────────────────────────────────────
const aboutParagraphs = <String>[
  'Senior Mobile Application Developer with 6+ years of experience building '
      'enterprise-grade Android and Flutter applications.',
  'My expertise covers Automatic Fare Collection (AFC), open-loop and '
      'closed-loop payment systems, NFC technologies, EMV contactless payments, '
      'MPGS integration, validator software, facial recognition and '
      'anti-spoofing solutions.',
  'I work with Kotlin, Java and Flutter using Clean Architecture and MVVM, and '
      'I build SDKs, REST integrations and large-scale public sector and '
      'transit applications, focused on reliability, maintainability and user '
      'experience.',
];

class Highlight {
  final IconData icon;
  final String title;
  final String text;
  const Highlight(this.icon, this.title, this.text);
}

const highlights = <Highlight>[
  Highlight(Icons.account_balance_outlined, 'Public Sector Scale',
      'Enterprise apps for Punjab Information Technology Board.'),
  Highlight(Icons.nfc_outlined, 'Transit & Payments',
      'AFC, NFC, EMV contactless, MPGS and validator software.'),
  Highlight(Icons.psychology_outlined, 'ML & Computer Vision',
      'Facial recognition and anti-spoofing with TensorFlow Lite and OpenCV.'),
  Highlight(Icons.cloud_off_outlined, 'Offline-First',
      'Apps that keep working in rural and remote areas.'),
];

// ── Skills ──────────────────────────────────────────────────────────────────
class SkillGroup {
  final IconData icon;
  final String title;
  final List<String> items;
  const SkillGroup(this.icon, this.title, this.items);
}

const skillGroups = <SkillGroup>[
  SkillGroup(Icons.code, 'Languages', ['Kotlin', 'Java', 'Dart', 'Python']),
  SkillGroup(Icons.phone_android, 'Mobile', [
    'Android',
    'Flutter',
    'Jetpack Compose',
    'Android Jetpack',
    'Android Studio',
  ]),
  SkillGroup(Icons.devices_outlined, 'Cross-Platform', [
    'Kotlin Multiplatform (KMP)',
    'Compose Multiplatform (CMP)',
    'Flutter',
  ]),
  SkillGroup(Icons.account_tree_outlined, 'Architecture', [
    'Clean Architecture',
    'MVVM',
    'Hilt / Dagger (DI)',
    'Offline-First Architecture',
    'SDK Development',
  ]),
  SkillGroup(Icons.cloud_outlined, 'Networking & Services', [
    'REST APIs',
    'Retrofit',
    'WebSocket & Real-Time Comms',
    'MQTT',
    'Socket.io',
    'Firebase',
    'Google Maps',
  ]),
  SkillGroup(Icons.bolt, 'Async & Data', [
    'Kotlin Coroutines',
    'RxJava',
    'Room',
  ]),
  SkillGroup(Icons.psychology_outlined, 'ML & Computer Vision', [
    'TensorFlow Lite',
    'OpenCV',
    'Computer Vision',
    'Deep Learning',
    'YOLO',
    'Image Segmentation',
    'Image Classification',
    'Facial Recognition',
    'Anti-Spoofing Systems',
    'Machine Learning Integration',
  ]),
  SkillGroup(Icons.auto_awesome_outlined, 'AI & Data Science', [
    'Generative AI',
    'LLMs',
    'NLP',
    'Pandas',
    'Python',
  ]),
  SkillGroup(Icons.payments_outlined, 'Payments & Transit', [
    'Automatic Fare Collection (AFC)',
    'NFC & Smart Card',
    'POS Contactless (NFC) Payments',
    'Payment Gateway Integration',
    'EMV Contactless',
    'MPGS Integration',
    'Open / Closed-Loop Payments',
    'Validator Software',
  ]),
  SkillGroup(Icons.settings_remote_outlined, 'MDM & Device Management', [
    'MDM Servers',
    'Headwind MDM',
    'MeshCentral',
    'Android Agents',
    'Windows Agents',
    'Multi-OS Agents',
  ]),
  SkillGroup(Icons.lock_outline, 'Security & Cryptography', [
    'Cryptography',
    'Hashing',
    'PCI DSS Compliance',
  ]),
  SkillGroup(Icons.rocket_launch_outlined, 'DevOps', [
    'Git',
    'CI/CD Pipelines',
  ]),
];

// ── Experience ──────────────────────────────────────────────────────────────
class Job {
  final String role;
  final String company;
  final String period;
  final bool current;
  final List<String> points;
  const Job(this.role, this.company, this.period, this.points,
      {this.current = false});
}

const jobs = <Job>[
  Job(
    'Mobile Application Developer / Android Developer',
    'Punjab Information Technology Board, Lahore',
    'Dec 2021 – Present',
    [
      'Lead developer on enterprise-grade public sector applications: AFC systems, facial recognition attendance, waste management monitoring and real-time transit platforms.',
      'Architected offline-first solutions for areas with limited or no connectivity.',
      'Integrated ML models (TensorFlow Lite, OpenCV) for facial recognition and anti-spoofing.',
      'Built NFC and smart card features.',
      'Maintained CI/CD pipelines with Git and Firebase.',
    ],
    current: true,
  ),
  Job(
    'Android Developer',
    'Horizam Tech, Lahore',
    'Oct 2020 – Dec 2021',
    [
      'Developed and published multiple Android apps on the Play Store, including NFC-based contact sharing (MetroTap), social networking (Find New Friends) and service marketplace apps (Nails for u, Get Teacher).',
      'Worked with Firebase, Fragments, RecyclerViews and Material Design.',
    ],
  ),
  Job(
    'Android Developer',
    'TalkAgent, Lahore',
    'Feb 2020 – Oct 2020',
    [
      'Built a food delivery rider app (Twidlee Rider), a healthcare lab report app (Camden Care) and a Google Sheets API-driven utility.',
      'Gained experience with RESTful APIs, real-time order tracking and Play Store deployment.',
    ],
  ),
  Job(
    'Android Developer Intern',
    'Punjab Information Technology Board, Lahore',
    'Nov 2019 – Feb 2020',
    [
      'Independently developed a QR code generation/scanning app, a children\'s coloring app and a celebrity image-guessing game.',
      'Gained foundational experience with Android Studio, Git and app deployment.',
    ],
  ),
];

// ── Projects ────────────────────────────────────────────────────────────────
class Project {
  final String title;
  final String org;
  final String period;
  final bool featured;
  final String overview;
  final List<String> features;
  final List<String> tags;
  final String? playStore;
  const Project({
    required this.title,
    required this.org,
    required this.period,
    required this.overview,
    required this.features,
    required this.tags,
    this.featured = false,
    this.playStore,
  });
}

const projects = <Project>[
  Project(
    title: 'Saaf Punjab — Facial Attendance',
    org: 'Punjab Information Technology Board',
    period: 'Jan 2023 – Mar 2023',
    featured: true,
    overview:
        'Enterprise facial recognition attendance system for field workers.',
    features: [
      'Five-pose worker registration',
      'Anti-spoofing using TensorFlow Lite and OpenCV',
      'Geo-fenced check-in within the assigned location',
      'Attendance only within the assigned shift time',
      '24-hour offline attendance for rural and remote areas',
    ],
    tags: ['TensorFlow Lite', 'OpenCV', 'Facial Recognition', 'Anti-Spoofing'],
    playStore:
        'https://play.google.com/store/apps/details?id=pk.pitb.gov.saafpunjabfacial',
  ),
  Project(
    title: 'GRMS',
    org: 'Punjab Information Technology Board',
    period: 'Jun 2023 – Jul 2023',
    featured: true,
    overview:
        'Government Residences Management System for government officers and officials.',
    features: [
      'Registration for allotment',
      'House reservation',
      'Resident profiling',
      'Complaint resolution',
      'Single-click access to essential services',
    ],
    tags: ['Public Sector', 'Android'],
    playStore: 'https://play.google.com/store/apps/details?id=pk.pitb.gov.grms',
  ),
  Project(
    title: 'Saaf Punjab IRIS',
    org: 'Punjab Information Technology Board',
    period: 'Mar 2023 – May 2023',
    overview:
        'Biometric monitoring platform for Waste Management Companies.',
    features: [
      'IRIS-based identification',
      'Daily attendance evaluation of supervisors and field workers',
    ],
    tags: ['Biometrics', 'IRIS', 'Public Sector'],
    playStore:
        'https://play.google.com/store/apps/details?id=pk.gov.pitb.saafpunjab.iris',
  ),
  Project(
    title: 'MetroTap',
    org: 'Horizam Tech',
    period: 'May 2021 – Dec 2021',
    overview:
        'Instant, NFC-based way to share contact information with a tap.',
    features: [
      'Tap an NFC card to share social profiles, websites and payment links',
      'Published on the Google Play Store',
    ],
    tags: ['NFC', 'Smart Card', 'Android Studio'],
    playStore:
        'https://play.google.com/store/apps/details?id=com.horizam.MetroTap',
  ),
  Project(
    title: 'Camden Care',
    org: 'TalkAgent',
    period: 'Feb 2020 – Mar 2020',
    overview:
        'Mobile app for Camden Health System to access lab reports securely.',
    features: [
      'Secure access to lab reports',
      'Published on the Google Play Store',
    ],
    tags: ['Healthcare', 'Android'],
    playStore:
        'https://play.google.com/store/apps/details?id=com.camdencare.app',
  ),
  Project(
    title: 'Auto Silent Application',
    org: 'Final Year Project',
    period: 'Jul 2018 – Jul 2019',
    overview:
        'Switches the device ringer to silent mode automatically.',
    features: [
      'Based on user-defined locations',
      'Based on user-defined time schedules',
    ],
    tags: ['Android', 'Location Services'],
    playStore: 'https://play.google.com/store/apps/details?id=com.asad.fareed',
  ),
];

// ── Flagship: Punjab Masstransit Authority (shown full width, first) ───────
class TransitLine {
  final String name;
  final String note;
  final Color color;
  const TransitLine(this.name, this.note, this.color);
}

class Subsystem {
  final IconData icon;
  final String title;
  final List<String> points;
  const Subsystem(this.icon, this.title, this.points);
}

class Flagship {
  final String title;
  final String org;
  final String period;
  final String overview;
  final String banner; // original ecosystem graphic
  final String logo; // optional: drop the official PITB logo here
  final List<String> photos; // optional extra images for the gallery
  final List<Stat> stats;
  final List<TransitLine> lines;
  final List<String> fleet;
  final List<String> payments;
  final List<Subsystem> subsystems;
  final List<String> tags;
  final String playStore;
  const Flagship({
    required this.title,
    required this.org,
    required this.period,
    required this.overview,
    required this.banner,
    required this.logo,
    required this.photos,
    required this.stats,
    required this.lines,
    required this.fleet,
    required this.payments,
    required this.subsystems,
    required this.tags,
    required this.playStore,
  });

  List<String> get gallery => [banner, ...photos];
}

const pma = Flagship(
  title: 'Punjab Masstransit Authority (PMA)',
  org: 'Punjab Information Technology Board',
  period: 'Apr 2022 – Present',
  overview:
      'End-to-end Automatic Fare Collection (AFC) and passenger information '
      'platform for Punjab\'s public transport. One ecosystem connects the '
      'Transit Punjab passenger app, POS terminals, on-bus and station '
      'validators, metro turnstiles and bus hardware (CAN, GPS, SIM, LAN, '
      'MDVR) to a single '
      'back office, with certified open-loop card payments alongside '
      'closed-loop transit cards.',
  banner: 'assets/images/pma/ecosystem.webp',
  logo: 'assets/images/pitb_logo.png',
  // Add real photos/screenshots here, e.g. 'assets/images/pma/app_1.webp'
  photos: [],
  stats: [
    Stat('3', 'Service lines'),
    Stat('3', 'Bus manufacturers'),
    Stat('6', 'Connected subsystems'),
    Stat('L3', 'EMV certification'),
  ],
  lines: [
    TransitLine('Metro Bus', 'BRT', Color(0xFFFF2D55)),
    TransitLine('Speedo', 'Urban & feeder', Color(0xFFFFB300)),
    TransitLine('Electro', 'Electric buses', Color(0xFF00E58A)),
  ],
  fleet: ['Yutong', 'Foton', 'Higer'],
  payments: ['MPGS', 'Mastercard', 'Visa', 'EMV L3 certified'],
  subsystems: [
    Subsystem(Icons.smartphone_outlined, 'Passenger App (Transit Punjab)', [
      'Live arrival and departure updates',
      'Network maps and journey planning',
      'Disruption alerts and schedule changes',
      'Published on Google Play',
    ]),
    Subsystem(Icons.point_of_sale_outlined, 'POS Terminals', [
      'Transit card sales and top-ups',
      'Contactless EMV and closed-loop card acceptance',
      'Works online and offline, syncing queued transactions when connectivity returns',
    ]),
    Subsystem(Icons.contactless_outlined, 'Validators', [
      'On-bus and station validators',
      'NFC/RFID smart cards, EMV contactless and QR tickets',
      'Vendor SDKs behind a thread-safe, coroutine-based SDK layer',
      'Validates online and offline, uploading offline taps once reconnected',
    ]),
    Subsystem(Icons.door_sliding_outlined, 'Turnstiles & Gates', [
      'Station gate control driven by validation results',
      'Windows gate PCs and Android validators managed remotely',
      'Allow-listed commands, audit logging and RBAC',
    ]),
    Subsystem(Icons.directions_bus_outlined, 'Bus Hardware Integration', [
      'CAN bus protocols for live vehicle data',
      'GPS tracking for live location and arrival times',
      'Internet SIM (cellular) connectivity for real-time sync',
      'On-board LAN and network switch linking validators and devices',
      'MDVR (mobile digital video recorder) integration',
      'Digital I/O for on-board signals',
      'Across Yutong, Foton and Higer buses',
    ]),
    Subsystem(Icons.credit_card_outlined, 'Payments & Certification', [
      'MPGS integration for Mastercard and Visa',
      'Open-loop EMV contactless alongside closed-loop transit cards',
      'EMV L3 certification with Mastercard and Visa',
      'PCI DSS compliance project',
    ]),
  ],
  tags: [
    'AFC',
    'EMV Contactless',
    'MPGS',
    'NFC / RFID',
    'CAN Bus',
    'GPS',
    'Vendor SDKs',
    'Kotlin',
    'Coroutines',
    'Clean Architecture',
    'MVVM',
    'Offline-First',
  ],
  playStore:
      'https://play.google.com/store/apps/details?id=pk.pitb.punjab.masstransit.punjab_masstransit_authority',
);

/// Shown under the work projects.
const projectsDisclaimer =
    'Disclaimer: The work projects shown here were built during my employment '
    'and are the property of their respective organisations (Punjab '
    'Information Technology Board, Punjab Masstransit Authority, Horizam Tech, '
    'TalkAgent and their clients). All app names, logos, trademarks, content '
    'and source code belong to their respective owners and are shown only to '
    'describe my role and contributions. Third-party names such as Mastercard, '
    'Visa, Yutong, Foton and Higer are trademarks of their owners and are '
    'mentioned for description only; no affiliation or endorsement is implied. '
    'Diagrams are my own illustrations, and no confidential information is '
    'disclosed.';

// ── Payments & EMV certification ────────────────────────────────────────────
class Expertise {
  final IconData icon;
  final String title;
  final String detail;
  const Expertise(this.icon, this.title, this.detail);
}

const paymentStats = <Stat>[
  Stat('L3', 'Mastercard & Visa certification'),
  Stat('MPGS', 'Payment gateway integration'),
  Stat('NFC', 'Contactless on validators & POS'),
  Stat('EMV', 'Transaction data & cryptograms'),
];

const paymentExpertise = <Expertise>[
  Expertise(Icons.data_object, 'EMV transaction data',
      'Assemble and parse the EMV data for contact and contactless payments: transaction details, application selection, risk and verification results, and the application cryptogram that secures every payment.'),
  Expertise(Icons.contactless_outlined, 'Contactless (NFC) acceptance',
      'Tap-to-pay with Mastercard and Visa cards on Android validators and POS terminals, integrated through vendor payment SDKs.'),
  Expertise(Icons.lock_outline, 'Secure submission',
      'Encrypted, signed transaction payloads sent to the server over TLS, with card data handled in line with PCI DSS practices.'),
  Expertise(Icons.hub_outlined, 'Server-side processing',
      'Back-office validation, storage and routing of each transaction, for validators working both online and offline.'),
  Expertise(Icons.account_balance_outlined, 'MPGS integration',
      'Mastercard Payment Gateway Services (MPGS) integration for card authorisation and response handling.'),
  Expertise(Icons.verified_outlined, 'L3 certification',
      'Mastercard and Visa Level 3 certification of validators and POS terminals, using FIME Savvi test tooling.'),
];

const certificationSteps = <Expertise>[
  Expertise(Icons.checklist_rtl, 'Plan',
      'Map the Mastercard and Visa L3 test plans to the terminal and host configuration.'),
  Expertise(Icons.play_circle_outline, 'Run',
      'Execute the test cases with brand test cards and FIME Savvi tooling.'),
  Expertise(Icons.manage_search, 'Analyse',
      'Review terminal and host logs, and verify transaction data and cryptogram results against the expected outcome.'),
  Expertise(Icons.build_outlined, 'Fix & re-run',
      'Tune kernel configuration and host messaging, then re-run any failed cases.'),
  Expertise(Icons.workspace_premium_outlined, 'Certify',
      'Submit the results for brand review and approval.'),
];

const paymentTools = <String>[
  'FIME Savvi',
  'FIME test tools',
  'Mastercard',
  'Visa',
  'MPGS',
  'EMV L3',
  'EMV contact & contactless',
  'PCI DSS',
];

// ── Personal projects (open source, on GitHub) ─────────────────────────────
//  Images live in assets/images/projects/<slug>/ : banner.webp + one .webp
//  per screen. Add a new app by adding a folder there, listing it in
//  pubspec.yaml and adding an entry below.
class AgentInfo {
  final String name;
  final bool live; // false = planned
  final String detail;
  const AgentInfo(this.name, this.live, this.detail);
}

class PersonalProject {
  final String name;
  final String slug; // folder under assets/images/projects/
  final String category;
  final bool flutter; // false = native Android
  final String headline;
  final String summary;
  final List<String> features;
  final List<String> tags;
  final List<String> screens; // file names without .webp
  final String? repo; // null = source not shown
  final String? demoUrl; // shown when there is no repo link
  final Color color;
  final bool featured; // full-width card shown first
  final String? platformLabel; // overrides the Android/Flutter chip
  final IconData? platformIcon;
  final double thumbAspect; // screen thumbnails: width / height
  final List<AgentInfo> agents;
  const PersonalProject({
    required this.name,
    required this.slug,
    required this.category,
    required this.flutter,
    required this.headline,
    required this.summary,
    required this.features,
    required this.tags,
    required this.screens,
    this.repo,
    this.demoUrl,
    required this.color,
    this.featured = false,
    this.platformLabel,
    this.platformIcon,
    this.thumbAspect = 414 / 868,
    this.agents = const [],
  });

  String get banner => 'assets/images/projects/$slug/banner.webp';
  String screen(String s) => 'assets/images/projects/$slug/$s.webp';
  List<String> get gallery => [banner, for (final s in screens) screen(s)];
}

const personalProjects = <PersonalProject>[
  PersonalProject(
    name: 'Sentinel MDM',
    slug: 'sentinel',
    category: 'Enterprise · Mobile Device Management',
    flutter: false,
    platformLabel: 'ANDROID AGENT · SPRING BOOT SERVER',
    platformIcon: Icons.admin_panel_settings_outlined,
    headline: 'Enroll, monitor and control every device from one panel.',
    summary:
        'A self-hosted Mobile Device Management platform: a Java Spring Boot '
        'server with a web admin panel, and an always-on Android agent that '
        'receives commands in real time over its own WebSocket push channel, '
        'with no Google FCM dependency. It works fully air-gapped, and every '
        'command is gated by what the device allows (device admin, device '
        'owner or root).',
    features: [
      'QR enrollment and device-owner provisioning',
      'Real-time commands over WebSocket, with HTTP fallback and queued delivery on reconnect',
      'Versioned configurations: silent app install, update and remove, auto-update to latest or pin a version',
      'Kiosk mode, block apps and settings, manage app permissions',
      'Live screen mirroring and remote tap, swipe, key and text input, with or without root',
      'Remote lock, reboot and factory reset; audited remote shell and ADB over network on rooted devices',
      'Fresh GPS location and history; battery, storage and network history; photo reports; contacts; agent logs',
      'On-device URL filtering and ad blocking through a local DNS VPN, no root needed',
      'Dashboard with charts and notifications, groups, CSV import/export and PDF reports',
      'Admin roles with TOTP 2FA, audit log, lockout after failed logins and a third-party diagnostics API',
    ],
    tags: [
      'Java 21',
      'Spring Boot',
      'Kotlin',
      'Jetpack Compose',
      'WebSockets',
      'Device Owner API',
      'VpnService',
      'MediaProjection',
      'AccessibilityService',
      'JWT + TOTP',
    ],
    screens: ['architecture', 'capabilities', 'features', 'agent'],
    thumbAspect: 16 / 9,
    agents: [
      AgentInfo('Android agent', true,
          'Kotlin + Compose. Always-on foreground service that restarts on boot, update and task removal, with a WorkManager watchdog. Executes commands and policies and reports telemetry.'),
      AgentInfo('Windows agent', false,
          'Windows service on the same WebSocket protocol. Data model and capability gating are already in place.'),
      AgentInfo('iOS', false, 'Planned through the Apple MDM protocol.'),
    ],
    demoUrl:
        'mailto:asadfareed047@gmail.com?subject=Sentinel%20MDM%20demo',
    color: Color(0xFF5C7CFF),
    featured: true,
  ),
  PersonalProject(
    name: 'Larchpurse',
    slug: 'larchpurse',
    category: 'Fintech · Digital Wallet',
    flutter: false,
    headline: 'Banking that fits in your pocket.',
    summary:
        'A production-grade Android wallet with a real-time balance, instant transfers, spending insights and card controls.',
    features: [
      'Real-time balance dashboard driven by Room and Kotlin Flow',
      'P2P transfers with domain-level validation (limits, insufficient funds)',
      'Spending insights drawn with custom Compose Canvas charts',
      'Card controls: freeze, monthly limits and virtual cards',
    ],
    tags: ['Kotlin', 'Jetpack Compose', 'Clean Architecture', 'MVVM', 'Hilt', 'Room'],
    screens: ['home', 'transfer', 'insights', 'cards'],
    repo: 'https://github.com/asadfareed777/larchpurse-wallet',
    color: Color(0xFF34D399),
  ),
  PersonalProject(
    name: 'Cobaltdusk',
    slug: 'cobaltdusk',
    category: 'Astronomy · Live Sky Map',
    flutter: false,
    headline: 'The night sky, in your hand.',
    summary:
        'Point your phone at the sky to identify stars, planets and constellations, computed offline from real orbital mechanics.',
    features: [
      'Rotation-vector sensor fusion for smooth camera pointing',
      'Custom stereographic sky renderer in Compose Canvas',
      'Offline astronomy engine for the Sun, Moon and planets',
      'Time travel ±12h, rise/set times and a "Tonight" dashboard',
    ],
    tags: ['Kotlin', 'Jetpack Compose', 'Sensor Fusion', 'Canvas', 'Hilt', 'Offline-First'],
    screens: ['sky', 'tonight', 'planet', 'time-travel'],
    repo: 'https://github.com/asadfareed777/cobaltdusk-skymap',
    color: Color(0xFFFBBF24),
  ),
  PersonalProject(
    name: 'Tiffinwing',
    slug: 'tiffinwing',
    category: 'Food Delivery · Live Tracking',
    flutter: false,
    headline: 'Watch dinner ride to your door.',
    summary:
        'Order from local kitchens and follow the rider live on the map, streamed over WebSockets with auto-reconnect.',
    features: [
      'Live courier updates over WebSockets with exponential-backoff reconnects',
      'Pure reducer that safely handles late, duplicate and out-of-order messages',
      'Custom Canvas map with A* routing and smooth marker animation',
      'Node.js tracking server with an end-to-end test in CI',
    ],
    tags: ['Kotlin', 'Jetpack Compose', 'WebSockets', 'OkHttp', 'Node.js', 'Hilt'],
    screens: ['home', 'restaurant', 'checkout', 'tracking'],
    repo: 'https://github.com/asadfareed777/tiffinwing-delivery',
    color: Color(0xFFFF7A45),
  ),
  PersonalProject(
    name: 'ChahalQadmi',
    slug: 'chahalqadmi',
    category: 'Step & Activity Tracker',
    flutter: false,
    headline: 'Every walk becomes a path you can see.',
    summary:
        'Counts steps in the background with the phone\'s step sensor, then turns each day into an evening stroll, with streaks, weekly charts and goal advice.',
    features: [
      'Background counting with a health foreground service',
      'Own accelerometer step detector for phones without a step sensor',
      'Reboot-safe counting, streaks, weekly charts and smart goal advice',
      'Pure-Kotlin core with 27 unit tests, run in CI',
    ],
    tags: ['Kotlin', 'Jetpack Compose', 'Foreground Service', 'Sensors', 'Room', 'Hilt'],
    screens: ['today', 'walks', 'settings', 'start'],
    repo: 'https://github.com/asadfareed777/chahalqadmi-steps',
    color: Color(0xFFF5A524),
  ),
  PersonalProject(
    name: 'Balmwing',
    slug: 'balmwing',
    category: 'Healthcare · Telemedicine',
    flutter: true,
    headline: 'Your doctor, one tap away.',
    summary:
        'A cross-platform telehealth app: find specialists, book in seconds, consult over video and track your vitals.',
    features: [
      'Doctor search with specialty filters and ratings',
      'Smart slot booking that excludes past and booked slots',
      'Video consultation screen with live call state',
      'Health records with custom-painted vitals charts',
    ],
    tags: ['Flutter', 'Dart', 'BLoC', 'Clean Architecture', 'go_router', 'get_it'],
    screens: ['home', 'doctor', 'appointments', 'call', 'records'],
    repo: 'https://github.com/asadfareed777/balmwing-telehealth',
    color: Color(0xFF2DD4BF),
  ),
  PersonalProject(
    name: 'Trolleywren',
    slug: 'trolleywren',
    category: 'E-commerce · Shopping',
    flutter: true,
    headline: 'Shop it. Bag it. Check out in seconds.',
    summary:
        'A polished storefront with search, filters, a persistent bag, promo codes and a validated three-step checkout.',
    features: [
      'Search, filters, sorting, colour and size variants, wishlist',
      'Bag that survives restarts, promo codes and free-shipping rules',
      'Three-step checkout with real card validation (Luhn, expiry, CVC)',
      'Riverpod state and a pure-Dart pricing engine, 50 tests in CI',
    ],
    tags: ['Flutter', 'Dart', 'Riverpod', 'go_router', 'Material 3'],
    screens: ['shop', 'product', 'bag', 'checkout', 'orders'],
    repo: 'https://github.com/asadfareed777/trolleywren-shopping',
    color: Color(0xFF8B7CF6),
  ),
];

// ── AI & Machine Learning ───────────────────────────────────────────────────
class AiCapability {
  final String title;
  final String detail;
  final String image; // file name in assets/images/ai/ (without .webp)
  final List<String> tags;
  final Color color;
  const AiCapability(this.title, this.detail, this.image, this.tags, this.color);

  String get asset => 'assets/images/ai/$image.webp';
}

const aiCapabilities = <AiCapability>[
  AiCapability(
      'Object Detection',
      'Find and label many objects in photos and live video, with boxes and confidence scores.',
      'object_detection',
      ['YOLO', 'Real-time', 'On-device'],
      Color(0xFF22D3EE)),
  AiCapability(
      'Image Classification',
      'Sort images into categories, from quality checks to scene and product recognition.',
      'image_classification',
      ['MobileNetV3', 'EfficientNet', 'Transfer learning'],
      Color(0xFFA78BFA)),
  AiCapability(
      'Image Segmentation',
      'Pixel-level masks that separate each object from the background.',
      'image_segmentation',
      ['Semantic', 'Instance', 'Masks'],
      Color(0xFFF472B6)),
  AiCapability(
      'Text Classification',
      'Tag and route text automatically: sentiment, spam, intent or topic.',
      'text_classification',
      ['Sentiment', 'Spam', 'Intent'],
      Color(0xFF34E3A0)),
  AiCapability(
      'Generative AI',
      'Apps powered by LLMs and generative models: assistants, content and image generation.',
      'generative_ai',
      ['LLMs', 'RAG', 'Prompting'],
      Color(0xFFF472B6)),
  AiCapability(
      'NLP Models',
      'Understand language: entities, intent, summaries and search across documents.',
      'nlp',
      ['NER', 'Summarisation', 'Semantic search'],
      Color(0xFFFBBF24)),
  AiCapability(
      'Deep Learning',
      'Design, train and fine-tune neural networks, then optimise them for mobile.',
      'deep_learning',
      ['CNNs', 'Fine-tuning', 'ONNX / TFLite'],
      Color(0xFFA78BFA)),
  AiCapability(
      'Machine Learning',
      'Classical models for prediction and analysis on structured data.',
      'machine_learning',
      ['Pandas', 'Regression', 'Classification'],
      Color(0xFF22D3EE)),
];

const aiProjects = <PersonalProject>[
  PersonalProject(
    name: 'Facial Recognition & Anti-Spoofing',
    slug: 'facial',
    category: 'AI · Computer Vision',
    flutter: false,
    platformLabel: 'ON-DEVICE AI · ANDROID',
    platformIcon: Icons.face_retouching_natural,
    headline: 'Recognise faces and catch spoofs, fully offline.',
    summary:
        'An Android facial recognition SDK and app that enrols, recognises '
        'and verifies people in real time on ordinary phones. It combines ML '
        'Kit face detection, a FaceNet-512 embedding model and a two-model '
        'anti-spoofing check on TensorFlow Lite, with no cloud and no IR or '
        'depth sensor.',
    features: [
      'Real-time face detection with ML Kit: landmarks, head pose, eye-open and smile probability',
      'FaceNet-512 embeddings on TensorFlow Lite, matched by cosine similarity and Euclidean distance',
      'Liveness check: two anti-spoofing models on different crop scales, fused into one score',
      'Every match is checked for photo and screen replay spoofs before it is accepted',
      'Guided five-pose enrolment (center, left, right, up, down) from head angles, with a still-pose timer',
      'Quality gate rejects closed eyes and smiling captures, and blocks duplicate names and already enrolled faces',
      'Models ship encrypted inside a reusable Android library and are decrypted in native C++ code at runtime',
      'Enrolled faces stored locally with Room; face data never leaves the device',
      'CameraX with front and back lens switching, built with MVVM, Hilt and coroutines',
    ],
    tags: [
      'Kotlin',
      'TensorFlow Lite',
      'ML Kit',
      'CameraX',
      'OpenCV',
      'FaceNet-512',
      'Anti-Spoofing',
      'JNI / C++',
      'Room',
      'Hilt',
    ],
    screens: ['pipeline', 'enrolment', 'antispoof', 'privacy'],
    thumbAspect: 16 / 9,
    demoUrl:
        'mailto:asadfareed047@gmail.com?subject=Facial%20recognition%20demo',
    color: Color(0xFFA78BFA),
    featured: true,
  ),
];

// ── Education ───────────────────────────────────────────────────────────────
class Edu {
  final String degree;
  final String school;
  final String year;
  final String? note;
  const Edu(this.degree, this.school, this.year, {this.note});
}

const education = <Edu>[
  Edu('Bachelor of Sciences in Computer Science',
      'COMSATS Institute of Information Technology, Vehari', '2019',
      note: 'GPA 3.6'),
  Edu('FSC', 'Government Post Graduate College, Burewala', '2015'),
  Edu('Matriculation', 'Quaid Public School, Burewala', '2013'),
];

class Cert {
  final String title;
  final String issuer;
  final String? image; // asset path, shown when the card is tapped
  const Cert(this.title, this.issuer, {this.image});
}

const certifications = <Cert>[
  Cert('PCI DSS Compliance Project',
      'Certificate of Completion of Training · 360 Technologies (Pvt) Ltd. with Punjab Information Technology Board',
      image: 'assets/images/pci_dss_certificate.jpg'),
  Cert('Computer System Engineering (2013)', ''),
];
class Award {
  final String title;
  final String subtitle;
  final String? image; // shown when the card is tapped
  final String? pdf; // downloadable copy
  const Award(this.title, this.subtitle, {this.image, this.pdf});
}

const awards = <Award>[
  Award('Tech Innovator of the Year',
      'Award · Software Engineering Team Awards, Punjab Information Technology Board',
      image: 'assets/images/tech_innovator_certificate.jpg',
      pdf: 'assets/certificates/tech_innovator_of_the_year.pdf'),
  Award('Award', 'Best Cultural Representative (2016)'),
];
