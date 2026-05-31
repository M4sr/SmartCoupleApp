import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../auth/widgets/cute_background.dart';

class StatsTab extends StatefulWidget {
  const StatsTab({super.key});

  @override
  State<StatsTab> createState() => _StatsTabState();
}

class _StatsTabState extends State<StatsTab> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scoreAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _scoreAnimation = Tween<double>(begin: 0.0, end: 98.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutQuint,
      ),
    );

    // Trigger animation when page opens
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CuteBackground(
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(AppSizes.md, AppSizes.xl, AppSizes.md, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Statistik Cinta 📊',
                style: AppTextStyles.h2.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppSizes.xs),
              Text(
                'Seberapa hangat hubungan kalian minggu ini?',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
              ),
              const SizedBox(height: AppSizes.xl),

              // Love Energy Ring
              Center(
                child: _buildLoveEnergyRing(),
              ),
              
              const SizedBox(height: AppSizes.xxl),

              // Metric Cards Grid
              Row(
                children: [
                  Expanded(child: _buildMetricCard(Icons.forum_rounded, '1,432', 'Pesan Terkirim', AppColors.primary)),
                  const SizedBox(width: AppSizes.md),
                  Expanded(child: _buildMetricCard(Icons.photo_library_rounded, '124', 'Memori Bersama', AppColors.info)),
                ],
              ),
              const SizedBox(height: AppSizes.md),
              Row(
                children: [
                  Expanded(child: _buildMetricCard(Icons.call_rounded, '48 Jam', 'Waktu Telepon', AppColors.success)),
                  const SizedBox(width: AppSizes.md),
                  Expanded(child: _buildMetricCard(Icons.event_available_rounded, '365', 'Hari Jadian', AppColors.primary)),
                ],
              ),

              const SizedBox(height: AppSizes.xxl),

              // Couple Goals
              Text(
                'Target Bersama 🎯',
                style: AppTextStyles.h3.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppSizes.md),
              _buildGoalCard('Nabung Liburan ke Bali', 60.0, Icons.flight_takeoff_rounded),
              const SizedBox(height: AppSizes.md),
              _buildGoalCard('Beli Barang Couple', 35.0, Icons.shopping_bag_rounded),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoveEnergyRing() {
    return AnimatedBuilder(
      animation: _scoreAnimation,
      builder: (context, child) {
        return Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CircularProgressIndicator(
                value: _scoreAnimation.value / 100,
                strokeWidth: 15,
                backgroundColor: AppColors.bgLight,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                strokeCap: StrokeCap.round,
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite_rounded, color: AppColors.primary, size: 40),
                  const SizedBox(height: 8),
                  Text(
                    '${_scoreAnimation.value.toInt()}%',
                    style: AppTextStyles.h1.copyWith(
                      color: AppColors.textDark,
                      fontWeight: FontWeight.bold,
                      fontSize: 48,
                    ),
                  ),
                  Text(
                    'Love Energy',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMetricCard(IconData icon, String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: AppSizes.md),
          Text(
            value,
            style: AppTextStyles.h2.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
          ),
          Text(
            label,
            style: AppTextStyles.caption.copyWith(color: AppColors.textHint),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalCard(String title, double percentage, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusXl),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.bgLight,
                  borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                ),
                child: Icon(icon, color: AppColors.primary, size: 20),
              ),
              const SizedBox(width: AppSizes.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${percentage.toInt()}% Tercapai',
                      style: AppTextStyles.caption.copyWith(color: AppColors.primary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.md),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSizes.radiusXl),
            child: LinearProgressIndicator(
              value: percentage / 100,
              minHeight: 10,
              backgroundColor: AppColors.bgLight,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }
}
