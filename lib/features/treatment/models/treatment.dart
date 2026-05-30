/// Local treatment information associated with a disease label.
class Treatment {
  const Treatment({
    required this.id,
    required this.diseaseLabel,
    required this.title,
    required this.description,
    this.steps = const <String>[],
  });

  final String id;
  final String diseaseLabel;
  final String title;
  final String description;
  final List<String> steps;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'diseaseLabel': diseaseLabel,
      'title': title,
      'description': description,
      'steps': steps,
    };
  }

  factory Treatment.fromJson(Map<dynamic, dynamic> json) {
    return Treatment(
      id: json['id'] as String? ?? '',
      diseaseLabel: json['diseaseLabel'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      steps: (json['steps'] as List<dynamic>? ?? const <dynamic>[])
          .map((step) => step.toString())
          .toList(),
    );
  }
}
