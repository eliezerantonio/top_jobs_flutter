import 'package:top_jobs_flutter/core/launch/strategies/launcher_strategy.dart';

class LauncherContext {
  LauncherStrategy _strategy;

  LauncherContext(this._strategy);

  set strategy(LauncherStrategy strategy) {
    _strategy = strategy;
  }

  Future<void> launch(String value) async {
    await _strategy.launch(value);
  }
}
