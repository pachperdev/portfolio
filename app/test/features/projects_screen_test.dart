import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pachper_portfolio/src/core/i18n/app_language.dart';
import 'package:pachper_portfolio/src/features/projects/projects_screen.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

import '../support/test_app.dart';

void main() {
  group('ProjectsScreen', () {
    testWidgets('renders in Spanish at 390x844 without overflow', (
      tester,
    ) async {
      await pumpScreen(tester, const ProjectsScreen());

      expect(find.text('Creditop'), findsOneWidget);
      expect(find.text('Mi Bancolombia'), findsOneWidget);
      expect(
        find.text('Hacia un mundo sin barreras financieras'),
        findsOneWidget,
      );
    });

    testWidgets('renders in English at 390x844 without overflow', (
      tester,
    ) async {
      await pumpScreen(
        tester,
        const ProjectsScreen(),
        language: AppLanguage.en,
      );

      expect(find.text('Mi Bancolombia'), findsOneWidget);
      expect(
        find.text('Toward a world without financial barriers'),
        findsOneWidget,
      );
    });

    testWidgets('tapping a store link launches its url', (tester) async {
      final fake = FakeUrlLauncher();
      UrlLauncherPlatform.instance = fake;

      await pumpScreen(tester, const ProjectsScreen());

      // The first "App Store" button belongs to the Creditop card.
      await tester.tap(find.widgetWithText(OutlinedButton, 'App Store').first);
      await tester.pump();

      expect(
        fake.launchedUrls,
        contains('https://apps.apple.com/co/app/creditop/id6757621577'),
      );
    });
  });
}
