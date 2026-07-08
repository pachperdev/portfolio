/// Supported in-app languages. Spanish is the default.
enum AppLanguage { es, en }

/// A bilingual string resolved against the active [AppLanguage].
class Localized {
  const Localized({required this.es, required this.en});

  /// Convenience constructor for values identical in both languages.
  const Localized.same(String value) : es = value, en = value;

  final String es;
  final String en;

  /// Returns the variant for [language].
  String of(AppLanguage language) => language == AppLanguage.es ? es : en;
}
