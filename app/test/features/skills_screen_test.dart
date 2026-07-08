import 'package:flutter_test/flutter_test.dart';
import 'package:pachper_portfolio/src/core/i18n/app_language.dart';
import 'package:pachper_portfolio/src/features/skills/skills_screen.dart';

import '../support/test_app.dart';

void main() {
  group('SkillsScreen', () {
    testWidgets('renders in Spanish at 390x844 without overflow', (
      tester,
    ) async {
      await pumpScreen(tester, const SkillsScreen());

      expect(find.text('Flutter · Dart'), findsOneWidget);
      expect(find.text('Android nativo'), findsOneWidget);
    });

    testWidgets('renders in English at 390x844 without overflow', (
      tester,
    ) async {
      await pumpScreen(tester, const SkillsScreen(), language: AppLanguage.en);

      expect(find.text('Flutter · Dart'), findsOneWidget);
      expect(find.text('Native Android'), findsOneWidget);
    });
  });
}
