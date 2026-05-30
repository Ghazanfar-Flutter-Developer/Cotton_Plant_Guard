import '../../data/local/hive_service.dart';

/// Handles startup tasks such as local database initialization.
class AppInitializer {
  static Future<void> initialize() async {
    await HiveService.initialize();
  }
}
