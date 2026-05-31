import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/widgets/cute_background.dart';

class NotifikasiScreen extends StatefulWidget {
  const NotifikasiScreen({super.key});

  @override
  State<NotifikasiScreen> createState() => _NotifikasiScreenState();
}

class _NotifikasiScreenState extends State<NotifikasiScreen> {
  bool _chatNotif = true;
  bool _annivNotif = true;
  bool _taskNotif = false;
  bool _quizNotif = true;

  @override
  Widget build(BuildContext context) {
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
                        'Notifikasi',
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
                      _buildInfoCard(),
                      const SizedBox(height: AppSizes.lg),
                      _buildSwitchSectionTile(
                        icon: Icons.chat_bubble_outline_rounded,
                        title: 'Pesan Pasangan',
                        subtitle: 'Dapatkan pemberitahuan instan saat pasangan mengirim pesan.',
                        value: _chatNotif,
                        onChanged: (val) => setState(() => _chatNotif = val),
                        color: AppColors.primary,
                      ),
                      const SizedBox(height: AppSizes.md),
                      _buildSwitchSectionTile(
                        icon: Icons.celebration_rounded,
                        title: 'Hari Jadian & Spesial',
                        subtitle: 'Pengingat harian atau mingguan sebelum hari jadi kalian.',
                        value: _annivNotif,
                        onChanged: (val) => setState(() => _annivNotif = val),
                        color: AppColors.accentWarm,
                      ),
                      const SizedBox(height: AppSizes.md),
                      _buildSwitchSectionTile(
                        icon: Icons.assignment_turned_in_rounded,
                        title: 'Tugas Bersama Baru',
                        subtitle: 'Dapatkan notifikasi saat ada tugas baru ditambahkan/diselesaikan.',
                        value: _taskNotif,
                        onChanged: (val) => setState(() => _taskNotif = val),
                        color: AppColors.info,
                      ),
                      const SizedBox(height: AppSizes.md),
                      _buildSwitchSectionTile(
                        icon: Icons.sports_esports_rounded,
                        title: 'Kuis Harian',
                        subtitle: 'Pengingat otomatis kuis harian agar kekompakan tetap terjaga.',
                        value: _quizNotif,
                        onChanged: (val) => setState(() => _quizNotif = val),
                        color: AppColors.success,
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

  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(AppSizes.lg),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusXl),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: AppColors.primaryLight.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.notifications_active_rounded, color: AppColors.primary, size: 36),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tetap Terkoneksi! 💬',
                  style: AppTextStyles.h3.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Aktifkan notifikasi agar kamu tidak ketinggalan momen romantis bersama pasangan.',
                  style: AppTextStyles.bodySmall.copyWith(color: AppColors.textHint),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchSectionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSizes.sm),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: AppSizes.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: AppTextStyles.bodySmall.copyWith(color: AppColors.textHint),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSizes.sm),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: color,
            activeTrackColor: color.withOpacity(0.4),
          ),
        ],
      ),
    );
  }
}
