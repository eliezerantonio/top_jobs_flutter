import 'package:top_jobs_flutter/core/launch/strategies/launcher_strategy.dart';
import 'package:top_jobs_flutter/core/launch/url_launcher.dart';
import 'package:url_launcher/url_launcher.dart';

class EmailLauncherStrategy implements LauncherStrategy {
  final UrlLauncher urlLauncher;
  EmailLauncherStrategy(this.urlLauncher);

  @override
  Future<void> launch(String value) async {
    await urlLauncher.launching(
      content: value,
      mode: LaunchMode.externalNonBrowserApplication,
    );
  }
}
