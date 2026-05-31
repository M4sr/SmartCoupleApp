import 'dart:math';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../auth/widgets/cute_background.dart';
import '../ide_kencan_screen.dart';
import '../tugas_bersama_screen.dart';
import '../kalender_screen.dart';
import '../kuis_harian_screen.dart';

class DashboardTab extends StatefulWidget {
  const DashboardTab({super.key});

  @override
  State<DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<DashboardTab> with TickerProviderStateMixin {
  String? _selectedMood;
  late AnimationController _heartbeatController;
  late Animation<double> _heartbeatAnimation;

  @override
  void initState() {
    super.initState();
    // Heartbeat animation
    _heartbeatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _heartbeatAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _heartbeatController, curve: Curves.easeInOutBack),
    );
  }

  @override
  void dispose() {
    _heartbeatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          const CuteBackground(child: SizedBox.expand()),
          // Floating Hearts Background
          _buildFloatingHearts(),
          // Main Content
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(AppSizes.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(),
                  const SizedBox(height: AppSizes.xxl),
                  _buildSectionTitle('Bagaimana perasaanmu?'),
                  const SizedBox(height: AppSizes.md),
                  _buildMoodTracker(),
                  const SizedBox(height: AppSizes.xxl),
                  _buildDaysTogetherCard(context),
                  const SizedBox(height: AppSizes.xxl),
                  _buildSectionTitle('Menu Cepat'),
                  const SizedBox(height: AppSizes.md),
                  _buildQuickActions(),
                  const SizedBox(height: AppSizes.xxl),
                  _buildSectionTitle('Kenangan Manis'),
                  const SizedBox(height: AppSizes.md),
                  _buildRecentMemories(),
                  const SizedBox(height: AppSizes.xxl),
                  _buildQuickNotesCard(context),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingHearts() {
    return IgnorePointer(
      child: Stack(
        children: List.generate(10, (index) {
          final random = Random(index);
          final startX = random.nextDouble() * 400;
          final duration = Duration(seconds: 10 + random.nextInt(10));
          
          return TweenAnimationBuilder<double>(
            tween: Tween(begin: 1.0, end: -0.2),
            duration: duration,
            builder: (context, value, child) {
              return Positioned(
                left: startX,
                top: MediaQuery.of(context).size.height * value,
                child: Transform.rotate(
                  angle: value * pi * 2,
                  child: Opacity(
                    opacity: (value < 0.8 && value > 0.0) ? 0.3 : 0.0,
                    child: child,
                  ),
                ),
              );
            },
            onEnd: () {
              // Hack to restart tween by forcing a rebuild would be complex, 
              // using a very long duration is a simpler mock for now.
            },
            child: Icon(
              Icons.favorite_rounded,
              color: AppColors.primaryLight,
              size: 20 + random.nextDouble() * 30,
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: AppTextStyles.h2.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning,',
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
            ),
            Text(
              'Mas R! 💕',
              style: AppTextStyles.h1.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        Row(
          children: [
            _buildAvatar('MR', const Color(0xFFFFE5EC), const Color(0xFFFF4D6D)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.xs),
              child: ScaleTransition(
                scale: _heartbeatAnimation,
                child: const Icon(Icons.favorite, color: AppColors.primary, size: 20),
              ),
            ),
            _buildAvatar('P', const Color(0xFFFFF0F3), const Color(0xFFFF8FA3)),
          ],
        ),
      ],
    );
  }

  Widget _buildAvatar(String initials, Color bgColor, Color textColor) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 20,
        backgroundColor: bgColor,
        child: Text(
          initials,
          style: AppTextStyles.h3.copyWith(color: textColor, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildMoodTracker() {
    final moods = [
      {'emoji': '😊', 'label': 'Senang', 'color': AppColors.moodHappy},
      {'emoji': '😐', 'label': 'Biasa', 'color': AppColors.moodNeutral},
      {'emoji': '😢', 'label': 'Sedih', 'color': AppColors.moodSad},
      {'emoji': '😡', 'label': 'Marah', 'color': AppColors.moodAngry},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: moods.map((mood) {
        final isSelected = _selectedMood == mood['label'];
        return GestureDetector(
          onTap: () {
            setState(() {
              _selectedMood = mood['label'] as String;
            });
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.elasticOut,
            transform: Matrix4.identity()..scale(isSelected ? 1.15 : 1.0),
            padding: EdgeInsets.symmetric(
              vertical: isSelected ? AppSizes.lg : AppSizes.md,
              horizontal: AppSizes.md,
            ),
            decoration: BoxDecoration(
              color: isSelected ? (mood['color'] as Color).withOpacity(0.1) : Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(AppSizes.radiusLg),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: (mood['color'] as Color).withOpacity(0.4),
                        blurRadius: 15,
                        spreadRadius: 2,
                        offset: const Offset(0, 5),
                      ),
                    ]
                  : [
                      BoxShadow(
                        color: (mood['color'] as Color).withOpacity(0.15),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
              border: Border.all(
                color: isSelected ? (mood['color'] as Color) : (mood['color'] as Color).withOpacity(0.3),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Column(
              children: [
                Text(mood['emoji'] as String, style: TextStyle(fontSize: isSelected ? 32 : 28)),
                const SizedBox(height: AppSizes.xs),
                Text(
                  mood['label'] as String,
                  style: AppTextStyles.label.copyWith(
                    color: isSelected ? (mood['color'] as Color) : AppColors.textDark,
                    fontSize: 10,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDaysTogetherCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'I love you 3000! 💖',
              style: AppTextStyles.bodyMedium.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            backgroundColor: AppColors.primary,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            margin: const EdgeInsets.all(AppSizes.lg),
          ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.all(AppSizes.lg),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(AppSizes.xxl),
          border: Border.all(color: Colors.white.withOpacity(0.5)),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.1),
              blurRadius: 25,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            ScaleTransition(
              scale: _heartbeatAnimation,
              child: Lottie.network(
                'https://lottie.host/4d617f97-bdad-4618-bfad-fc26a564130d/OxFz2zqWtf.json',
                height: 120,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: AppSizes.md),
            Text(
              'We\'ve been together for',
              style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textHint),
            ),
            const SizedBox(height: AppSizes.xs),
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: 1024),
              duration: const Duration(seconds: 2),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Text(
                  '${value.toString().replaceAllMapped(RegExp(r"(\d)(?=(\d{3})+(?!\d))"), (Match m) => "${m[1]},")} Days',
                  style: AppTextStyles.displayMedium.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {'icon': Icons.lightbulb_outline_rounded, 'label': 'Ide Kencan', 'color': AppColors.accentWarm},
      {'icon': Icons.checklist_rounded, 'label': 'Tugas Bersama', 'color': AppColors.info},
      {'icon': Icons.calendar_month_rounded, 'label': 'Kalender', 'color': AppColors.secondary},
      {'icon': Icons.videogame_asset_rounded, 'label': 'Kuis Harian', 'color': AppColors.success},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSizes.md,
        mainAxisSpacing: AppSizes.md,
        childAspectRatio: 1.5,
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) {
        final action = actions[index];
        return _BouncyButton(
          color: action['color'] as Color,
          icon: action['icon'] as IconData,
          label: action['label'] as String,
          onTap: () {
            Widget targetScreen;
            switch (index) {
              case 0:
                targetScreen = const IdeKencanScreen();
                break;
              case 1:
                targetScreen = const TugasBersamaScreen();
                break;
              case 2:
                targetScreen = const KalenderScreen();
                break;
              case 3:
              default:
                targetScreen = const KuisHarianScreen();
                break;
            }
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) => targetScreen,
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  var begin = const Offset(0.0, 0.3);
                  var end = Offset.zero;
                  var curve = Curves.easeOutBack;

                  var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                  
                  return SlideTransition(
                    position: animation.drive(tween),
                    child: FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(
                        scale: Tween<double>(begin: 0.92, end: 1.0).animate(
                          CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
                        ),
                        child: child,
                      ),
                    ),
                  );
                },
                transitionDuration: const Duration(milliseconds: 500),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildRecentMemories() {
    return SizedBox(
      height: 150,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: 3,
        itemBuilder: (context, index) {
          final imageUrls = [
            'https://images.unsplash.com/photo-1516589178581-6cd7833ae3b2?q=80&w=300&auto=format&fit=crop',
            'https://images.unsplash.com/photo-1518199266791-5375a83190b7?q=80&w=300&auto=format&fit=crop',
            'https://images.unsplash.com/photo-1522673607200-164d1b6ce486?q=80&w=300&auto=format&fit=crop',
          ];
          return Container(
            width: 120,
            margin: EdgeInsets.only(right: index == 2 ? 0 : AppSizes.md),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusLg),
              image: DecorationImage(
                image: NetworkImage(imageUrls[index]),
                fit: BoxFit.cover,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickNotesCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: AppColors.primaryLight.withOpacity(0.3),
        borderRadius: BorderRadius.circular(AppSizes.radiusXl),
        border: Border.all(color: AppColors.primaryLight),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSizes.sm),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.edit_note_rounded, color: AppColors.primary),
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tinggalkan pesan',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Tulis sesuatu yang manis untuknya...',
                  style: AppTextStyles.caption.copyWith(color: AppColors.textHint),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BouncyButton extends StatefulWidget {
  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _BouncyButton({
    required this.color,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_BouncyButton> createState() => _BouncyButtonState();
}

class _BouncyButtonState extends State<_BouncyButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.9).animate(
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
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
            border: Border.all(color: widget.color.withOpacity(0.3)),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, color: widget.color, size: 32),
              const SizedBox(height: AppSizes.sm),
              Text(
                widget.label,
                style: AppTextStyles.label.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
