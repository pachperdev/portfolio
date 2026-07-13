import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import 'core/i18n/app_language.dart';
import 'core/i18n/app_scope.dart';
import 'core/theme/app_theme.dart';
import 'features/home/home_shell.dart';

/// Minimum top inset applied when the app runs inside the marketing site's CSS
/// phone frame: the frame's notch pill overlays the top of the iframe, so the
/// content must start below it. The browser reports zero padding inside the
/// iframe, hence this explicit value.
const double _embedTopInset = 44;

/// The marketing site loads the embedded app as `/app/index.html?embed=1`.
bool _detectEmbedded() => kIsWeb && Uri.base.queryParameters['embed'] == '1';

/// Root widget of the portfolio app.
///
/// State management is deliberately limited to Flutter's built-in primitives.
/// A [StatefulWidget] owns the single piece of shared state — the active
/// [AppLanguage] — and publishes it down the tree through the [AppScope]
/// [InheritedWidget], which drives scoped rebuilds on change. For an app of
/// this size (five static screens and one language toggle) a package such as
/// Provider, Riverpod, or Bloc would add ceremony without buying anything:
/// `setState` plus an `InheritedWidget` (or a `ValueNotifier`) already give a
/// clear, testable data flow with zero extra dependencies. This is a
/// right-sizing decision, not an oversight.
class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key, this.embedded});

  /// Overrides embed detection (useful in tests). When null, the flag is read
  /// from the page URL query string (web only).
  final bool? embedded;

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  AppLanguage _language = AppLanguage.es;
  late final bool _embedded = widget.embedded ?? _detectEmbedded();

  void _setLanguage(AppLanguage language) =>
      setState(() => _language = language);

  @override
  Widget build(BuildContext context) {
    return AppScope(
      language: _language,
      onLanguageChanged: _setLanguage,
      embedded: _embedded,
      child: MaterialApp(
        title: 'Mauricio Pacheco — Mobile Tech Lead',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark(),
        builder: _embedded ? _applyEmbedInsets : null,
        home: const HomeShell(),
      ),
    );
  }

  /// Raises [MediaQuery]'s top padding so every [SafeArea] keeps its content
  /// clear of the phone frame's fake notch when the app runs embedded.
  Widget _applyEmbedInsets(BuildContext context, Widget? child) {
    final media = MediaQuery.of(context);
    return MediaQuery(
      data: media.copyWith(
        padding: media.padding.copyWith(
          top: math.max(media.padding.top, _embedTopInset),
        ),
      ),
      child: child ?? const SizedBox.shrink(),
    );
  }
}
