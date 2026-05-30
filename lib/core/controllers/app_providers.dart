import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../features/treatment/services/treatment_manager.dart';
import 'scan_state.dart';
import '../../services/ml_service.dart';
import 'scan_controller.dart';

final mlServiceProvider = Provider<MLService>((ref) {
  return MLService();
});

final treatmentManagerProvider = Provider<TreatmentManager>((ref) {
  return TreatmentManager();
});

final detectionControllerProvider =
    StateNotifierProvider<DetectionController, ScanState>((ref) {
  return DetectionController(
    mlService: ref.watch(mlServiceProvider),
    treatmentManager: ref.watch(treatmentManagerProvider),
  );
});
