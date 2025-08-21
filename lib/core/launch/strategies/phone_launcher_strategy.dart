import 'dart:io';
import 'package:top_jobs_flutter/core/launch/strategies/launcher_strategy.dart';
import 'package:url_launcher/url_launcher.dart';
import '../url_launcher.dart';

class PhoneLauncherStrategy implements LauncherStrategy {
  final UrlLauncher urlLauncher;

  PhoneLauncherStrategy(this.urlLauncher);

  @override
  Future<void> launch(String value) async {
    String text = "Olá, Espero que esteja tudo bem.\nGostaria de me candidatar";

    String androidUrl =
        "whatsapp://send?phone=${value.trim()}&text=${Uri.encodeComponent(text)}";
    String iosUrl =
        "https://wa.me/${value.trim()}?text=${Uri.encodeComponent(text)}";

    await urlLauncher.launching(
      content: Platform.isIOS ? iosUrl : androidUrl,
      mode: LaunchMode.externalApplication,
    );
  }
}
