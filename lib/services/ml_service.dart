import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:cotton_plant_guard/core/data/treatment_data.dart';
import 'package:flutter/foundation.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

import '../features/detection/models/disease.dart';

class MLService {
  static const List<String> _defaultLabels = <String>[
    'Bacterial Blight',
    'Curl Virus',
    'Healthy Leaf',
    'Herbicide Growth',
    'Leaf Hopper Jass',
    'Leaf Redding',
    'Leaf Variegation',
    'non_leaf',
  ];

  Interpreter? _interpreter;

  Future<void> loadModel() async {
    if (_interpreter != null) return;

    _interpreter = await Interpreter.fromAsset('assets/model/model.tflite');
    debugPrint('MLService: TFLite model loaded successfully.');
  }

  Future<Disease> predict(File imageFile) async {
    await loadModel();
    debugPrint('MLService: predict() started for ${imageFile.path}');
    

    final interpreter = _interpreter;
    if (interpreter == null) {
      return const Disease(
        id: 'model_error',
        label: 'Model unavailable',
        confidence: 0,
        description: 'The TensorFlow Lite interpreter could not be created.',
      );
    }

    final inputTensor = interpreter.getInputTensor(0);
    final outputTensor = interpreter.getOutputTensor(0);

    final inputShape = inputTensor.shape;
    final outputShape = outputTensor.shape;

    final input = await _buildInputTensor(
      imageFile: imageFile,
      inputShape: inputShape,
      tensorType: inputTensor.type,
    );

    final output = _createFilledTensor(outputShape, 0.0);

    interpreter.run(input, output);

    final scores = _flattenToDoubles(output);

    // 🔥 Added raw logging to check model output logic
    debugPrint('MLService: Raw Prediction Scores: $scores');

    if (scores.isEmpty) {
      return const Disease(
        id: 'empty_output',
        label: 'Unknown',
        confidence: 0,
        description: 'The model returned an empty prediction output.',
      );
    }

    final normalizedScores = _normalizeScores(scores);

    // ✅ Top-2 Predictions
    final indexedScores = normalizedScores.asMap().entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    final top1 = indexedScores[0];
    final top2 = indexedScores.length > 1 ? indexedScores[1] : null;

    final predictedIndex = top1.key;
    final confidence = top1.value;

    debugPrint('MLService: Top Index: $predictedIndex (${_defaultLabels[predictedIndex]})');

    final label = predictedIndex < _defaultLabels.length
        ? _defaultLabels[predictedIndex]
        : 'Unknown';

    final secondLabel = (top2 != null && top2.key < _defaultLabels.length)
        ? _defaultLabels[top2.key]
        : null;

    final description = secondLabel != null
        ? 'Primary: $label (${(confidence * 100).toStringAsFixed(1)}%), '
            'Maybe: $secondLabel (${(top2!.value * 100).toStringAsFixed(1)}%)'
        : 'Detected: $label (${(confidence * 100).toStringAsFixed(1)}%)';

    // ✅ Confidence Handling
    if (confidence < 0.6) {
      return Disease(
        id: 'low_confidence',
        label: label,
        confidence: confidence,
        description:
            'Low confidence (${(confidence * 100).toStringAsFixed(1)}%). Try a clearer image.',
      );
    }

    final treatment = treatmentDatabase[label];

    return Disease(
      id: 'prediction_$predictedIndex',
      label: label,
      confidence: confidence,
      description: treatment?.description ?? description,
      steps: treatment?.steps ?? [],
    );
  }

  Future<Object> _buildInputTensor({
    required File imageFile,
    required List<int> inputShape,
    required TensorType tensorType,
  }) async {
    final imageBytes = await imageFile.readAsBytes();

    final codec = await ui.instantiateImageCodec(
      imageBytes,
      targetWidth: inputShape[2],
      targetHeight: inputShape[1],
    );

    final frame = await codec.getNextFrame();
    final resizedImage = frame.image;

    final byteData =
        await resizedImage.toByteData(format: ui.ImageByteFormat.rawRgba);

    if (byteData == null) {
      throw StateError('Failed to convert image.');
    }

    final rgbaBytes = byteData.buffer.asUint8List();

    if (tensorType == TensorType.float32) {
      return _buildFloatInputTensor(
        rgbaBytes: rgbaBytes,
        width: inputShape[2],
        height: inputShape[1],
      );
    }

    return _buildUint8InputTensor(
      rgbaBytes: rgbaBytes,
      width: inputShape[2],
      height: inputShape[1],
    );
  }

  List<List<List<List<double>>>> _buildFloatInputTensor({
    required Uint8List rgbaBytes,
    required int width,
    required int height,
  }) {
    return [
      List.generate(height, (y) {
        return List.generate(width, (x) {
          final i = (y * width + x) * 4;

          final r = rgbaBytes[i].toDouble();
        final g = rgbaBytes[i + 1].toDouble();
        final b = rgbaBytes[i + 2].toDouble();

          // final r = (rgbaBytes[i] / 255.0).clamp(0.0, 1.0);
          // final g = (rgbaBytes[i + 1] / 255.0).clamp(0.0, 1.0);
          // final b = (rgbaBytes[i + 2] / 255.0).clamp(0.0, 1.0);

//           // REPLACE IT WITH THIS:
// final r = (rgbaBytes[i] / 127.5 - 1.0).clamp(-1.0, 1.0);
// final g = (rgbaBytes[i + 1] / 127.5 - 1.0).clamp(-1.0, 1.0);
// final b = (rgbaBytes[i + 2] / 127.5 - 1.0).clamp(-1.0, 1.0);

          return [r, g, b];
        });
      })
    ];
  }

  List<List<List<List<int>>>> _buildUint8InputTensor({
    required Uint8List rgbaBytes,
    required int width,
    required int height,
  }) {
    return [
      List.generate(height, (y) {
        return List.generate(width, (x) {
          final i = (y * width + x) * 4;

          return [
            rgbaBytes[i],
            rgbaBytes[i + 1],
            rgbaBytes[i + 2],
          ];
        });
      })
    ];
  }

  dynamic _createFilledTensor(List<int> shape, double value) {
    if (shape.isEmpty) return value;

    return List.generate(
      shape.first,
      (_) => _createFilledTensor(shape.sublist(1), value),
    );
  }

  List<double> _flattenToDoubles(dynamic value) {
    if (value is num) return [value.toDouble()];

    if (value is List) {
      return value.expand((e) => _flattenToDoubles(e)).toList();
    }

    return [];
  }

  List<double> _normalizeScores(List<double> scores) {
    final isProb =
        scores.every((s) => s >= 0 && s <= 1) &&
        scores.fold(0.0, (a, b) => a + b) <= 1.2;

    if (isProb) return scores;

    final exp = scores.map((e) => math.exp(e)).toList();
    final sum = exp.reduce((a, b) => a + b);

    return exp.map((e) => e / sum).toList();
  }
}