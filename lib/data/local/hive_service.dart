import 'package:hive_flutter/hive_flutter.dart';

/// Wrapper around Hive initialization and box access for offline storage.
class HiveService {
  static const String treatmentBoxName = 'treatments';

  static Future<void> initialize() async {
    await Hive.initFlutter();
    await Hive.openBox<Map>(treatmentBoxName);
  }

  static Box<Map> get _treatmentBox => Hive.box<Map>(treatmentBoxName);

  /// Returns the locally stored treatment payload for a disease label.
  static Map<dynamic, dynamic>? getTreatment(String diseaseLabel) {
    final value = _treatmentBox.get(diseaseLabel);
    if (value == null) {
      return null;
    }

    return Map<dynamic, dynamic>.from(value);
  }

  /// Placeholder helper for future local seed operations.
  static Future<void> saveTreatment(
    String diseaseLabel,
    Map<String, dynamic> treatment,
  ) async {
    await _treatmentBox.put(diseaseLabel, treatment);
  }
}
