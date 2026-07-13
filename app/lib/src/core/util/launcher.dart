import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../i18n/app_scope.dart';

/// Opens [url] outside the app (new tab on web, external app on mobile) and
/// reports failures through a snack bar.
Future<void> openExternal(BuildContext context, String url) async {
  final errorMessage = AppScope.of(context).strings.linkError;
  final messenger = ScaffoldMessenger.of(context);
  var launched = false;
  try {
    launched = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
      // On web, always open in a new tab so the embedded app (inside the
      // site's phone frame) is never navigated away.
      webOnlyWindowName: '_blank',
    );
  } on Exception {
    launched = false;
  }
  if (!launched) {
    messenger.showSnackBar(SnackBar(content: Text(errorMessage)));
  }
}
