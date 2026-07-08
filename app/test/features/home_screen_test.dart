import 'package:flutter_test/flutter_test.dart';
import 'package:pachper_portfolio/src/core/i18n/app_language.dart';
import 'package:pachper_portfolio/src/features/home/home_screen.dart';

import '../support/test_app.dart';

void _ignore(int _) {}

void main() {
  group('HomeScreen', () {
    testWidgets('renders in Spanish at 390x844 without overflow', (
      tester,
    ) async {
      await pumpScreen(tester, const HomeScreen(onNavigate: _ignore));

      expect(find.text('Mauricio Andrés Pacheco Pérez'), findsOneWidget);
      expect(find.text('Años en móvil'), findsOneWidget);
    });

    testWidgets('renders in English at 390x844 without overflow', (
      tester,
    ) async {
      await pumpScreen(
        tester,
        const HomeScreen(onNavigate: _ignore),
        language: AppLanguage.en,
      );

      expect(find.text('Mauricio Andrés Pacheco Pérez'), findsOneWidget);
      expect(find.text('Years in mobile'), findsOneWidget);
    });
  });
}
