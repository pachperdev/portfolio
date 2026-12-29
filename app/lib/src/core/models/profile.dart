import 'package:flutter/material.dart';

import '../i18n/app_language.dart';

// ---------------------------------------------------------------- models

/// A single approximate, public-fact metric shown on the home screen.
class StatItem {
  const StatItem({
    required this.value,
    required this.suffix,
    required this.label,
  });

  final int value;
  final String suffix;
  final Localized label;
}

/// One career highlight rendered as a transaction-style activity row.
class ActivityItem {
  const ActivityItem({
    required this.icon,
    required this.period,
    required this.title,
    required this.subtitle,
    this.delta,
  });

  final IconData icon;
  final String period;
  final Localized title;
  final Localized subtitle;
  final String? delta;
}

/// One role in the experience timeline, with bilingual detail bullets.
class ExperienceEntry {
  const ExperienceEntry({
    required this.org,
    required this.period,
    required this.role,
    required this.location,
    required this.dates,
    required this.bullets,
  });

  final String org;
  final String period;
  final Localized role;
  final Localized location;
  final Localized dates;
  final List<Localized> bullets;
}

/// One education record.
class EducationEntry {
  const EducationEntry({
    required this.org,
    required this.degree,
    required this.location,
    required this.dates,
    this.note,
  });

  final Localized org;
  final Localized degree;
  final String location;
  final String dates;
  final Localized? note;
}

/// An outbound link (store, repo, or site) on a [Project] card.
class ProjectLink {
  const ProjectLink({
    required this.label,
    required this.url,
    required this.icon,
  });

  final Localized label;
  final String url;
  final IconData icon;
}

/// A shipped project shown on the projects screen.
class Project {
  const Project({
    required this.monogram,
    required this.name,
    required this.tagline,
    required this.description,
    required this.tech,
    required this.links,
    this.isPortfolio = false,
  });

  final String monogram;
  final Localized name;
  final Localized tagline;
  final Localized description;
  final List<String> tech;
  final List<ProjectLink> links;

  /// True for the meta-card describing this portfolio itself; its card gains
  /// a context-aware link (full screen / site) at render time.
  final bool isPortfolio;
}

/// A titled group of skill chips.
class SkillGroup {
  const SkillGroup({required this.title, required this.items});

  final Localized title;
  final List<Localized> items;
}

/// A core-stack row with an animated proficiency indicator.
class StackMeter {
  const StackMeter({
    required this.label,
    required this.detail,
    required this.fill,
  });

  final String label;
  final Localized detail;

  /// Decorative fill fraction (0..1) for the animated indicator.
  final double fill;
}

/// A contact "key" (Bre-B homage): tapping it launches [url].
class ContactKey {
  const ContactKey({
    required this.icon,
    required this.value,
    required this.kind,
    required this.url,
  });

  final IconData icon;
  final String value;
  final Localized kind;
  final String url;
}

// ----------------------------------------------------------------- data

/// Static, immutable portfolio content.
///
/// Mirrors the approved bilingual CV data (the single source of truth). Per
/// the content rules, Bre-B / Bancolombia work is always framed as team work
/// and no private business metrics are exposed.
abstract final class ProfileData {
  static const String name = 'Mauricio Andrés Pacheco Pérez';
  static const String role = 'Mobile Tech Lead';
  static const String stack = 'Flutter · Kotlin · Swift';
  static const String location = 'Cali, Colombia';
  static const String monogram = 'MP';
  static const String badge = 'AI-First';

  static const List<StatItem> stats = [
    StatItem(
      value: 5,
      suffix: '+',
      label: Localized(es: 'Años en móvil', en: 'Years in mobile'),
    ),
    StatItem(
      value: 2,
      suffix: '',
      label: Localized(
        es: 'Apps fintech en producción',
        en: 'Fintech apps in production',
      ),
    ),
    StatItem(
      value: 9,
      suffix: 'M+',
      label: Localized(
        es: 'Clientes de Mi Bancolombia (equipo)',
        en: 'Mi Bancolombia clients (team)',
      ),
    ),
  ];

