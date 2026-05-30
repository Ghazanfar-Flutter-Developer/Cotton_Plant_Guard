import 'package:cotton_plant_guard/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'ui/screens/app_home_screen.dart';
import 'ui/screens/app_result_screen.dart';
import 'ui/screens/app_scan_screen.dart';
import 'ui/screens/app_start_screen.dart';
import 'core/services/app_initializer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppInitializer.initialize();
  runApp(const CottonPlantGuardApp());
}

class CottonPlantGuardApp extends StatelessWidget {
  const CottonPlantGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProviderScope(
      child: _AppView(),
    );
  }
}

class _AppView extends StatelessWidget {
  const _AppView();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cotton Plant Guard',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.start,
      routes: {
        AppRoutes.start: (_) => const AppStartScreen(),
        AppRoutes.home: (_) => const AppHomeScreen(),
        AppRoutes.scan: (_) => const AppScanScreen(),
        AppRoutes.result: (_) => const AppResultScreen(),
      },
    );
  }
}
