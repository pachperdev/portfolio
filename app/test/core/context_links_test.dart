import 'package:flutter_test/flutter_test.dart';
import 'package:pachper_portfolio/src/core/util/context_links.dart';

void main() {
  group('stripEmbedParam', () {
    test('removes embed and drops the now-empty query entirely', () {
      final uri = Uri.parse(
        'https://pachperdev.pages.dev/app/index.html?embed=1',
      );

      expect(
        stripEmbedParam(uri).toString(),
        'https://pachperdev.pages.dev/app/index.html',
      );
    });

    test('preserves other query parameters and non-default ports', () {
      final uri = Uri.parse(
        'http://localhost:8788/app/index.html?embed=1&lang=en',
      );

      expect(
        stripEmbedParam(uri).toString(),
        'http://localhost:8788/app/index.html?lang=en',
      );
    });

    test('returns the same URI when no embed parameter exists', () {
      final uri = Uri.parse('https://pachperdev.pages.dev/app/index.html');

      expect(stripEmbedParam(uri), same(uri));
    });
  });
}
