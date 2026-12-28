import 'package:material_ui/material_ui.dart';
import 'package:get/route_manager.dart';
import 'package:flutter_seed/core/config/app_screen.dart';
import 'package:flutter_seed/core/config/themes.dart';
import 'package:flutter_seed/features/home/presentation/ui/home_page.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class FlutterSeedApp extends StatelessWidget {
  const FlutterSeedApp({super.key, required this.isFirstRun});

  final bool isFirstRun;

  static final GlobalKey<NavigatorState> navigatorKey =
      Get.key;

  static BuildContext get globalContext =>
      navigatorKey.currentContext ?? Get.context!;

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      builder: (context, orientation, deviceType) {
        AppScreen.setUp(context);
        return MaterialApp(
          navigatorObservers: [GetObserver()],
          navigatorKey: navigatorKey,
          builder: (context, child) {
            return Overlay(
              initialEntries: [OverlayEntry(builder: (context) => child!)],
            );
          },
          debugShowCheckedModeBanner: false,
          theme: AappTheme.lightTheme,
          title: 'Flutter Seed',
          // home: isFirstRun ? OnboardingPage() : MainPage(),
          home: HomePage(),
        );
      },
    );
  }
}
