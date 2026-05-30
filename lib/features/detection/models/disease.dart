/// Core disease entity returned after TensorFlow Lite classification.
class Disease {
  const Disease({
    required this.id,
    required this.label,
    this.confidence,
    this.description,
    this.steps = const [],
  });

  final String id;
  final String label;
  final double? confidence;
  final String? description;
  final List<String> steps;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'confidence': confidence,
      'description': description,
    };
  }

  factory Disease.fromJson(Map<dynamic, dynamic> json) {
    return Disease(
      id: json['id'] as String? ?? '',
      label: json['label'] as String? ?? '',
      confidence: (json['confidence'] as num?)?.toDouble(),
      description: json['description'] as String?,
    );
  }
}
