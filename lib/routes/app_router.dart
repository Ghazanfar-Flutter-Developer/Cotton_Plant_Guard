import 'package:flutter/material.dart';

import '../ui/screens/app_home_screen.dart';
import '../ui/screens/app_result_screen.dart';
import '../ui/screens/app_scan_screen.dart';
import '../ui/screens/app_start_screen.dart';
import 'app_routes.dart';

class AppRouter {
  static final Map<String, WidgetBuilder> routes = {
    AppRoutes.start: (_) => const AppStartScreen(),
    AppRoutes.home: (_) => const AppHomeScreen(),
    AppRoutes.scan: (_) => const AppScanScreen(),
    AppRoutes.result: (_) => const AppResultScreen(),
  };
}
