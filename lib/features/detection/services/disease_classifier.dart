import 'dart:io';

import '../../../core/services/tflite_service.dart';
import '../models/disease.dart';

/// Placeholder service for TensorFlow Lite disease classification.
class DiseaseClassifier {
  DiseaseClassifier({required TfliteService tfliteService})
      : _tfliteService = tfliteService;

  final TfliteService _tfliteService;

  /// Runs model inference and returns a placeholder disease result.
  Future<Disease?> classify(File imageFile) async {
    if (!_tfliteService.isModelLoaded) {
      await _tfliteService.loadModel();
    }

    return const Disease(
      id: 'placeholder_disease',
      label: 'Unknown Disease',
      confidence: 0.0,
      description: 'Placeholder result until TensorFlow Lite is integrated.',
    );
  }
}