  static const List<ActivityItem> activity = [
    ActivityItem(
      icon: Icons.rocket_launch_rounded,
      period: '2025 – 2026',
      delta: '+1 app',
      title: Localized(es: 'Lanzamiento de Creditop', en: 'Creditop launch'),
      subtitle: Localized(
        es: 'De cero a producción en App Store y Google Play',
        en: 'From zero to production on the App Store and Google Play',
      ),
    ),
    ActivityItem(
      icon: Icons.key_rounded,
      period: '2024 – 2025',
      title: Localized(
        es: 'Piloto Bre-B, con el equipo',
        en: 'Bre-B pilot, with the team',
      ),
      subtitle: Localized(
        es: 'Front móvil de llaves de pago en Mi Bancolombia',
        en: 'Payment-keys mobile front end in Mi Bancolombia',
      ),
    ),
    ActivityItem(
      icon: Icons.favorite_rounded,
      period: '2023 – 2024',
      delta: '+2 apps',
      title: Localized(
        es: 'Salud digital en Bop Solutions',
        en: 'Digital health at Bop Solutions',
      ),
      subtitle: Localized.same('Tutti Saúde · Videoconsulta Compensar'),
    ),
    ActivityItem(
      icon: Icons.school_rounded,
      period: '2022',
      title: Localized(
        es: 'Ingeniero Electrónico, con honores',
        en: 'Electronic Engineer, with honors',
      ),
      subtitle: Localized(
        es: 'Pergamino al Mérito Científico — Universidad del Norte',
        en: 'Scientific Merit Award — Universidad del Norte',
      ),
    ),
    ActivityItem(
      icon: Icons.code_rounded,
      period: '2021',
      title: Localized(es: 'Primeras apps Flutter', en: 'First Flutter apps'),
      subtitle: Localized(
        es: 'Freelance: e-commerce y retail, con módulos nativos',
        en: 'Freelance: e-commerce and retail, with native modules',
      ),
    ),
  ];

