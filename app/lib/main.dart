import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import 'app_scope.dart';
import 'l10n/app_language.dart';
import 'screens/home_shell.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const PortfolioApp());
}

/// Minimum top inset when the app runs inside the portfolio site's phone
/// frame: the frame's CSS notch pill overlays the top of the iframe, so the
/// content must start below it.
const double _embedTopInset = 56;

/// The site loads the embedded app as /app/index.html?embed=1.
bool _detectEmbedded() => kIsWeb && Uri.base.queryParameters['embed'] == '1';

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key, this.embedded});

  /// Overrides embed detection (useful in tests). When null, the flag is
  /// read from the page URL query string (web only).
  final bool? embedded;

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  AppLanguage _language = AppLanguage.es;
  late final bool _embedded = widget.embedded ?? _detectEmbedded();

  @override
  Widget build(BuildContext context) {
    return AppScope(
      language: _language,
      onLanguageChanged: (language) => setState(() => _language = language),
      child: MaterialApp(
        title: 'Mauricio Pacheco — Mobile Tech Lead',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark(),
        builder: _embedded ? _applyEmbedInsets : null,
        home: const HomeShell(),
      ),
    );
  }

  /// Raises MediaQuery's top padding so every SafeArea in the app keeps its
  /// content clear of the phone frame's fake notch. The browser reports zero
  /// padding inside the iframe, hence the explicit inset.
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
