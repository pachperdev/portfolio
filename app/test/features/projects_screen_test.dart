import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pachper_portfolio/src/core/i18n/app_language.dart';
import 'package:pachper_portfolio/src/core/util/context_links.dart';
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

    testWidgets('embedded: portfolio card offers the full-screen link', (
      tester,
    ) async {
      final fake = FakeUrlLauncher();
      UrlLauncherPlatform.instance = fake;

      await pumpScreen(tester, const ProjectsScreen(), embedded: true);

      final fullScreen = find.text('Abrir a pantalla completa');
      await tester.scrollUntilVisible(fullScreen, 250);
      // Scrolling lazily builds cards whose entrance timers must elapse.
      await tester.pump(const Duration(seconds: 2));

      expect(fullScreen, findsOneWidget);
      // Never link to where the visitor already is: no site link in embed.
      expect(find.text('Ver el sitio'), findsNothing);
      expect(find.text('Ver el código'), findsOneWidget);

      await tester.tap(fullScreen);
      await tester.pump(const Duration(seconds: 2));

      // Full screen = the current URL without the embed flag.
      expect(fake.launchedUrls, [stripEmbedParam(Uri.base).toString()]);
    });

    testWidgets('standalone: portfolio card offers the site link', (
      tester,
    ) async {
      final fake = FakeUrlLauncher();
      UrlLauncherPlatform.instance = fake;

      await pumpScreen(tester, const ProjectsScreen());

      final site = find.text('Ver el sitio');
      await tester.scrollUntilVisible(site, 250);
      // Scrolling lazily builds cards whose entrance timers must elapse.
      await tester.pump(const Duration(seconds: 2));

      expect(site, findsOneWidget);
      // Already full screen: no full-screen link outside the embed.
      expect(find.text('Abrir a pantalla completa'), findsNothing);

      await tester.tap(site);
      await tester.pump(const Duration(seconds: 2));

      // Non-web test binding falls back to the production site URL.
      expect(fake.launchedUrls, [siteUrl]);
    });
  });
}