  static const List<ExperienceEntry> experience = [
    ExperienceEntry(
      org: 'Creditop',
      period: '2025',
      role: Localized.same('Mobile Tech Lead'),
      location: Localized(
        es: 'Bogotá, Colombia (Remoto)',
        en: 'Bogotá, Colombia (Remote)',
      ),
      dates: Localized(es: 'Oct 2025 – Dic 2026', en: 'Oct 2025 – Dec 2026'),
      bullets: [
        Localized(
          es:
              'Construí la app de Creditop desde cero hasta su lanzamiento, '
              'definiendo la arquitectura (Flutter, Clean Architecture, MVVM) '
              'e integraciones nativas en Kotlin/Swift.',
          en:
              'Built the Creditop mobile app from scratch to public launch, '
              'defining the architecture (Flutter, Clean Architecture, MVVM) '
              'and native integrations in Kotlin/Swift.',
        ),
        Localized(
          es:
              'Establecí pipelines de CI/CD con pruebas unitarias y de '
              'widgets, habilitando releases continuos en App Store y '
              'Google Play.',
          en:
              'Established CI/CD pipelines with unit and widget testing, '
              'enabling continuous releases on the App Store and Google Play.',
        ),
        Localized(
          es:
              'Lideré un flujo de trabajo AI-First, usando desarrollo '
              'asistido por IA para acelerar la entrega manteniendo el '
              'criterio técnico y las decisiones de arquitectura.',
          en:
              'Led an AI-First workflow, leveraging AI-assisted development '
              'to accelerate delivery while owning technical judgment and '
              'architecture decisions.',
        ),
        Localized(
          es:
              'Dirigí decisiones de producto, diseño y stakeholders '
              '(clientes y proveedores), priorizando el roadmap con métricas.',
          en:
              'Drove product, design, and stakeholder decisions across '
              'clients and vendors, prioritizing the roadmap with metrics.',
        ),
        Localized(
          es:
              'Entregué una app estable desde el día 1, sin caídas en las '
              'primeras horas de tráfico real.',
          en:
              'Delivered an app stable from day one, with zero downtime '
              'during the first hours of real traffic.',
        ),
      ],
    ),
    ExperienceEntry(
      org: 'Capgemini · Bancolombia',
      period: '2024',
      role: Localized(
        es: 'Desarrollador Móvil Flutter Senior',
        en: 'Senior Mobile Flutter Developer',
      ),
      location: Localized(
        es: 'Medellín, Colombia (Remoto)',
        en: 'Medellín, Colombia (Remote)',
      ),
      dates: Localized.same('Jun 2024 – Oct 2025'),
      bullets: [
        Localized(
          es:
              'Trabajé con el equipo que construyó el front móvil del piloto '
              'de llaves de pago de Bancolombia (Bre-B), la entrada de los '
              'clientes del banco al sistema de pagos inmediatos del Banco '
              'de la República.',
          en:
              "Worked with the team that built the mobile front end of "
              "Bancolombia's payment-keys pilot (Bre-B), the bank's entry "
              "point to Colombia's Central Bank instant-payments system.",
        ),
        Localized(
          es:
              'Integré APIs síncronas y asíncronas para transacciones '
              'seguras en flujos críticos de alta disponibilidad.',
          en:
              'Integrated synchronous and asynchronous APIs for secure '
              'transactions across high-availability critical flows.',
        ),
        Localized(
          es:
              'Apliqué Clean Architecture y patrones reactivos en módulos '
              'de pagos.',
          en:
              'Applied Clean Architecture and reactive patterns in payment '
              'modules.',
        ),
        Localized(
          es:
              'Construí widgets Flutter reutilizables sobre el design system '
              'corporativo y escribí pruebas unitarias, de widgets y de '
              'rendimiento en CI/CD (GitLab CI, Azure DevOps).',
          en:
              'Built reusable Flutter widgets on the corporate design system '
              'and wrote unit, widget, and performance tests running in '
              'CI/CD (GitLab CI, Azure DevOps).',
        ),
      ],
    ),
    ExperienceEntry(
      org: 'Bop Solutions LLC',
      period: '2023',
      role: Localized(es: 'Desarrollador Flutter', en: 'Flutter Developer'),
      location: Localized(
        es: 'Miami, FL, EE. UU. (Remoto)',
        en: 'Miami, FL, USA (Remote)',
      ),
      dates: Localized(es: 'Abr 2023 – Jun 2024', en: 'Apr 2023 – Jun 2024'),
      bullets: [
        Localized(
          es:
              'Desarrollé apps móviles y web con Flutter para clientes de '
              'salud digital en EE. UU. y Colombia (Tutti Saúde, '
              'Videoconsulta Compensar).',
          en:
              'Developed mobile and web apps with Flutter for digital-health '
              'clients in the U.S. and Colombia (Tutti Saúde, Videoconsulta '
              'Compensar).',
        ),
        Localized(
          es:
              'Integré múltiples APIs de backend (autenticación, registro de '
              'usuarios) y soporte multi-idioma, mejorando la eficiencia de '
              'carga de datos.',
          en:
              'Integrated multiple backend APIs (authentication, user '
              'registration) and multi-language support, improving data-load '
              'efficiency.',
        ),
        Localized(
          es:
              'Implementé un sistema de notificaciones push junto al equipo '
              'de backend, mejorando la retención de usuarios.',
          en:
              'Implemented a push-notification system with the backend team, '
              'improving user retention.',
        ),
        Localized(
          es: 'Publiqué y mantuve las apps en App Store y Google Play.',
          en: 'Published and maintained apps on the App Store and Google Play.',
        ),
      ],
    ),
    ExperienceEntry(
      org: 'Globant',
      period: '2022',
      role: Localized(
        es: 'Desarrollador Móvil Flutter',
        en: 'Mobile Flutter Developer',
      ),
      location: Localized(es: 'Colombia (Remoto)', en: 'Colombia (Remote)'),
      dates: Localized(es: 'Feb 2022 – Ago 2022', en: 'Feb 2022 – Aug 2022'),
      bullets: [
        Localized(
          es:
              'Escribí pruebas unitarias, de widgets y funcionales para '
              'asegurar la calidad y estabilidad de una app Flutter en '
              'producción.',
          en:
              'Wrote unit, widget, and functional tests to ensure the '
              'quality and stability of a production Flutter app.',
        ),
        Localized(
          es:
              'Entregué nuevas características visuales y mejoras de UX; '
              'gestioné el estado con BLoC y Provider.',
          en:
              'Delivered new visual features and UX improvements; managed '
              'state with BLoC and Provider.',
        ),
        Localized(
          es:
              'Colaboré mediante pull requests y code reviews con los '
              'equipos de desarrollo y soporte.',
          en:
              'Collaborated through pull requests and code reviews across '
              'development and support teams.',
        ),
      ],
    ),
    ExperienceEntry(
      org: 'Freelance',
      period: '2021',
      role: Localized(
        es: 'Desarrollador Móvil Flutter',
        en: 'Mobile Flutter Developer',
      ),
      location: Localized(es: 'Colombia (Remoto)', en: 'Colombia (Remote)'),
      dates: Localized.same('Feb 2021 – Nov 2021'),
      bullets: [
        Localized(
          es:
              'Entregué apps cross-platform con Flutter/Dart para clientes '
              'de e-commerce y retail.',
          en:
              'Delivered cross-platform apps with Flutter/Dart for '
              'e-commerce and retail clients.',
        ),
        Localized(
          es:
              'Integré módulos nativos en Android (Kotlin) e iOS (Swift) '
              'para pagos y cámara.',
          en:
              'Integrated native modules in Android (Kotlin) and iOS (Swift) '
              'for payments and camera.',
        ),
        Localized(
          es:
              'Automaticé la cobertura de pruebas unitarias y de widgets en '
              'pipelines CI/CD (GitLab CI).',
          en:
              'Automated unit and widget test coverage in CI/CD pipelines '
              '(GitLab CI).',
        ),
      ],
    ),
  ];

