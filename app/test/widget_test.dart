import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pachper_portfolio/src/app.dart';

void main() {
  testWidgets('All screens render at 390x844 without layout errors', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 2));

    // Home, Spanish by default.
    expect(find.text('Mauricio Andrés Pacheco Pérez'), findsOneWidget);
    expect(find.text('Mobile Tech Lead'), findsOneWidget);
    expect(find.text('Trayectoria'), findsWidgets);

    // Standalone (non-embedded): no extra top inset is injected.
    expect(tester.getTopLeft(find.text('PORTAFOLIO')).dy, lessThan(44));

    // Visit every tab; overflow or build errors would fail the test.
    final tabs = ['Trayectoria', 'Proyectos', 'Skills', 'Llaves', 'Inicio'];
    for (final tab in tabs) {
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text(tab),
        ),
      );
      // Let the tab transition finish and the outgoing screen be removed.
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(seconds: 2));
    }

    // Language toggle switches the UI to English.
    await tester.tap(find.text('EN'));
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('Years in mobile'), findsOneWidget);
    expect(find.text('Home'), findsWidgets);
  });

  testWidgets('All screens render at a narrow 320x568 without layout errors', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320 * 2, 568 * 2);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const PortfolioApp());
    await tester.pump(const Duration(seconds: 2));

    final tabs = ['Trayectoria', 'Proyectos', 'Skills', 'Llaves', 'Inicio'];
    for (final tab in tabs) {
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text(tab),
        ),
      );
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(seconds: 2));
    }

    expect(find.text('Mauricio Andrés Pacheco Pérez'), findsOneWidget);
  });

  testWidgets('Embed mode keeps headers clear of the phone-frame notch', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const PortfolioApp(embedded: true));
    await tester.pump(const Duration(seconds: 2));

    // SafeArea consumes the injected inset: the header starts below the
    // notch region on every screen (home shown here).
    expect(
      tester.getTopLeft(find.text('PORTAFOLIO')).dy,
      greaterThanOrEqualTo(44),
    );
    expect(find.text('Mauricio Andrés Pacheco Pérez'), findsOneWidget);
  });
}
