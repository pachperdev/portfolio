import 'package:flutter/widgets.dart';

import 'app_language.dart';
import 'app_strings.dart';

/// Exposes the active [AppLanguage] (and its [AppStrings]) to the whole tree.
///
/// Widgets read it with `AppScope.of(context)`; changing the language rebuilds
/// only the dependents thanks to [updateShouldNotify].
class AppScope extends InheritedWidget {
  const AppScope({
    super.key,
    required this.language,
    required this.onLanguageChanged,
    this.embedded = false,
    required super.child,
  });

  /// The language currently rendered across the app.
  final AppLanguage language;

  /// Callback invoked by the language toggle to switch languages.
  final ValueChanged<AppLanguage> onLanguageChanged;

  /// True when the app runs inside the marketing site's phone frame
  /// (loaded as `/app/index.html?embed=1`).
  final bool embedded;

  /// UI chrome strings for the active [language].
  AppStrings get strings => AppStrings.of(language);

  /// Looks up the nearest [AppScope]. Asserts if none is found.
  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope not found in the widget tree.');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) =>
      language != oldWidget.language || embedded != oldWidget.embedded;
}
