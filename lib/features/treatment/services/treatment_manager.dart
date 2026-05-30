import '../../../data/local/hive_service.dart';
import '../models/treatment.dart';

/// Handles reading treatment guidance from the local Hive database.
class TreatmentManager {
  /// Fetches treatment guidance by disease label from local storage.
  Future<Treatment?> getTreatmentByDisease(String diseaseLabel) async {
    final rawTreatment = HiveService.getTreatment(diseaseLabel);
    if (rawTreatment == null) {
      return null;
    }

    return Treatment.fromJson(rawTreatment);
  }
}
