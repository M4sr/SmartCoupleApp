import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_sizes.dart';

class PermissionsScreen extends StatelessWidget {
  const PermissionsScreen({super.key});

  void _requestPermissions(BuildContext context) async {
    // Di sini seharusnya memanggil permission_handler untuk Notification dan Location
    // Untuk tahap UI, kita mock saja
    
    // Asumsikan izin diberikan
    context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.notifications_active_rounded,
                size: 80,
                color: AppColors.primary,
              ),
              const SizedBox(height: AppSizes.lg),
              const Text(
                'Jangan Lewatkan Momen',
                style: AppTextStyles.displayMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSizes.md),
              const Text(
                'SmartCouple butuh izin notifikasi agar kamu tahu saat pasanganmu mengirim pesan, mengatur janji, atau meminta bantuan darurat (SOS).',
                style: AppTextStyles.bodyLarge,
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: AppSizes.xxxl),
              
              Container(
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.4),
                      blurRadius: 16, offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () => _requestPermissions(context),
                  child: const Text('Beri Izin Notifikasi', style: AppTextStyles.buttonPrimary),
                ),
              ),
              const SizedBox(height: AppSizes.md),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.textHint, width: 1.5),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const StadiumBorder(),
                ),
                onPressed: () {
                  context.go(AppRoutes.home);
                },
                child: Text('Nanti Saja', style: AppTextStyles.buttonSecondary.copyWith(color: AppColors.textHint)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
