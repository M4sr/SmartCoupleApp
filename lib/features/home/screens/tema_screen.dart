import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/widgets/cute_background.dart';

class TemaScreen extends StatefulWidget {
  const TemaScreen({super.key});

  @override
  State<TemaScreen> createState() => _TemaScreenState();
}

class _TemaScreenState extends State<TemaScreen> {
  String _selectedTheme = 'Sweet Pink';

  final List<Map<String, dynamic>> _themes = [
    {
      'name': 'Sweet Pink',
      'emoji': '🌸',
      'primaryColor': AppColors.primary,
      'secondaryColor': AppColors.primaryLight,
      'desc': 'Tema penuh cinta dengan sentuhan warna pink romantis (Default).',
    },
    {
      'name': 'Dreamy Purple',
      'emoji': '🍇',
      'primaryColor': AppColors.secondary,
      'secondaryColor': AppColors.secondaryLight,
      'desc': 'Suasana magis dengan harmoni warna lilac dan ungu muda yang imut.',
    },
    {
      'name': 'Sunset Coral',
      'emoji': '🍊',
      'primaryColor': AppColors.accentWarm,
      'secondaryColor': const Color(0xFFFFB899),
      'desc': 'Penuh energi hangat dan ceria dengan sentuhan jingga koral pantai.',
    },
    {
      'name': 'Midnight Blue',
      'emoji': '🌌',
      'primaryColor': AppColors.bgDark,
      'secondaryColor': AppColors.info,
      'desc': 'Tampilan gelap elegan berlatar rasi bintang romantis di malam hari.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final activeTheme = _themes.firstWhere((t) => t['name'] == _selectedTheme);

    return Scaffold(
      body: Stack(
        children: [
          const CuteBackground(child: SizedBox.expand()),
          SafeArea(
            child: Column(
              children: [
                // App Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.sm),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textDark),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Spacer(),
                      Text(
                        'Tema Aplikasi',
                        style: AppTextStyles.h1.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),

                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(AppSizes.xl),
                    children: [
                      // Preview Card
                      _buildPreviewCard(activeTheme),
                      const SizedBox(height: AppSizes.xl),

                      Text(
                        'Pilih Palet Warna Favoritmu:',
                        style: AppTextStyles.h2.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: AppSizes.sm),

                      // Themes Grid
                      ..._themes.map((theme) {
                        final isSelected = _selectedTheme == theme['name'];
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedTheme = theme['name'];
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            padding: const EdgeInsets.all(AppSizes.md),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                              border: Border.all(
                                color: isSelected ? theme['primaryColor'] as Color : Colors.grey.withOpacity(0.1),
                                width: isSelected ? 2.5 : 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: isSelected 
                                      ? (theme['primaryColor'] as Color).withOpacity(0.15)
                                      : AppColors.primary.withOpacity(0.02),
                                  blurRadius: 12,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                Text(theme['emoji'] as String, style: const TextStyle(fontSize: 32)),
                                const SizedBox(width: AppSizes.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        theme['name'] as String,
                                        style: AppTextStyles.bodyLarge.copyWith(
                                          color: AppColors.textDark,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        theme['desc'] as String,
                                        style: AppTextStyles.bodySmall.copyWith(color: AppColors.textHint),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: AppSizes.sm),
                                Container(
                                  height: 24,
                                  width: 24,
                                  decoration: BoxDecoration(
                                    color: theme['primaryColor'] as Color,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.white, width: 2),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewCard(Map<String, dynamic> theme) {
    final prim = theme['primaryColor'] as Color;
    final sec = theme['secondaryColor'] as Color;

    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: prim.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSizes.radiusXl),
        border: Border.all(color: prim.withOpacity(0.3), width: 1.5),
      ),
      padding: const EdgeInsets.all(AppSizes.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                height: 12,
                width: 12,
                decoration: const BoxDecoration(color: AppColors.error, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
              Container(
                height: 12,
                width: 12,
                decoration: const BoxDecoration(color: AppColors.warning, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
              Container(
                height: 12,
                width: 12,
                decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
              ),
              const Spacer(),
              Text('Preview Tema', style: AppTextStyles.caption.copyWith(color: AppColors.textHint, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          Expanded(
            child: Row(
              children: [
                // Mini Dashboard Left Card
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                      border: Border.all(color: prim.withOpacity(0.2)),
                    ),
                    padding: const EdgeInsets.all(AppSizes.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(height: 10, width: 40, color: prim.withOpacity(0.2)),
                        const Spacer(),
                        Row(
                          children: [
                            Icon(Icons.favorite_rounded, color: prim, size: 20),
                            const SizedBox(width: 4),
                            Container(height: 8, width: 25, color: AppColors.textHint.withOpacity(0.3)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: AppSizes.md),
                // Mini Dashboard Right Buttons
                Expanded(
                  child: Column(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: sec.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                          ),
                          alignment: Alignment.center,
                          child: Icon(Icons.rocket_launch_rounded, color: prim, size: 24),
                        ),
                      ),
                      const SizedBox(height: AppSizes.sm),
                      Container(
                        height: 30,
                        decoration: BoxDecoration(
                          color: prim,
                          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                        ),
                        alignment: Alignment.center,
                        child: const Text('Simpan', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
