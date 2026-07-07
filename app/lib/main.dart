import 'package:flutter/material.dart';

import 'app_scope.dart';
import 'l10n/app_language.dart';
import 'screens/home_shell.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  AppLanguage _language = AppLanguage.es;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      language: _language,
      onLanguageChanged: (language) => setState(() => _language = language),
      child: MaterialApp(
        title: 'Mauricio Pacheco — Mobile Tech Lead',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark(),
        home: const HomeShell(),
      ),
    );
  }
}
