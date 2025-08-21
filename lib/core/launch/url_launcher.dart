import 'package:url_launcher/url_launcher.dart';

abstract class UrlLauncher {
  Future launching({required String content, LaunchMode mode});
}

