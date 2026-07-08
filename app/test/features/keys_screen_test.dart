import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pachper_portfolio/src/core/i18n/app_language.dart';
import 'package:pachper_portfolio/src/features/keys/keys_screen.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

import '../support/test_app.dart';

void main() {
  group('KeysScreen', () {
    testWidgets('renders in Spanish at 390x844 without overflow', (
      tester,
    ) async {
      await pumpScreen(tester, const KeysScreen());

      expect(find.text('Una llave te conecta'), findsOneWidget);
      expect(find.text('@pachperdev'), findsOneWidget);
      expect(find.text('pachperdev@gmail.com'), findsOneWidget);
      expect(find.text('github.com/pachperdev'), findsOneWidget);
    });

    testWidgets('renders in English at 390x844 without overflow', (
      tester,
    ) async {
      await pumpScreen(tester, const KeysScreen(), language: AppLanguage.en);

      expect(find.text('A key connects you'), findsOneWidget);
      expect(find.text('@pachperdev'), findsOneWidget);
    });

    testWidgets('each key tile launches its url', (tester) async {
      const expected = <String, String>{
        '@pachperdev': 'https://www.linkedin.com/in/pachperdev',
        'pachperdev@gmail.com': 'mailto:pachperdev@gmail.com',
        'github.com/pachperdev': 'https://github.com/pachperdev',
      };

      for (final entry in expected.entries) {
        final fake = FakeUrlLauncher();
        UrlLauncherPlatform.instance = fake;

        await pumpScreen(tester, const KeysScreen());
        await tester.tap(find.text(entry.key));
        await tester.pump();

        expect(fake.launchedUrls, contains(entry.value));
      }
    });

    testWidgets('copy button shows a confirmation snack bar', (tester) async {
      await pumpScreen(tester, const KeysScreen());

      await tester.tap(find.byIcon(Icons.copy_rounded).first);
      await tester.pump();

      expect(find.text('Llave copiada'), findsOneWidget);
    });
  });
}
