import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_seed/core/di/service_locator.dart';

import 'package:flutter_seed/features/app_management/domain/usecase/determine_first_run_use_case.dart';
import 'package:flutter_seed/flutter_seed_app.dart';

Future<void> main() async {
  runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await _initializeApp();
    runApp(FlutterSeedApp(isFirstRun: await _checkFirstRun()));
  }, (error, stackTrace) => (error, stackTrace, fatal: true));
}

Future<void> _initializeApp() async {
  //await loadEnv();
  await ServiceLocator.setUp();
}

Future<bool> _checkFirstRun() {
  return locate<DetermineFirstRunUseCase>().execute();
}
