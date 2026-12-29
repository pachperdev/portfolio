/**
 * Bilingual content model for the portfolio site.
 * Source of truth: the approved CV DATA dict + approved LinkedIn narrative.
 * Content rules: Bre-B/Bancolombia is always framed as team work, no Creditop
 * business metrics, no availability messaging, no phone number.
 */

export type Locale = 'es' | 'en';

export interface ExperienceEntry {
  org: string;
  role: string;
  location: string;
  dates: string;
  bullets: string[];
}

export interface ProjectLink {
  label: string;
  href: string;
}

export interface Project {
  name: string;
  tagline: string;
  description: string;
  tags: string[];
  links: ProjectLink[];
}

export interface SkillGroup {
  label: string;
  items: string[];
}

export interface StoryBeat {
  eyebrow: string;
  title: string;
  body: string;
}

export interface ContactKey {
  label: string;
  value: string;
  href: string;
}

export interface LocaleContent {
  meta: {
    title: string;
    description: string;
    ogLocale: string;
  };
  nav: {
    story: string;
    experience: string;
    projects: string;
    skills: string;
    aiFirst: string;
    contact: string;
    themeToggle: string;
    langToggle: string;
    langToggleAria: string;
    skipToContent: string;
  };
  hero: {
    eyebrow: string;
    headline: string;
    sub: string;
    ctaApp: string;
    ctaCv: string;
    cvHref: string;
    cvAria: string;
    phoneCaption: string;
    appFullLabel: string;
  };
  phone: {
    posterRole: string;
    posterHint: string;
    runButton: string;
    loading: string;
    starting: string;
    notification: string;
    iframeTitle: string;
    posterActions: string[];
    posterFeedTitle: string;
    posterFeed: { title: string; detail: string }[];
  };
  story: {
    eyebrow: string;
    title: string;
    beats: StoryBeat[];
  };
  experience: {
    eyebrow: string;
    title: string;
    entries: ExperienceEntry[];
  };
  projects: {
    eyebrow: string;
    title: string;
    items: Project[];
  };
  skills: {
    eyebrow: string;
    title: string;
    groups: SkillGroup[];
  };
  aiFirst: {
    eyebrow: string;
    title: string;
    manifesto: string;
    principles: { title: string; body: string }[];
  };
  contact: {
    eyebrow: string;
    title: string;
    lede: string;
    keys: ContactKey[];
    cvLabel: string;
    cvEs: string;
    cvEn: string;
  };
  footer: {
    tagline: string;
    builtWith: string;
    sourceLabel: string;
    appLabel: string;
  };
}

export const SITE = {
  name: 'Mauricio Andrés Pacheco Pérez',
  shortName: 'Mauricio Pacheco',
  monogram: 'MP',
  email: 'pachperdev@gmail.com',
  linkedin: 'https://www.linkedin.com/in/pachperdev',
  github: 'https://github.com/pachperdev',
  repo: 'https://github.com/pachperdev/portfolio',
  mcpRepo: 'https://github.com/pachperdev/whatsapp-plus-mcp',
  location: 'Cali, Colombia',
  jobTitle: 'Mobile Tech Lead',
} as const;

export const STORE_LINKS = {
  creditopAppStore: 'https://apps.apple.com/co/app/creditop/id6757621577',
  creditopPlay:
    'https://play.google.com/store/apps/details?id=com.creditop.creditopmobile',
  bancolombiaAppStore:
    'https://apps.apple.com/us/app/mi-bancolombia/id6526460670',
  bancolombiaPlay:
    'https://play.google.com/store/apps/details?id=co.com.bancolombia.personas.superapp&hl=es_CO',
} as const;

