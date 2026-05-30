import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../routes/app_routes.dart';

class AppHomeScreen extends StatelessWidget {
  const AppHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFE9F7E7),
              Color(0xFFCDE8C8),
              Color(0xFF6FBA73),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.eco_rounded,
                              color: AppColors.primaryDarkGreen,
                            ),
                            SizedBox(width: 10),
                            Text(
                              'Cotton Plant Guard',
                              style: TextStyle(
                                color: AppColors.primaryDarkGreen,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(32),
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF174B2A),
                              Color(0xFF2F7D43),
                            ],
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x26000000),
                              blurRadius: 24,
                              offset: Offset(0, 14),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Detect leaf disease from a photo in seconds.',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                height: 1.15,
                              ),
                            ),
                            SizedBox(height: 14),
                            Text(
                              'Capture a cotton leaf, run the model offline, and review the predicted condition with confidence.',
                              style: TextStyle(
                                color: Color(0xFFE3F5E6),
                                fontSize: 16,
                                height: 1.5,
                              ),
                            ),
                            SizedBox(height: 28),
                            _ScanBox(),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF9FFF7),
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Best results',
                              style: TextStyle(
                                color: AppColors.primaryDarkGreen,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Use bright light, place one leaf inside the frame, and avoid motion blur for stronger predictions.',
                              style: TextStyle(
                                color: Color(0xFF34503A),
                                fontSize: 15,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24,),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFF123E23),
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                          ),
                          onPressed: () {
                            Navigator.of(context).pushNamed(AppRoutes.scan);
                          },
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Start scanning',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Icon(
                                Icons.arrow_forward_rounded,
                                color: AppColors.lightGreen,
                                size: 28,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ScanBox extends StatelessWidget {
  const _ScanBox();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 150,
      child: Stack(
        fit: StackFit.expand,
        children: const [
          DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0x14FFFFFF),
              borderRadius: BorderRadius.all(Radius.circular(24)),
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
          Center(
            child: Text(
              'Leaf frame',
              style: TextStyle(
                color: Color(0xD7FFFFFF),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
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
      width: 24,
      height: 24,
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
                width: 16,
                height: 2,
                color: AppColors.lightGreen,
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
                width: 2,
                height: 16,
                color: AppColors.lightGreen,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
