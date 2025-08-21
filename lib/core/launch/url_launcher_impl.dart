import 'dart:developer';

import 'package:top_jobs_flutter/core/launch/url_launcher.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherImpl implements UrlLauncher {
  @override
  Future launching({
    required String content,
    LaunchMode mode = LaunchMode.inAppBrowserView,
  }) async {
    try {
      await launchUrl(Uri.parse(content), mode: mode);
    } catch (e) {
      log("error: $e");
    }
  }
}

