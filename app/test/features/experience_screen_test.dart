import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pachper_portfolio/src/core/i18n/app_language.dart';
import 'package:pachper_portfolio/src/features/experience/experience_screen.dart';

import '../support/test_app.dart';

void main() {
  group('ExperienceScreen', () {
    testWidgets('renders in Spanish at 390x844 without overflow', (
      tester,
    ) async {
      await pumpScreen(tester, const ExperienceScreen());

      expect(find.text('Trayectoria'), findsOneWidget);
      expect(find.text('Creditop'), findsOneWidget);
      expect(find.text('Desarrollador Móvil Flutter Senior'), findsOneWidget);
    });

    testWidgets('renders in English at 390x844 without overflow', (
      tester,
    ) async {
      await pumpScreen(
        tester,
        const ExperienceScreen(),
        language: AppLanguage.en,
      );

      expect(find.text('Experience'), findsOneWidget);
      expect(find.text('Senior Mobile Flutter Developer'), findsOneWidget);
    });

    testWidgets('tapping a timeline tile opens the detail bottom sheet', (
      tester,
    ) async {
      await pumpScreen(tester, const ExperienceScreen());

      await tester.tap(find.text('Creditop'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.byType(DraggableScrollableSheet), findsOneWidget);
    });
  });
}
