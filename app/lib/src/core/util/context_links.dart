import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import '../i18n/app_language.dart';
import '../models/profile.dart';

/// Production site origin, used from non-web builds where there is no page
/// URL to derive the site location from.
const String siteUrl = 'https://pachperdev.pages.dev';

/// Returns [uri] without its `embed` query parameter.
///
/// Other query parameters are preserved; when `embed` was the only one, the
/// query is dropped entirely (no trailing `?`). URIs without an `embed`
/// parameter are returned unchanged.
Uri stripEmbedParam(Uri uri) {
  if (!uri.queryParameters.containsKey('embed')) {
    return uri;
  }
  final params = Map<String, String>.of(uri.queryParameters)..remove('embed');
  return Uri(
    scheme: uri.scheme.isEmpty ? null : uri.scheme,
    userInfo: uri.userInfo.isEmpty ? null : uri.userInfo,
    host: uri.hasAuthority ? uri.host : null,
    port: uri.hasPort ? uri.port : null,
    path: uri.path,
    queryParameters: params.isEmpty ? null : params,
    fragment: uri.hasFragment ? uri.fragment : null,
  );
}

/// The portfolio card's context-aware link. It never points to where the
/// visitor already is:
///
/// - embedded in the site's phone frame → open this app full screen (the
///   current URL with the `embed` flag stripped, so it works on any host);
/// - standalone web → the site at this deployment's origin;
/// - mobile/desktop builds → the production site ([siteUrl]).
ProjectLink portfolioContextLink({required bool embedded}) {
  if (embedded) {
    return ProjectLink(
      label: const Localized(
        es: 'Abrir a pantalla completa',
        en: 'Open full screen',
      ),
      url: stripEmbedParam(Uri.base).toString(),
      icon: Icons.open_in_full_rounded,
    );
  }
  return ProjectLink(
    label: const Localized(es: 'Ver el sitio', en: 'View the site'),
    url: kIsWeb ? '${Uri.base.origin}/' : siteUrl,
    icon: Icons.public_rounded,
  );
}
