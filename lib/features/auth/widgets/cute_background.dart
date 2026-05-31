import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class CuteBackground extends StatefulWidget {
  final Widget child;
  const CuteBackground({super.key, required this.child});

  @override
  State<CuteBackground> createState() => _CuteBackgroundState();
}

class _CuteBackgroundState extends State<CuteBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    
    return Stack(
      children: [
        // Solid Background
        Container(color: AppColors.bgLight),
        
        // Animated Blob Top-Right
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Positioned(
              top: -100 + (sin(_controller.value * 2 * pi) * 20),
              right: -100 + (cos(_controller.value * 2 * pi) * 20),
              child: Container(
                width: size.width * 0.7,
                height: size.width * 0.7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primaryLight.withOpacity(0.4),
                      AppColors.secondary.withOpacity(0.1),
                    ],
                  ),
                ),
              ),
            );
          },
        ),

        // Animated Blob Bottom-Left
        AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Positioned(
              bottom: -150 + (cos(_controller.value * 2 * pi) * 30),
              left: -150 + (sin(_controller.value * 2 * pi) * 30),
              child: Container(
                width: size.width * 0.8,
                height: size.width * 0.8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.secondary.withOpacity(0.4),
                      AppColors.primaryLight.withOpacity(0.1),
                    ],
                  ),
                ),
              ),
            );
          },
        ),

        // Static Floating Hearts for cuteness
        Positioned(
          top: size.height * 0.15,
          left: size.width * 0.1,
          child: Icon(Icons.favorite_rounded, color: AppColors.primary.withOpacity(0.15), size: 30),
        ),
        Positioned(
          top: size.height * 0.3,
          right: size.width * 0.15,
          child: Icon(Icons.favorite_rounded, color: AppColors.secondary.withOpacity(0.15), size: 20),
        ),
        Positioned(
          bottom: size.height * 0.25,
          left: size.width * 0.2,
          child: Icon(Icons.favorite_border_rounded, color: AppColors.primary.withOpacity(0.15), size: 40),
        ),
        Positioned(
          bottom: size.height * 0.15,
          right: size.width * 0.2,
          child: Icon(Icons.favorite_rounded, color: AppColors.secondary.withOpacity(0.15), size: 25),
        ),
        
        // Actual Content
        SafeArea(child: widget.child),
      ],
    );
  }
}
