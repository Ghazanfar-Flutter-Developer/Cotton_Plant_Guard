import 'package:cotton_plant_guard/ui/screens/app_scan_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/controllers/app_providers.dart';
import '../../core/constants/app_colors.dart';
import '../../core/data/result_arguments.dart';

class AppResultScreen extends ConsumerStatefulWidget {
  const AppResultScreen({super.key});

  @override
  ConsumerState<AppResultScreen> createState() => _AppResultScreenState();
}

class _AppResultScreenState extends ConsumerState<AppResultScreen> {
  bool _showMore = false;

  @override
  Widget build(BuildContext context) {
    final scanState = ref.watch(detectionControllerProvider);
    final routeArguments =
        ModalRoute.of(context)?.settings.arguments as ResultArguments?;

    final disease = scanState.detectedDisease;
    final image = routeArguments?.image ?? scanState.selectedImage;
    final label = routeArguments?.label ?? disease?.label;
    final confidence = routeArguments?.confidence ?? 0;
    final modelConfidence = disease?.confidence ?? 0;

    return Scaffold(
      backgroundColor: const Color(0xFFF4FAF2),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.primaryDarkGreen,
        title: const Text(
          'Analysis result',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: label == null
            ? const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'No prediction is available yet. Capture a leaf image and run analysis first.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.primaryDarkGreen,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
            : Column(
                children: [
                  /// 🔹 SCROLLABLE CONTENT
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (image != null)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(28),
                              child: AspectRatio(
                                aspectRatio: 1,
                                child: Image.file(image, fit: BoxFit.cover),
                              ),
                            ),
                          const SizedBox(height: 20),

                          /// 🔹 MAIN RESULT CARD
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x14000000),
                                  blurRadius: 20,
                                  offset: Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  confidence >= 0.7
                                      ? 'High confidence'
                                      : 'Review result',
                                  style: const TextStyle(
                                    color: Color(0xFF5E7B63),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  label,
                                  style: const TextStyle(
                                    color: AppColors.primaryDarkGreen,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 18),

                                /// ✅ TWO CONFIDENCE VALUES
                                Text(
                                  'Confidence: ${(confidence * 100).toStringAsFixed(1)}%',
                                  style: const TextStyle(
                                    color: Color(0xFF34503A),
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Model Confidence: ${(modelConfidence * 100).toStringAsFixed(1)}%',
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(999),
                                  child: LinearProgressIndicator(
                                    value: confidence,
                                    minHeight: 12,
                                    backgroundColor: const Color(0xFFE4EEE2),
                                    color: confidence >= 0.7
                                        ? const Color(0xFF2F8F46)
                                        : const Color(0xFFD6A038),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          if (scanState.treatment != null) ...[
                            const SizedBox(height: 18),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(28),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    scanState.treatment!.title,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      color: AppColors.primaryDarkGreen,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  const Text(
                                    'Cause or Symptoms',
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: AppColors.lightGreen,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  if (_showMore)
                                    MarkdownBody(
                                      data: 
                                      scanState.treatment!.description,
                                      styleSheet: MarkdownStyleSheet(
                                        p: const TextStyle(
                                        fontSize: 15,
                                        color: Colors.grey,
                                        height: 1.5,
                                      ),
                                      strong: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Color.fromARGB(255, 110, 110, 110),
                                      )
                                      ),
                                    ),
                                  const SizedBox(height: 16),
                                  if (_showMore) ...[
                                    const Text(
                                      'Treatment Methods',
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: AppColors.lightGreen,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    ...(scanState.treatment?.steps ?? []).map(
                                      (step) => Padding(
                                        padding: const EdgeInsets.only(bottom: 10),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const Text('💊 ',
                                                style: TextStyle(fontSize: 16)),
                                            Expanded(
                                              child: Text(
                                                step,
                                                style: const TextStyle(fontSize: 15,color: Colors.grey),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: 12),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _showMore = !_showMore;
                                      });
                                    },
                                    child: Text(
                                      _showMore ? 'Show Less' : 'Show More',
                                      style: const TextStyle(
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),

                  /// 🔹 FIXED BUTTON (ALWAYS VISIBLE)
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primaryDarkGreen,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(22),
                          ),
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AppScanScreen(),
                          ),
                        ),
                        child: const Text(
                          'Scan another leaf',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}