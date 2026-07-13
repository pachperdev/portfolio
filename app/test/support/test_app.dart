import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pachper_portfolio/src/core/i18n/app_language.dart';
import 'package:pachper_portfolio/src/core/i18n/app_scope.dart';
import 'package:pachper_portfolio/src/core/theme/app_theme.dart';
import 'package:url_launcher_platform_interface/link.dart';
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';

/// Logical viewport used across widget tests — iPhone-class, matching the size
/// the app is embedded at on the marketing site.
const Size kTestViewport = Size(390, 844);

/// Resizes the test view to [size] at 3x density and restores it on teardown.
void useViewport(WidgetTester tester, [Size size = kTestViewport]) {
  const devicePixelRatio = 3.0;
  tester.view.physicalSize = Size(
    size.width * devicePixelRatio,
    size.height * devicePixelRatio,
  );
  tester.view.devicePixelRatio = devicePixelRatio;
  addTearDown(tester.view.reset);
}

/// Wraps a feature [screen] with the theme and an [AppScope] for [language],
/// mirroring the real widget ancestry so `AppScope.of` resolves. Set
/// [embedded] to simulate running inside the marketing site's phone frame.
Widget wrapScreen(
  Widget screen, {
  AppLanguage language = AppLanguage.es,
  ValueChanged<AppLanguage>? onLanguageChanged,
  bool embedded = false,
}) {
  return AppScope(
    language: language,
    onLanguageChanged: onLanguageChanged ?? _noop,
    embedded: embedded,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: Scaffold(body: screen),
    ),
  );
}

void _noop(AppLanguage _) {}

/// Pumps [screen] at [kTestViewport] and lets entrance animations settle.
///
/// A [RenderFlex] overflow during layout surfaces as a test failure, so a clean
/// pump is itself the no-overflow assertion.
Future<void> pumpScreen(
  WidgetTester tester,
  Widget screen, {
  AppLanguage language = AppLanguage.es,
  bool embedded = false,
}) async {
  useViewport(tester);
  await tester.pumpWidget(
    wrapScreen(screen, language: language, embedded: embedded),
  );
  await tester.pump(const Duration(seconds: 2));
}

/// A fake [UrlLauncherPlatform] that records launched URLs instead of opening
/// them.
///
/// It extends the interface directly; the default `super` constructor forwards
/// the private platform token, so it passes `PlatformInterface.verify` without
/// depending on plugin_platform_interface's mock mixin.
class FakeUrlLauncher extends UrlLauncherPlatform {
  /// URLs passed to [launch] / [launchUrl], in call order.
  final List<String> launchedUrls = <String>[];

  @override
  LinkDelegate? get linkDelegate => null;

  @override
  Future<bool> canLaunch(String url) async => true;

  @override
  Future<bool> launch(
    String url, {
    required bool useSafariVC,
    required bool useWebView,
    required bool enableJavaScript,
    required bool enableDomStorage,
    required bool universalLinksOnly,
    required Map<String, String> headers,
    String? webOnlyWindowName,
  }) async {
    launchedUrls.add(url);
    return true;
  }

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    launchedUrls.add(url);
    return true;
  }
}
