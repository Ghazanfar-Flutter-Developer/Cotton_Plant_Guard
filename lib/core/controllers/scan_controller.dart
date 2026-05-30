import 'dart:io';

import 'package:cotton_plant_guard/core/data/treatment_data.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../features/treatment/services/treatment_manager.dart';
import '../data/result_arguments.dart';
import 'scan_state.dart';
import '../../services/ml_service.dart';

class DetectionController extends StateNotifier<ScanState> {
  DetectionController({
    required MLService mlService,
    required TreatmentManager treatmentManager,
  })  : _mlService = mlService,
        _treatmentManager = treatmentManager,
        super(const ScanState());

  final MLService _mlService;
  final TreatmentManager _treatmentManager;

  Future<void> setSelectedImagePath(String path) async {
    debugPrint('DetectionController: selected image path = $path');
    state = ScanState(selectedImage: File(path));
  }

  Future<ResultArguments?> analyzeSelectedImage() async {
    final image = state.selectedImage;
    if (image == null) {
      state = state.copyWith(
        errorMessage: 'Select or capture a leaf image before analysis.',
      );
      debugPrint('DetectionController: no image available for analysis.');
      return null;
    }

    state = state.copyWith(
      isAnalyzing: true,
      clearError: true,
      clearResult: true,
      clearTreatment: true,
    );
    debugPrint('DetectionController: analysis started.');

    try {
  final disease = await _mlService.predict(image);

  //For Non leaf Detection
  if (disease.label.toLowerCase() == 'non leaf') {
  state = state.copyWith(
    isAnalyzing: false,
    errorMessage:
        'This image is not a cotton leaf. Please capture a clear cotton leaf image.',
  );

  return null;
}

  // 🔥 First try getting from TreatmentManager
  var treatment =
      await _treatmentManager.getTreatmentByDisease(disease.label);

  // ✅ Fallback (IMPORTANT FIX)
  if (treatment == null) {
    debugPrint('TreatmentManager returned null, using local database');

    // import this at top:
    // import 'core/data/treatment_data.dart';

    treatment = treatmentDatabase[disease.label];
  }

  state = state.copyWith(
    detectedDisease: disease,
    treatment: treatment,
    isAnalyzing: false,
    clearError: true,
  );

  debugPrint(
    'DetectionController: analysis completed. label=${disease.label}, confidence=${disease.confidence}',
  );

  return ResultArguments(
    image: image,
    label: disease.label,
    confidence: disease.confidence ?? 0, // ✅ FIX (removed ?? 0)
  );
}  catch (error, stackTrace) {
    state = state.copyWith(
      isAnalyzing: false,
      errorMessage:
          'We could not process this image. Please try a clearer leaf photo.',
    );
    debugPrint('DetectionController: analysis failed. $error');
    debugPrintStack(stackTrace: stackTrace);
    return null;
  }}

  void reset() {
    state = const ScanState();
  }
}
