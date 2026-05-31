import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import '../widgets/cute_background.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_sizes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _onboardingData = [
    {
      "title": "Cinta adalah perjalanan",
      "subtitle":
          "Bangun kebiasaan positif dan perkuat hubungan emosional Anda setiap hari.",
      "lottie_url":
          "https://lottie.host/67371686-dda1-49be-8b19-224f95c6cd7d/Fb0FBOkgnN.json",
      "icon": "favorite_rounded",
    },
    {
      "title": "Privasi aman, hubungan nyaman",
      "subtitle":
          "Semua obrolan dan momen berharga Anda dienkripsi dan disimpan dengan aman.",
      "lottie_url":
          "https://lottie.host/5b1706b3-0772-4bc6-89ca-0eb0b857276e/kd7xMgiOZE.json",
      "icon": "lock_rounded",
    },
    {
      "title": "AI Love Coach",
      "subtitle":
          "Dapatkan saran kencan dan tips komunikasi dari asisten cerdas kami.",
      "lottie_url":
          "https://lottie.host/5eb14b80-45b6-4055-9ab7-241f53fe7220/n7j2ikw694.json",
      "icon": "psychology_rounded",
    },
  ];

  IconData _getIconData(String name) {
    switch (name) {
      case 'favorite_rounded':
        return Icons.favorite_rounded;
      case 'lock_rounded':
        return Icons.lock_rounded;
      case 'psychology_rounded':
        return Icons.psychology_rounded;
      default:
        return Icons.favorite_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CuteBackground(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (value) {
                  setState(() {
                    _currentPage = value;
                  });
                },
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.all(AppSizes.screenPadding),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Lottie.network(
                          _onboardingData[index]["lottie_url"]!,
                          height: 280,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            _getIconData(_onboardingData[index]["icon"]!),
                            size: 150,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: AppSizes.xxl),
                        Text(
                          _onboardingData[index]["title"]!,
                          style: AppTextStyles.displayMedium.copyWith(
                            color: AppColors.textDark,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSizes.md),
                        Text(
                          _onboardingData[index]["subtitle"]!,
                          style: AppTextStyles.bodyLarge.copyWith(
                            color: AppColors.textDark.withOpacity(0.8),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Bottom Navigation Area (Dots & Next Arrow Button)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.screenPadding,
                vertical: AppSizes.lg,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Placeholder to balance space
                  const SizedBox(width: 50),

                  // Dot Indicators in center
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _onboardingData.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: _currentPage == index ? 24 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? AppColors.primary
                              : AppColors.primaryLight.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),

                  // Circular Bouncy Next Button on bottom-right
                  const _BouncyArrowButton(),
                ],
              ),
            ),
            const SizedBox(height: AppSizes.md),
          ],
        ),
      ),
    );
  }
}

class _BouncyArrowButton extends StatefulWidget {
  const _BouncyArrowButton();

  @override
  State<_BouncyArrowButton> createState() => _BouncyArrowButtonState();
}

class _BouncyArrowButtonState extends State<_BouncyArrowButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.85).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Accessing parent State via context to control page logic
    final parentState = context.findAncestorStateOfType<_OnboardingScreenState>()!;

    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        if (parentState._currentPage == parentState._onboardingData.length - 1) {
          context.push(AppRoutes.login);
        } else {
          parentState._pageController.nextPage(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutQuint,
          );
        }
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primaryLight, AppColors.primary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(
            parentState._currentPage == parentState._onboardingData.length - 1
                ? Icons.done_rounded
                : Icons.arrow_forward_ios_rounded,
            color: Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }
}