  static const List<EducationEntry> education = [
    EducationEntry(
      org: Localized.same('Universidad del Norte'),
      degree: Localized(
        es: 'Ingeniería Electrónica',
        en: 'Electronic Engineering',
      ),
      location: 'Barranquilla, Colombia',
      dates: '2016 – 2022',
      note: Localized(
        es:
            'Graduado con Honores — Pergamino al Mérito Científico '
            '(mejor proyecto de grado)',
        en:
            'Graduated with Honors — Scientific Merit Award '
            '(best undergraduate thesis)',
      ),
    ),
    EducationEntry(
      org: Localized(
        es: 'SENA (Servicio Nacional de Aprendizaje)',
        en: 'SENA (National Learning Service)',
      ),
      degree: Localized(
        es: 'Analista y Desarrollador de Sistemas de Información',
        en: 'Information Systems Analyst & Developer',
      ),
      location: 'Colombia',
      dates: '2020 – 2022',
    ),
  ];

  static const List<Project> projects = [
    Project(
      monogram: 'C',
      name: Localized.same('Creditop'),
      tagline: Localized(
        es: 'Hacia un mundo sin barreras financieras',
        en: 'Toward a world without financial barriers',
      ),
      description: Localized(
        es:
            'App construida desde cero hasta su lanzamiento público: '
            'Flutter, Clean Architecture, MVVM e integraciones nativas en '
            'Kotlin/Swift, con CI/CD y releases continuos en App Store y '
            'Google Play. La app es la puerta de entrada a la plataforma '
            'que conecta usuarios, comercios y entidades de crédito.',
        en:
            'App built from scratch to public launch: Flutter, Clean '
            'Architecture, MVVM and native Kotlin/Swift integrations, with '
            'CI/CD and continuous releases on the App Store and Google Play. '
            'The app is the front door to the platform connecting users, '
            'merchants, and lenders.',
      ),
      tech: [
        'Flutter',
        'Clean Architecture',
        'MVVM',
        'Kotlin · Swift',
        'CI/CD',
      ],
      links: [
        ProjectLink(
          label: Localized.same('App Store'),
          url: 'https://apps.apple.com/co/app/creditop/id6757621577',
          icon: Icons.apple,
        ),
        ProjectLink(
          label: Localized.same('Google Play'),
          url:
              'https://play.google.com/store/apps/details?id=com.creditop.creditopmobile',
          icon: Icons.play_arrow_rounded,
        ),
      ],
    ),
    Project(
      monogram: 'B',
      name: Localized.same('Mi Bancolombia'),
      tagline: Localized(
        es: 'Piloto de llaves Bre-B — con el equipo',
        en: 'Bre-B payment-keys pilot — with the team',
      ),
      description: Localized(
        es:
            'Con el equipo de Capgemini para Bancolombia, trabajé en el '
            'front móvil del piloto de llaves de pago Bre-B: la entrada de '
            'los clientes del banco al sistema de pagos inmediatos de '
            'Colombia.',
        en:
            'With the Capgemini team for Bancolombia, I worked on the '
            "mobile front end of the Bre-B payment-keys pilot: the bank's "
            "entry point to Colombia's instant-payments system.",
      ),
      tech: ['Flutter', 'Bre-B', 'Design system', 'Testing'],
      links: [
        ProjectLink(
          label: Localized.same('App Store'),
          url: 'https://apps.apple.com/us/app/mi-bancolombia/id6526460670',
          icon: Icons.apple,
        ),
        ProjectLink(
          label: Localized.same('Google Play'),
          url:
              'https://play.google.com/store/apps/details?id=co.com.bancolombia.personas.superapp&hl=es_CO',
          icon: Icons.play_arrow_rounded,
        ),
      ],
    ),
    Project(
      monogram: 'W',
      name: Localized.same('WhatsApp Plus MCP'),
      tagline: Localized(
        es: 'Herramientas para agentes de IA',
        en: 'Tools for AI agents',
      ),
      description: Localized(
        es:
            'Servidor MCP que permite a agentes como Claude operar WhatsApp. '
            'Partí de un proyecto open source con unas 12 herramientas y lo '
            'amplié a 67, con arquitectura modular, CI, pruebas y controles '
            'de seguridad.',
        en:
            'MCP server that lets agents such as Claude operate WhatsApp. I '
            'started from an open source project with about 12 tools and '
            'extended it to 67, with a modular architecture, CI, tests, and '
            'security controls.',
      ),
      tech: ['Go', 'Python', 'MCP', 'Claude Code', 'CI/CD'],
      links: [
        ProjectLink(
          label: Localized.same('GitHub'),
          url: 'https://github.com/pachperdev/whatsapp-plus-mcp',
          icon: Icons.code_rounded,
        ),
      ],
    ),
    Project(
      monogram: 'MP',
      isPortfolio: true,
      name: Localized(es: 'Este portafolio', en: 'This portfolio'),
      tagline: Localized(
        es: 'El portafolio ES el demo',
        en: 'The portfolio IS the demo',
      ),
      description: Localized(
        es:
            'Esta misma app: Flutter con Material 3, tema fintech oscuro y '
            'ES/EN en vivo. Un solo proyecto con dos superficies: el sitio '
            'web y esta app Flutter — la misma base de código compila a '
            'Android, iOS y web.',
        en:
            'This very app: Flutter with Material 3, a dark fintech theme '
            'and live ES/EN. One project with two surfaces: the website and '
            'this Flutter app — the same codebase compiles to Android, iOS '
            'and web.',
      ),
      tech: ['Flutter web', 'Material 3', 'ES · EN'],
      links: [
        ProjectLink(
          label: Localized(es: 'Ver el código', en: 'View the code'),
          url: 'https://github.com/pachperdev/portfolio',
          icon: Icons.code_rounded,
        ),
      ],
    ),
  ];

