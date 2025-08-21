import 'package:top_jobs_flutter/core/launch/strategies/launcher_strategy.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../url_launcher.dart';

class UrlLauncherStrategy implements LauncherStrategy {
  final UrlLauncher urlLauncher;

  UrlLauncherStrategy(this.urlLauncher);
  @override
  Future<void> launch(String value) async {
    await urlLauncher.launching(
      content: value,
      mode: LaunchMode.externalApplication,
    );
  }
}
