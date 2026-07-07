import 'package:flutter/widgets.dart';

import 'l10n/app_language.dart';
import 'l10n/app_strings.dart';

/// Exposes the active language (and its strings) to the whole tree.
class AppScope extends InheritedWidget {
  const AppScope({
    super.key,
    required this.language,
    required this.onLanguageChanged,
    required super.child,
  });

  final AppLanguage language;
  final ValueChanged<AppLanguage> onLanguageChanged;

  AppStrings get strings => AppStrings.of(language);

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope not found in the widget tree.');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) => language != oldWidget.language;
}
