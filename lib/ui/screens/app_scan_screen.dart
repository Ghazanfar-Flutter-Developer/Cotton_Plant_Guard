import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/controllers/app_providers.dart';
import '../../core/constants/app_colors.dart';
import '../../routes/app_routes.dart';

class AppScanScreen extends ConsumerStatefulWidget {
  const AppScanScreen({super.key});

  @override
  ConsumerState<AppScanScreen> createState() => _AppScanScreenState();
}

class _AppScanScreenState extends ConsumerState<AppScanScreen> {
  CameraController? _controller;
  late Future<void> _initializeControllerFuture;
  String? _cameraErrorMessage;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
    ref.read(detectionControllerProvider.notifier).reset();
  });
    _initializeControllerFuture = _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        throw CameraException('no_camera', 'No camera was found on this device.');
      }

      final backCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      _controller = CameraController(
        backCamera,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await _controller!.initialize();
      debugPrint('AppScanScreen: camera initialized successfully.');
      if (mounted) {
        setState(() {
          _cameraErrorMessage = null;
        });
      }
    } on CameraException catch (error) {
      debugPrint('AppScanScreen: camera initialization failed. ${error.code}: ${error.description}');
      if (mounted) {
        setState(() {
          _cameraErrorMessage =
              'Camera is unavailable. Please check permission and try again.';
        });
      }
      rethrow;
    } catch (error, stackTrace) {
      debugPrint('AppScanScreen: unexpected camera init error. $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        setState(() {
          _cameraErrorMessage = 'Failed to start camera preview.';
        });
      }
      rethrow;
    }
  }

  Future<void> _captureImage() async {
    try {
      await _initializeControllerFuture;
      final controller = _controller;
      if (controller == null || !controller.value.isInitialized) {
        _showMessage('Camera is not ready yet.');
        return;
      }

      if (controller.value.isTakingPicture) {
        _showMessage('Please wait, camera is still capturing.');
        return;
      }

      final image = await controller.takePicture();
      debugPrint('AppScanScreen: captured image path = ${image.path}');
      await ref
          .read(detectionControllerProvider.notifier)
          .setSelectedImagePath(image.path);
      await _analyzeAndOpenResult();
    } on CameraException catch (error) {
      debugPrint('AppScanScreen: camera capture failed. ${error.code}: ${error.description}');
      _showMessage(
        'Camera capture failed. Please allow camera access and try again.',
      );
    } catch (error, stackTrace) {
      debugPrint('AppScanScreen: unexpected capture error. $error');
      debugPrintStack(stackTrace: stackTrace);
      _showMessage('Camera capture failed. Please try again.');
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile == null) {
        debugPrint('AppScanScreen: gallery selection cancelled.');
        return;
      }

      debugPrint('AppScanScreen: gallery image path = ${pickedFile.path}');
      await ref
          .read(detectionControllerProvider.notifier)
          .setSelectedImagePath(pickedFile.path);
      await _analyzeAndOpenResult();
    } catch (error, stackTrace) {
      debugPrint('AppScanScreen: gallery selection failed. $error');
      debugPrintStack(stackTrace: stackTrace);
      _showMessage('Gallery selection failed. Please try another image.');
    }
  }

  Future<void> _analyzeAndOpenResult() async {
    final result = await ref
        .read(detectionControllerProvider.notifier)
        .analyzeSelectedImage();
    if (!mounted) {
      return;
    }

    if (result != null) {
      debugPrint('AppScanScreen: navigation to result screen triggered.');
      await Navigator.of(context).pushNamed(
        AppRoutes.result,
        arguments: result,
      );
      return;
    }

    final errorMessage = ref.read(detectionControllerProvider).errorMessage;
    if (errorMessage != null) {
      debugPrint(
        'AppScanScreen: navigation blocked because analysis failed: $errorMessage',
      );
      _showMessage(errorMessage);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scanState = ref.watch(detectionControllerProvider);
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: scanState.isAnalyzing || scanState.hasResult
                ? Image.file(scanState.selectedImage!, fit: BoxFit.cover)
                : FutureBuilder<void>(
                    future: _initializeControllerFuture,
                    builder: (context, snapshot) {
                      if (snapshot.hasError || _cameraErrorMessage != null) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              _cameraErrorMessage ??
                                  'Camera preview failed to load.',
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        );
                      }

                      if (snapshot.connectionState == ConnectionState.done &&
                          _controller != null) {
                        return CameraPreview(_controller!);
                      }

                      return const ColoredBox(
                        color: Color(0xFF102A18),
                        child: Center(
                          child: CircularProgressIndicator(
                            color: AppColors.lightGreen,
                          ),
                        ),
                      );
                    },
                  ),
          ),
          const IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0x66000000),
                    Color(0x00000000),
                    Color(0x4D000000),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  children: [
                    InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Text(
                        'Leaf scanner',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  const panelHeight = 160.0;
                  final scanOffset =
                      ((panelHeight + bottomInset) / 2) / constraints.maxHeight;

                  return Align(
                    alignment: Alignment(0, -scanOffset.clamp(0.0, 0.34)),
                    child: SizedBox(
                      width: 250,
                      height: 250,
                      child: Stack(
                        alignment: Alignment.center,
                        children: const [
                          SizedBox(
                            width: 206,
                            height: 206,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: Color(0x2446A657),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 18,
                            left: 18,
                            child: _ScanCorner(isTop: true, isLeft: true),
                          ),
                          Positioned(
                            top: 18,
                            right: 18,
                            child: _ScanCorner(isTop: true, isLeft: false),
                          ),
                          Positioned(
                            bottom: 18,
                            left: 18,
                            child: _ScanCorner(isTop: false, isLeft: true),
                          ),
                          Positioned(
                            bottom: 18,
                            right: 18,
                            child: _ScanCorner(isTop: false, isLeft: false),
                          ),
                          Text(
                            'Center the leaf',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
//             Positioned(
//               top: 100,
//               left: 20,
//               right: 20,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFFEF3D8),
//                   borderRadius: BorderRadius.circular(18),
//                 ),
//                 child: Text(
//   scanState.errorMessage ?? "", // Fallback to empty string if null
//   style: const TextStyle(
//     color: Color(0xFF6D5218),
//     fontWeight: FontWeight.w600,
//   ),
// ),
//               ),
//             ),
          if (scanState.isAnalyzing)
            const Positioned.fill(
              child: ColoredBox(
                color: Color(0x55000000),
                child: Center(
                  child: _ProcessingCard(),
                ),
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(20, 18, 20, 18 + bottomInset),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.94),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    scanState.selectedImage == null
                        ? 'Capture a leaf or choose one from the gallery.'
                        : 'Image ready. Run analysis to view disease confidence.',
                    style: const TextStyle(
                      color: Color(0xFF28432E),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _ActionChip(
                        icon: Icons.photo_library_outlined,
                        label: 'Gallery',
                        onTap: _pickFromGallery,
                      ),
                      _CaptureButton(onTap: _captureImage),
                      _ActionChip(
                        icon: Icons.auto_awesome_outlined,
                        label: 'Analyze',
                        isPrimary: true,
                        onTap: scanState.selectedImage == null
                            ? null
                            : _analyzeAndOpenResult,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      
    );
  }
}

class _ActionChip extends StatelessWidget {
  const _ActionChip({
    required this.icon,
    required this.label,
    this.isPrimary = false,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isPrimary;
  final Future<void> Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: enabled
          ? () async {
              await onTap!.call();
            }
          : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: !enabled
              ? const Color(0xFFDCE6DD)
              : isPrimary
                  ? AppColors.primaryDarkGreen
                  : const Color(0xFFEAF4EA),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color:
                  isPrimary && enabled ? Colors.white : AppColors.primaryDarkGreen,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: isPrimary && enabled
                    ? Colors.white
                    : AppColors.primaryDarkGreen,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CaptureButton extends StatelessWidget {
  const _CaptureButton({required this.onTap});

  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      customBorder: const CircleBorder(),
      onTap: () async {
        await onTap();
      },
      child: SizedBox(
        width: 84,
        height: 84,
        child: DecoratedBox(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primaryDarkGreen, width: 3),
            color: Colors.white,
          ),
          child: Center(
            child: Container(
              width: 62,
              height: 62,
              decoration: const BoxDecoration(
                color: AppColors.primaryDarkGreen,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ScanCorner extends StatelessWidget {
  const _ScanCorner({
    required this.isTop,
    required this.isLeft,
  });

  final bool isTop;
  final bool isLeft;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 34,
      height: 34,
      child: Stack(
        children: [
          Positioned(
            top: isTop ? 0 : null,
            bottom: isTop ? null : 0,
            left: 0,
            right: 0,
            child: Align(
              alignment: isLeft ? Alignment.centerLeft : Alignment.centerRight,
              child: Container(
                width: 22,
                height: 4,
                color: const Color(0xFF9BF2A2),
              ),
            ),
          ),
          Positioned(
            top: 0,
            bottom: 0,
            left: isLeft ? 0 : null,
            right: isLeft ? null : 0,
            child: Align(
              alignment: isTop ? Alignment.topCenter : Alignment.bottomCenter,
              child: Container(
                width: 4,
                height: 22,
                color: const Color(0xFF9BF2A2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProcessingCard extends StatelessWidget {
  const _ProcessingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(color: AppColors.primaryDarkGreen),
          SizedBox(height: 16),
          Text(
            'Running model inference...',
            style: TextStyle(
              color: AppColors.primaryDarkGreen,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
