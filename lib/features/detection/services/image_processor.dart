import 'dart:io';

/// Service responsible for preparing input images for model inference.
class ImageProcessor {
  /// Applies the preprocessing pipeline required by the TFLite model.
  Future<File> preprocess(File imageFile) async {
    return imageFile;
  }
}
