import 'dart:developer';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:top_jobs_flutter/core/launch/strategies/strategies.dart';
import 'package:top_jobs_flutter/core/launch/url_launcher_impl.dart';

part 'launcher_context_provider.g.dart';

@riverpod
class LauncherContextP extends _$LauncherContextP {
  late LauncherContext _context;
  @override
  void build() {
    _context = LauncherContext(PhoneLauncherStrategy(UrlLauncherImpl()));
  }

  void setStrategy(LauncherStrategy strategy) {
    _context.strategy = strategy;
  }

  Future<void> launch(String value) async {
    await _context.launch(value);
  }

  void configureStrategy(String contactType) {
    final strategies = {
      "link": UrlLauncherStrategy(UrlLauncherImpl()),
      "phone": PhoneLauncherStrategy(UrlLauncherImpl()),
      "email": EmailLauncherStrategy(UrlLauncherImpl()),
    };

    final strategy = strategies[contactType];
    setStrategy(strategy!);
  }
}
