import 'dart:io';

import '../../features/detection/models/disease.dart';
import '../../features/treatment/models/treatment.dart';

class ScanState {
  const ScanState({
    this.selectedImage,
    this.detectedDisease,
    this.treatment,
    this.isAnalyzing = false,
    this.errorMessage,
  });

  final File? selectedImage;
  final Disease? detectedDisease;
  final Treatment? treatment;
  final bool isAnalyzing;
  final String? errorMessage;

  bool get hasResult => detectedDisease != null;

  ScanState copyWith({
    File? selectedImage,
    Disease? detectedDisease,
    Treatment? treatment,
    bool? isAnalyzing,
    String? errorMessage,
    bool clearResult = false,
    bool clearTreatment = false,
    bool clearError = false,
  }) {
    return ScanState(
      selectedImage: selectedImage ?? this.selectedImage,
      detectedDisease:
          clearResult ? null : detectedDisease ?? this.detectedDisease,
      treatment: clearTreatment ? null : treatment ?? this.treatment,
      isAnalyzing: isAnalyzing ?? this.isAnalyzing,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
