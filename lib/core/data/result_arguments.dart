import 'dart:io';

class ResultArguments {
  const ResultArguments({
    required this.image,
    required this.label,
    required this.confidence,
  });

  final File image;
  final String label;
  final double confidence;
}
