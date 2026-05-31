import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/cute_background.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_sizes.dart';

class SelectRoleScreen extends StatelessWidget {
  const SelectRoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(''),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: CuteBackground(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Pilih Peranmu',
                style: AppTextStyles.displayMedium.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSizes.sm),
              Text(
                'Tentukan peranmu dalam hubungan ini untuk personalisasi aplikasi yang lebih manis!',
                style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark.withOpacity(0.8)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSizes.xxl),
              
              // Role 1: Cowo
              _buildRoleCard(
                context: context,
                title: 'Aku Cowo (Ganteng) 👦',
                subtitle: 'Biasanya yang pertama kali membuat akun dan membagikan kode unik.',
                icon: Icons.male_rounded,
                color: AppColors.info,
                onTap: () {
                  context.push(AppRoutes.pairCode);
                },
              ),
              
              const SizedBox(height: AppSizes.lg),
              
              // Role 2: Cewe
              _buildRoleCard(
                context: context,
                title: 'Aku Cewe (Cantik) 👧',
                subtitle: 'Akan memasukkan kode unik yang dibagikan oleh pasangan gantengmu.',
                icon: Icons.female_rounded,
                color: AppColors.primary,
                onTap: () {
                  context.push(AppRoutes.pairCode);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSizes.cardPadding),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusXl),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.12),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(color: color.withOpacity(0.2), width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(AppSizes.md),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 32,
                color: color,
              ),
            ),
            const SizedBox(width: AppSizes.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.h2.copyWith(
                      color: AppColors.textDark,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textHint,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: color.withOpacity(0.5),
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
