/// Placeholder abstraction for TensorFlow Lite lifecycle management.
class TfliteService {
  bool _isModelLoaded = false;

  /// Loads the TensorFlow Lite model into memory.
  Future<void> loadModel() async {
    _isModelLoaded = true;
  }

  /// Indicates whether the placeholder model has been prepared.
  bool get isModelLoaded => _isModelLoaded;
}