export const profile: Record<Locale, LocaleContent> = {
  es: {
    meta: {
      title: 'Mauricio Pacheco — Mobile Tech Lead · Flutter, Kotlin, Swift',
      description:
        'Mobile Tech Lead en fintech y banca digital. Parte del equipo de las llaves Bre-B en la app de Bancolombia y constructor de la app de Creditop desde cero. Flutter, Kotlin, Swift, AI-First.',
      ogLocale: 'es_CO',
    },
    nav: {
      story: 'Historia',
      experience: 'Experiencia',
      projects: 'Proyectos',
      skills: 'Skills',
      aiFirst: 'AI-First',
      contact: 'Contacto',
      themeToggle: 'Cambiar tema',
      langToggle: 'EN',
      langToggleAria: 'Read this site in English',
      skipToContent: 'Saltar al contenido',
    },
    hero: {
      eyebrow: 'Mobile Tech Lead · Fintech',
      headline: 'Construyo las apps financieras que usan millones de colombianos.',
      sub: 'Soy Mauricio Pacheco. Fui parte del equipo que llevó las llaves Bre-B a millones de clientes de Bancolombia. Después construí la app de Creditop de cero a producción, como único responsable de mobile: la plataforma que conecta usuarios, comercios y entidades de crédito. Flutter · Kotlin · Swift, con una forma de trabajar AI-First.',
      ctaApp: 'Probar la app',
      ctaCv: 'Descargar CV',
      cvHref: '/cv/CV-Mauricio-Pacheco-ES.pdf',
      cvAria: 'Descargar CV en PDF (español)',
      phoneCaption:
        'Mi portafolio también es una app Flutter real: la misma base de código compila a Android, iOS y web.',
      appFullLabel: 'Abrir a pantalla completa ↗',
    },
    phone: {
      posterRole: 'Mobile Tech Lead',
      posterHint: 'Vista previa · la app real corre aquí mismo',
      runButton: 'Probar la app real',
      loading: 'Cargando la app Flutter…',
      starting: 'Iniciando la app…',
      notification: 'Portafolio · Toca para probar la app',
      iframeTitle: 'App Flutter del portafolio',
      posterActions: ['Experiencia', 'Proyectos', 'Skills', 'Contacto'],
      posterFeedTitle: 'Actividad reciente',
      posterFeed: [
        { title: 'App de Creditop publicada', detail: 'App Store · Google Play' },
        { title: 'Llaves Bre-B en Mi Bancolombia', detail: 'Trabajo en equipo · Capgemini' },
        { title: 'Flujo de trabajo AI-First', detail: 'La IA ejecuta, el criterio lo pongo yo' },
      ],
    },
    story: {
      eyebrow: 'La historia',
      title: 'Tres capítulos, una misma obsesión: software financiero que no se puede caer.',
      beats: [
        {
          eyebrow: '01 · Bancolombia · Bre-B',
          title: 'El equipo que conectó a un banco con los pagos inmediatos',
          body: 'En Capgemini fui parte del equipo que desarrolló el front móvil del piloto de llaves de pago de Mi Bancolombia: la puerta de entrada de los clientes del banco a Bre-B, el sistema de pagos inmediatos del Banco de la República. Colaboré en la integración de APIs, los widgets sobre el design system corporativo y la arquitectura de flujos transaccionales críticos — la clase de software donde la estabilidad no es negociable.',
        },
        {
          eyebrow: '02 · Creditop',
          title: 'De cero a producción, con toda la app a mi cargo',
          body: 'En Creditop fui el único responsable de mobile y llevé la app de cero a producción pública: arquitectura (Flutter, Clean Architecture), integraciones nativas, CI/CD y decisiones de producto. Creditop conecta usuarios, comercios y entidades de crédito en una sola plataforma, y la app móvil es la puerta de entrada.',
        },
        {
          eyebrow: '03 · AI-First',
          title: 'Dirijo la IA, no la sigo',
          body: 'Trabajo AI-First: uso la inteligencia artificial como multiplicador para entregar más rápido y con más calidad. Pero el criterio técnico y las decisiones de arquitectura las lidero yo. También construyo herramientas para agentes: WhatsApp Plus MCP es un servidor MCP que amplié de unas 12 a 67 herramientas.',
        },
      ],
    },
    experience: {
      eyebrow: 'Experiencia',
      title: 'Trayectoria profesional',
      entries: [
        {
          org: 'Creditop',
          role: 'Mobile Tech Lead',
          location: 'Bogotá, Colombia (Remoto)',
          dates: 'Oct 2025 – Dic 2026',
          bullets: [
            'Construí la app de Creditop desde cero hasta su lanzamiento, definiendo la arquitectura (Flutter, Clean Architecture, MVVM) e integraciones nativas en Kotlin/Swift.',
            'Establecí pipelines de CI/CD con pruebas unitarias y de widgets, habilitando releases continuos en App Store y Google Play.',
            'Lideré un flujo de trabajo AI-First, usando desarrollo asistido por IA para acelerar la entrega manteniendo el criterio técnico y las decisiones de arquitectura.',
            'Dirigí decisiones de producto, diseño y stakeholders (clientes y proveedores), priorizando el roadmap con métricas.',
            'Entregué una app estable desde el día 1, sin caídas en las primeras horas de tráfico real.',
          ],
        },
        {
          org: 'Capgemini',
          role: 'Desarrollador Móvil Flutter Senior',
          location: 'Medellín, Colombia (Remoto)',
          dates: 'Jun 2024 – Oct 2025',
          bullets: [
            'Colaboré con el equipo que desarrolló el front móvil del piloto de llaves de pago de Bancolombia (Bre-B), la entrada de los clientes del banco al sistema de pagos inmediatos del Banco de la República.',
            'Integré APIs síncronas y asíncronas para transacciones seguras en flujos críticos de alta disponibilidad.',
            'Apliqué Clean Architecture y patrones reactivos en módulos de pagos.',
            'Construí widgets Flutter reutilizables sobre el design system corporativo y escribí pruebas unitarias, de widgets y de rendimiento en CI/CD (GitLab CI, Azure DevOps).',
          ],
        },
        {
          org: 'Bop Solutions LLC',
          role: 'Desarrollador Flutter',
          location: 'Miami, FL, EE. UU. (Remoto)',
          dates: 'Abr 2023 – Jun 2024',
          bullets: [
            'Desarrollé apps móviles y web con Flutter para clientes de salud digital en EE. UU. y Colombia (Tutti Saúde, Videoconsulta Compensar).',
            'Integré múltiples APIs de backend (autenticación, registro de usuarios) y soporte multi-idioma, mejorando la eficiencia de carga de datos.',
            'Implementé un sistema de notificaciones push junto al equipo de backend, mejorando la retención de usuarios.',
            'Publiqué y mantuve las apps en App Store y Google Play.',
          ],
        },
        {
          org: 'Globant',
          role: 'Desarrollador Móvil Flutter',
          location: 'Colombia (Remoto)',
          dates: 'Feb 2022 – Ago 2022',
          bullets: [
            'Escribí pruebas unitarias, de widgets y funcionales para asegurar la calidad y estabilidad de una app Flutter en producción.',
            'Entregué nuevas características visuales y mejoras de UX; gestioné el estado con BLoC y Provider.',
            'Colaboré mediante pull requests y code reviews con los equipos de desarrollo y soporte.',
          ],
        },
        {
          org: 'Freelance',
          role: 'Desarrollador Móvil Flutter',
          location: 'Colombia (Remoto)',
          dates: 'Feb 2021 – Nov 2021',
          bullets: [
            'Entregué apps cross-platform con Flutter/Dart para clientes de e-commerce y retail.',
            'Integré módulos nativos en Android (Kotlin) e iOS (Swift) para pagos y cámara.',
            'Automaticé la cobertura de pruebas unitarias y de widgets en pipelines CI/CD (GitLab CI).',
          ],
        },
      ],
    },
    projects: {
      eyebrow: 'Proyectos',
      title: 'Software en producción',
      items: [
        {
          name: 'Creditop',
          tagline: 'App de crédito construida desde cero',
          description:
            'Construida desde el primer commit hasta las tiendas: arquitectura (Flutter, Clean Architecture), integraciones nativas en Kotlin/Swift, CI/CD y lanzamiento. La app es la puerta de entrada a la plataforma que conecta usuarios, comercios y entidades de crédito.',
          tags: ['Flutter', 'Clean Architecture', 'Kotlin', 'Swift', 'CI/CD'],
          links: [
            { label: 'App Store', href: STORE_LINKS.creditopAppStore },
            { label: 'Google Play', href: STORE_LINKS.creditopPlay },
          ],
        },
        {
          name: 'Mi Bancolombia · Llaves Bre-B',
          tagline: 'Trabajo en equipo a escala de banco',
          description:
            'Como parte del equipo de Capgemini, colaboré en el front móvil del piloto de llaves de pago: el módulo con el que los clientes de Bancolombia entraron a Bre-B, el sistema de pagos inmediatos de Colombia.',
          tags: ['Flutter', 'Design System', 'Pagos', 'Alta disponibilidad'],
          links: [
            { label: 'App Store', href: STORE_LINKS.bancolombiaAppStore },
            { label: 'Google Play', href: STORE_LINKS.bancolombiaPlay },
          ],
        },
        {
          name: 'WhatsApp Plus MCP',
          tagline: 'Herramientas para agentes de IA',
          description:
            'Servidor MCP que permite a agentes como Claude operar WhatsApp. Partí de un proyecto open source con unas 12 herramientas y lo amplié a 67, con arquitectura modular, CI, pruebas y controles de seguridad.',
          tags: ['Go', 'Python', 'MCP', 'Claude Code', 'CI/CD'],
          links: [{ label: 'GitHub', href: SITE.mcpRepo }],
        },
        {
          name: 'Este portafolio',
          tagline: 'El portafolio ES el demo',
          description:
            'Un solo proyecto con dos superficies: este sitio y una app Flutter real — la misma que corre embebida en el teléfono y compila a Android/iOS. Rápido para el clic de 30 segundos de un reclutador, interactivo para quien quiere ver más.',
          tags: ['Astro', 'Flutter Web', 'TypeScript', 'Vanilla JS'],
          links: [
            { label: 'Ver el código', href: SITE.repo },
            { label: 'Abrir la app completa', href: '/app/' },
          ],
        },
      ],
    },
    skills: {
      eyebrow: 'Skills',
      title: 'Habilidades técnicas',
      groups: [
        {
          label: 'Lenguajes',
          items: ['Dart', 'Kotlin', 'Swift', 'Go', 'Python', 'TypeScript', 'JavaScript', 'Java', 'C/C++'],
        },
        {
          label: 'Móvil',
          items: [
            'Flutter',
            'Android nativo',
            'iOS nativo',
            'Cross-platform',
            'Material Design',
          ],
        },
        {
          label: 'Arquitectura',
          items: [
            'Clean Architecture',
            'MVVM',
            'SOLID',
            'BLoC',
            'Provider',
            'GetX',
            'APIs REST',
          ],
        },
        {
          label: 'Calidad y DevOps',
          items: [
            'Testing unitario/widgets/performance',
            'CI/CD',
            'GitLab CI',
            'Azure DevOps',
            'Git',
            'Firebase',
          ],
        },
        {
          label: 'IA',
          items: [
            'Claude Code',
            'Model Context Protocol (MCP)',
            'Orquestación de agentes',
            'Desarrollo asistido por IA',
            'Ingeniería de prompts',
            'Integración de LLMs',
          ],
        },
        {
          label: 'Liderazgo y dominio',
          items: [
            'Liderazgo técnico',
            'Gestión de producto',
            'Gestión de stakeholders',
            'Ágil/Scrum',
            'Fintech',
            'Banca digital',
            'Sistemas de pago',
          ],
        },
      ],
    },
    aiFirst: {
      eyebrow: 'AI-First',
      title: 'La IA multiplica. El criterio dirige.',
      manifesto:
        'Trabajo AI-First: uso la inteligencia artificial como multiplicador para entregar más rápido y con más calidad, pero el criterio técnico y las decisiones de arquitectura las lidero yo. Dirijo la IA, no la sigo.',
      principles: [
        {
          title: 'La IA ejecuta, el humano lidera',
          body: 'El desarrollo asistido por IA acelera la entrega, pero cada decisión de arquitectura, cada trade-off y cada revisión pasan por criterio de ingeniería senior.',
        },
        {
          title: 'Velocidad sin sacrificar calidad',
          body: 'Pipelines de CI/CD, pruebas unitarias y de widgets, y revisiones rigurosas: la IA no es un atajo para saltarse la disciplina, es una palanca para aplicarla más rápido.',
        },
        {
          title: 'Fundamentos primero',
          body: 'Clean Architecture, patrones de diseño y dominio del stack nativo. La IA amplifica lo que ya sabes; no reemplaza entender lo que estás construyendo.',
        },
      ],
    },
    contact: {
      eyebrow: 'Contacto',
      title: 'Una llave te conecta conmigo',
      lede: 'En Bre-B, una llave te conecta con una cuenta. Aquí, una llave te conecta conmigo. Me interesa conversar sobre producto financiero móvil, arquitectura y equipos de alto rendimiento.',
      keys: [
        {
          label: 'Email',
          value: SITE.email,
          href: `mailto:${SITE.email}`,
        },
        {
          label: 'LinkedIn',
          value: 'linkedin.com/in/pachperdev',
          href: SITE.linkedin,
        },
        {
          label: 'GitHub',
          value: 'github.com/pachperdev',
          href: SITE.github,
        },
      ],
      cvLabel: 'Descargar CV',
      cvEs: 'Español',
      cvEn: 'English',
    },
    footer: {
      tagline: 'Mobile Tech Lead · Flutter · Kotlin · Swift · Cali, Colombia',
      builtWith: 'Hecho con Astro + Flutter. El portafolio es el demo.',
      sourceLabel: 'Código fuente',
      appLabel: 'App',
    },
  },
  en: {
    meta: {
      title: 'Mauricio Pacheco — Mobile Tech Lead · Flutter, Kotlin, Swift',
      description:
        'Mobile Tech Lead in fintech and digital banking. Part of the team behind the Bre-B payment keys in the Bancolombia app, and builder of the Creditop app from scratch. Flutter, Kotlin, Swift, AI-First.',
      ogLocale: 'en_US',
    },
    nav: {
      story: 'Story',
      experience: 'Experience',
      projects: 'Projects',
      skills: 'Skills',
      aiFirst: 'AI-First',
      contact: 'Contact',
      themeToggle: 'Toggle theme',
      langToggle: 'ES',
      langToggleAria: 'Leer este sitio en español',
      skipToContent: 'Skip to content',
    },
    hero: {
      eyebrow: 'Mobile Tech Lead · Fintech',
      headline: 'I build the financial apps millions of Colombians use.',
      sub: "I'm Mauricio Pacheco. I was part of the team that brought Bre-B payment keys to millions of Bancolombia customers. Then I took the Creditop app from zero to production as the sole mobile engineer: the platform connecting users, merchants, and lenders. Flutter · Kotlin · Swift, with an AI-First way of working.",
      ctaApp: 'Try the app',
      ctaCv: 'Download CV',
      cvHref: '/cv/CV-Mauricio-Pacheco-EN.pdf',
      cvAria: 'Download CV as PDF (English)',
      phoneCaption:
        'My portfolio is also a real Flutter app: the same codebase compiles to Android, iOS, and web.',
      appFullLabel: 'Open full screen ↗',
    },
    phone: {
      posterRole: 'Mobile Tech Lead',
      posterHint: 'Preview · the real app runs right here',
      runButton: 'Run the real app',
      loading: 'Loading the Flutter app…',
      starting: 'Starting the app…',
      notification: 'Portfolio · Tap to try the app',
      iframeTitle: 'Portfolio Flutter app',
      posterActions: ['Experience', 'Projects', 'Skills', 'Contact'],
      posterFeedTitle: 'Recent activity',
      posterFeed: [
        { title: 'Creditop app shipped', detail: 'App Store · Google Play' },
        { title: 'Bre-B keys in Mi Bancolombia', detail: 'Team effort · Capgemini' },
        { title: 'AI-First workflow', detail: 'AI executes, I own the judgment' },
      ],
    },
    story: {
      eyebrow: 'The story',
      title: "Three chapters, one obsession: financial software that can't go down.",
      beats: [
        {
          eyebrow: '01 · Bancolombia · Bre-B',
          title: 'The team that connected a bank to instant payments',
          body: "At Capgemini I was part of the team that developed the mobile front end of Mi Bancolombia's payment-keys pilot: the gateway that took the bank's clients into Bre-B, Colombia's Central Bank instant-payments system. I collaborated on API integration, widgets built on the corporate design system, and the architecture of critical transactional flows — the kind of software where stability is non-negotiable.",
        },
        {
          eyebrow: '02 · Creditop',
          title: 'From zero to production, owning the whole app',
          body: 'At Creditop I was the sole mobile engineer and took the app from zero to public production: architecture (Flutter, Clean Architecture), native integrations, CI/CD, and product decisions. Creditop connects users, merchants, and lenders on a single platform, and the mobile app is the front door.',
        },
        {
          eyebrow: '03 · AI-First',
          title: "I direct AI — I don't follow it",
          body: 'I work AI-First: I use artificial intelligence as a multiplier to ship faster and with higher quality. But I lead the technical judgment and the architecture decisions. I also build tools for agents: WhatsApp Plus MCP is an MCP server I extended from about 12 to 67 tools.',
        },
      ],
    },
    experience: {
      eyebrow: 'Experience',
      title: 'Professional experience',
      entries: [
        {
          org: 'Creditop',
          role: 'Mobile Tech Lead',
          location: 'Bogotá, Colombia (Remote)',
          dates: 'Oct 2025 – Dec 2026',
          bullets: [
            'Built the Creditop mobile app from scratch to public launch, defining the architecture (Flutter, Clean Architecture, MVVM) and native integrations in Kotlin/Swift.',
            'Established CI/CD pipelines with unit and widget testing, enabling continuous releases on the App Store and Google Play.',
            'Led an AI-First workflow, leveraging AI-assisted development to accelerate delivery while owning technical judgment and architecture decisions.',
            'Drove product, design, and stakeholder decisions across clients and vendors, prioritizing the roadmap with metrics.',
            'Delivered an app stable from day one, with zero downtime during the first hours of real traffic.',
          ],
        },
        {
          org: 'Capgemini',
          role: 'Senior Mobile Flutter Developer',
          location: 'Medellín, Colombia (Remote)',
          dates: 'Jun 2024 – Oct 2025',
          bullets: [
            "Worked with the team that developed the mobile front end of Bancolombia's payment-keys pilot (Bre-B), the bank's entry point to Colombia's Central Bank instant-payments system.",
            'Integrated synchronous and asynchronous APIs for secure transactions across high-availability critical flows.',
            'Applied Clean Architecture and reactive patterns in payment modules.',
            'Built reusable Flutter widgets on the corporate design system and wrote unit, widget, and performance tests running in CI/CD (GitLab CI, Azure DevOps).',
          ],
        },
        {
          org: 'Bop Solutions LLC',
          role: 'Flutter Developer',
          location: 'Miami, FL, USA (Remote)',
          dates: 'Apr 2023 – Jun 2024',
          bullets: [
            'Developed mobile and web apps with Flutter for digital-health clients in the U.S. and Colombia (Tutti Saúde, Videoconsulta Compensar).',
            'Integrated multiple backend APIs (authentication, user registration) and multi-language support, improving data-load efficiency.',
            'Implemented a push-notification system with the backend team, improving user retention.',
            'Published and maintained apps on the App Store and Google Play.',
          ],
        },
        {
          org: 'Globant',
          role: 'Mobile Flutter Developer',
          location: 'Colombia (Remote)',
          dates: 'Feb 2022 – Aug 2022',
          bullets: [
            'Wrote unit, widget, and functional tests to ensure the quality and stability of a production Flutter app.',
            'Delivered new visual features and UX improvements; managed state with BLoC and Provider.',
            'Collaborated through pull requests and code reviews across development and support teams.',
          ],
        },
        {
          org: 'Freelance',
          role: 'Mobile Flutter Developer',
          location: 'Colombia (Remote)',
          dates: 'Feb 2021 – Nov 2021',
          bullets: [
            'Delivered cross-platform apps with Flutter/Dart for e-commerce and retail clients.',
            'Integrated native modules in Android (Kotlin) and iOS (Swift) for payments and camera.',
            'Automated unit and widget test coverage in CI/CD pipelines (GitLab CI).',
          ],
        },
      ],
    },
    projects: {
      eyebrow: 'Projects',
      title: 'Software in production',
      items: [
        {
          name: 'Creditop',
          tagline: 'A credit app built from scratch',
          description:
            "Built from the first commit all the way to the stores: architecture (Flutter, Clean Architecture), native integrations in Kotlin/Swift, CI/CD, and launch. The app is the front door to the platform connecting users, merchants, and lenders.",
          tags: ['Flutter', 'Clean Architecture', 'Kotlin', 'Swift', 'CI/CD'],
          links: [
            { label: 'App Store', href: STORE_LINKS.creditopAppStore },
            { label: 'Google Play', href: STORE_LINKS.creditopPlay },
          ],
        },
        {
          name: 'Mi Bancolombia · Bre-B keys',
          tagline: 'Teamwork at bank scale',
          description:
            "As part of the Capgemini team, I collaborated on the mobile front end of the payment-keys pilot: the module that took Bancolombia's clients into Bre-B, Colombia's instant-payments system.",
          tags: ['Flutter', 'Design System', 'Payments', 'High availability'],
          links: [
            { label: 'App Store', href: STORE_LINKS.bancolombiaAppStore },
            { label: 'Google Play', href: STORE_LINKS.bancolombiaPlay },
          ],
        },
        {
          name: 'WhatsApp Plus MCP',
          tagline: 'Tools for AI agents',
          description:
            'MCP server that lets agents such as Claude operate WhatsApp. I started from an open source project with about 12 tools and extended it to 67, with a modular architecture, CI, tests, and security controls.',
          tags: ['Go', 'Python', 'MCP', 'Claude Code', 'CI/CD'],
          links: [{ label: 'GitHub', href: SITE.mcpRepo }],
        },
        {
          name: 'This portfolio',
          tagline: 'The portfolio IS the demo',
          description:
            'One project, two surfaces: this site and a real Flutter app — the same one that runs embedded in the phone and compiles to Android/iOS. Fast for the 30-second recruiter click, interactive for anyone who wants more.',
          tags: ['Astro', 'Flutter Web', 'TypeScript', 'Vanilla JS'],
          links: [
            { label: 'View the code', href: SITE.repo },
            { label: 'Open the full app', href: '/app/' },
          ],
        },
      ],
    },
    skills: {
      eyebrow: 'Skills',
      title: 'Technical skills',
      groups: [
        {
          label: 'Languages',
          items: ['Dart', 'Kotlin', 'Swift', 'Go', 'Python', 'TypeScript', 'JavaScript', 'Java', 'C/C++'],
        },
        {
          label: 'Mobile',
          items: [
            'Flutter',
            'Native Android',
            'Native iOS',
            'Cross-platform',
            'Material Design',
          ],
        },
        {
          label: 'Architecture',
          items: [
            'Clean Architecture',
            'MVVM',
            'SOLID',
            'BLoC',
            'Provider',
            'GetX',
            'REST APIs',
          ],
        },
        {
          label: 'Quality & DevOps',
          items: [
            'Unit/Widget/Performance testing',
            'CI/CD',
            'GitLab CI',
            'Azure DevOps',
            'Git',
            'Firebase',
          ],
        },
        {
          label: 'AI',
          items: [
            'Claude Code',
            'Model Context Protocol (MCP)',
            'Agent orchestration',
            'AI-assisted development',
            'Prompt engineering',
            'LLM integration',
          ],
        },
        {
          label: 'Leadership & Domain',
          items: [
            'Technical leadership',
            'Product management',
            'Stakeholder management',
            'Agile/Scrum',
            'Fintech',
            'Digital banking',
            'Payment systems',
          ],
        },
      ],
    },
    aiFirst: {
      eyebrow: 'AI-First',
      title: 'AI multiplies. Judgment leads.',
      manifesto:
        "I work AI-First: I use artificial intelligence as a multiplier to ship faster and with higher quality, but I lead the technical judgment and the architecture decisions. I direct AI — I don't follow it.",
      principles: [
        {
          title: 'AI executes, the human leads',
          body: 'AI-assisted development accelerates delivery, but every architecture decision, every trade-off, and every review goes through senior engineering judgment.',
        },
        {
          title: 'Speed without sacrificing quality',
          body: "CI/CD pipelines, unit and widget tests, and rigorous reviews: AI isn't a shortcut around discipline — it's a lever to apply it faster.",
        },
        {
          title: 'Fundamentals first',
          body: "Clean Architecture, design patterns, and command of the native stack. AI amplifies what you already know; it doesn't replace understanding what you're building.",
        },
      ],
    },
    contact: {
      eyebrow: 'Contact',
      title: 'One key connects you with me',
      lede: "In Bre-B, a key connects you to an account. Here, a key connects you to me. I'm always up for a conversation about mobile financial products, architecture, and high-performing teams.",
      keys: [
        {
          label: 'Email',
          value: SITE.email,
          href: `mailto:${SITE.email}`,
        },
        {
          label: 'LinkedIn',
          value: 'linkedin.com/in/pachperdev',
          href: SITE.linkedin,
        },
        {
          label: 'GitHub',
          value: 'github.com/pachperdev',
          href: SITE.github,
        },
      ],
      cvLabel: 'CV as PDF',
      cvEs: 'Español',
      cvEn: 'English',
    },
    footer: {
      tagline: 'Mobile Tech Lead · Flutter · Kotlin · Swift · Cali, Colombia',
      builtWith: 'Built with Astro + Flutter. The portfolio is the demo.',
      sourceLabel: 'Source code',
      appLabel: 'App',
    },
  },
};
