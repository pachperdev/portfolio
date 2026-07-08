import 'app_language.dart';

/// UI chrome strings, one const instance per supported language.
class AppStrings {
  const AppStrings({
    required this.tabHome,
    required this.tabExperience,
    required this.tabProjects,
    required this.tabSkills,
    required this.tabKeys,
    required this.homeEyebrow,
    required this.quickActionsTitle,
    required this.activityTitle,
    required this.builtWith,
    required this.experienceEyebrow,
    required this.experienceTitle,
    required this.highlightsLabel,
    required this.educationTitle,
    required this.projectsEyebrow,
    required this.projectsTitle,
    required this.skillsEyebrow,
    required this.skillsTitle,
    required this.coreStackTitle,
    required this.keysEyebrow,
    required this.keysTitle,
    required this.keysIntroTitle,
    required this.keysIntroBody,
    required this.keysHint,
    required this.keyCopied,
    required this.copyTooltip,
    required this.linkError,
    required this.brebFootnote,
  });

  final String tabHome;
  final String tabExperience;
  final String tabProjects;
  final String tabSkills;
  final String tabKeys;
  final String homeEyebrow;
  final String quickActionsTitle;
  final String activityTitle;
  final String builtWith;
  final String experienceEyebrow;
  final String experienceTitle;
  final String highlightsLabel;
  final String educationTitle;
  final String projectsEyebrow;
  final String projectsTitle;
  final String skillsEyebrow;
  final String skillsTitle;
  final String coreStackTitle;
  final String keysEyebrow;
  final String keysTitle;
  final String keysIntroTitle;
  final String keysIntroBody;
  final String keysHint;
  final String keyCopied;
  final String copyTooltip;
  final String linkError;
  final String brebFootnote;

  static const AppStrings es = AppStrings(
    tabHome: 'Inicio',
    tabExperience: 'Trayectoria',
    tabProjects: 'Proyectos',
    tabSkills: 'Skills',
    tabKeys: 'Llaves',
    homeEyebrow: 'Portafolio',
    quickActionsTitle: 'Acciones rápidas',
    activityTitle: 'Actividad reciente',
    builtWith: 'Hecha con Flutter · Material 3',
    experienceEyebrow: 'Línea de tiempo',
    experienceTitle: 'Trayectoria',
    highlightsLabel: 'Logros',
    educationTitle: 'Educación',
    projectsEyebrow: 'En producción',
    projectsTitle: 'Proyectos',
    skillsEyebrow: 'Stack y herramientas',
    skillsTitle: 'Skills',
    coreStackTitle: 'Stack principal',
    keysEyebrow: 'Contacto',
    keysTitle: 'Llaves',
    keysIntroTitle: 'Una llave te conecta',
    keysIntroBody:
        'En Bre-B, una llave te conecta con una cuenta. '
        'Aquí, una llave te conecta con Mauricio.',
    keysHint: 'Toca una llave para conectar',
    keyCopied: 'Llave copiada',
    copyTooltip: 'Copiar',
    linkError: 'No se pudo abrir el enlace',
    brebFootnote:
        'Homenaje a las llaves de Bre-B, el sistema de pagos '
        'inmediatos de Colombia.',
  );

  static const AppStrings en = AppStrings(
    tabHome: 'Home',
    tabExperience: 'Experience',
    tabProjects: 'Projects',
    tabSkills: 'Skills',
    tabKeys: 'Keys',
    homeEyebrow: 'Portfolio',
    quickActionsTitle: 'Quick actions',
    activityTitle: 'Recent activity',
    builtWith: 'Built with Flutter · Material 3',
    experienceEyebrow: 'Timeline',
    experienceTitle: 'Experience',
    highlightsLabel: 'Highlights',
    educationTitle: 'Education',
    projectsEyebrow: 'In production',
    projectsTitle: 'Projects',
    skillsEyebrow: 'Stack & tools',
    skillsTitle: 'Skills',
    coreStackTitle: 'Core stack',
    keysEyebrow: 'Contact',
    keysTitle: 'Keys',
    keysIntroTitle: 'A key connects you',
    keysIntroBody:
        'In Bre-B, a key connects you to an account. '
        'Here, a key connects you to Mauricio.',
    keysHint: 'Tap a key to connect',
    keyCopied: 'Key copied',
    copyTooltip: 'Copy',
    linkError: 'Could not open the link',
    brebFootnote: "A homage to Bre-B keys, Colombia's instant-payments system.",
  );

  /// Returns the string table for [language].
  static AppStrings of(AppLanguage language) =>
      language == AppLanguage.es ? es : en;
}