  static const List<StackMeter> meters = [
    StackMeter(
      label: 'Flutter · Dart',
      detail: Localized(es: 'Desde 2021 · 5+ años', en: 'Since 2021 · 5+ yrs'),
      fill: 1,
    ),
    StackMeter(
      label: 'Testing · CI/CD',
      detail: Localized(
        es: 'En cada proyecto desde 2021',
        en: 'In every project since 2021',
      ),
      fill: 0.9,
    ),
    StackMeter(
      label: 'Kotlin · Swift',
      detail: Localized(es: 'Integraciones nativas', en: 'Native integrations'),
      fill: 0.78,
    ),
    StackMeter(
      label: 'Fintech',
      detail: Localized(
        es: 'Bre-B y Creditop · desde 2024',
        en: 'Bre-B and Creditop · since 2024',
      ),
      fill: 0.6,
    ),
  ];

  static const List<SkillGroup> skillGroups = [
    SkillGroup(
      title: Localized(es: 'Lenguajes', en: 'Languages'),
      items: [
        Localized.same('Dart'),
        Localized.same('Kotlin'),
        Localized.same('Swift'),
        Localized.same('Go'),
        Localized.same('Python'),
        Localized.same('TypeScript'),
        Localized.same('JavaScript'),
        Localized.same('Java'),
        Localized.same('C/C++'),
      ],
    ),
    SkillGroup(
      title: Localized(es: 'Móvil', en: 'Mobile'),
      items: [
        Localized.same('Flutter'),
        Localized(es: 'Android nativo', en: 'Native Android'),
        Localized(es: 'iOS nativo', en: 'Native iOS'),
        Localized.same('Cross-platform'),
        Localized.same('Material Design'),
      ],
    ),
    SkillGroup(
      title: Localized(es: 'Arquitectura', en: 'Architecture'),
      items: [
        Localized.same('Clean Architecture'),
        Localized.same('MVVM'),
        Localized.same('SOLID'),
        Localized.same('BLoC'),
        Localized.same('Provider'),
        Localized.same('GetX'),
        Localized(es: 'APIs REST', en: 'REST APIs'),
      ],
    ),
    SkillGroup(
      title: Localized(es: 'Calidad y DevOps', en: 'Quality & DevOps'),
      items: [
        Localized(es: 'Testing unitario', en: 'Unit testing'),
        Localized(es: 'Testing de widgets', en: 'Widget testing'),
        Localized(es: 'Testing de performance', en: 'Performance testing'),
        Localized.same('CI/CD'),
        Localized.same('GitLab CI'),
        Localized.same('Azure DevOps'),
        Localized.same('Git'),
        Localized.same('Firebase'),
      ],
    ),
    SkillGroup(
      title: Localized(es: 'IA', en: 'AI'),
      items: [
        Localized.same('Claude Code'),
        Localized.same('Model Context Protocol (MCP)'),
        Localized(es: 'Orquestación de agentes', en: 'Agent orchestration'),
        Localized(
          es: 'Desarrollo asistido por IA',
          en: 'AI-assisted development',
        ),
        Localized(es: 'Ingeniería de prompts', en: 'Prompt engineering'),
        Localized(es: 'Integración de LLMs', en: 'LLM integration'),
      ],
    ),
    SkillGroup(
      title: Localized(es: 'Liderazgo y dominio', en: 'Leadership & domain'),
      items: [
        Localized(es: 'Liderazgo técnico', en: 'Technical leadership'),
        Localized(es: 'Gestión de producto', en: 'Product management'),
        Localized(es: 'Gestión de stakeholders', en: 'Stakeholder management'),
        Localized(es: 'Ágil/Scrum', en: 'Agile/Scrum'),
        Localized.same('Fintech'),
        Localized(es: 'Banca digital', en: 'Digital banking'),
        Localized(es: 'Sistemas de pago', en: 'Payment systems'),
      ],
    ),
  ];

  static const List<ContactKey> contactKeys = [
    ContactKey(
      icon: Icons.alternate_email_rounded,
      value: '@pachperdev',
      kind: Localized(
        es: 'LinkedIn · llave alfanumérica',
        en: 'LinkedIn · alphanumeric key',
      ),
      url: 'https://www.linkedin.com/in/pachperdev',
    ),
    ContactKey(
      icon: Icons.mail_rounded,
      value: 'pachperdev@gmail.com',
      kind: Localized(es: 'Correo · llave de email', en: 'Email · email key'),
      url: 'mailto:pachperdev@gmail.com',
    ),
    ContactKey(
      icon: Icons.code_rounded,
      value: 'github.com/pachperdev',
      kind: Localized(es: 'GitHub · llave de código', en: 'GitHub · code key'),
      url: 'https://github.com/pachperdev',
    ),
  ];
}
