import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../auth/widgets/cute_background.dart';
import '../edit_profile_screen.dart';
import '../notifikasi_screen.dart';
import '../tema_screen.dart';
import '../ubah_tanggal_screen.dart';
import '../putuskan_koneksi_screen.dart';
import '../bantuan_screen.dart';
import '../tentang_screen.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('Profil', style: AppTextStyles.h2.copyWith(color: AppColors.textDark)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: CuteBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg, vertical: AppSizes.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(),
                const SizedBox(height: AppSizes.xxl),
                
                _buildSectionTitle('Pengaturan Akun'),
                const SizedBox(height: AppSizes.sm),
                _buildSettingsGroup([
                  _buildListTile(
                    context,
                    Icons.person_outline_rounded,
                    'Edit Profil',
                    AppColors.primary,
                    onTap: () => _navigateTo(context, const EditProfileScreen()),
                  ),
                  _buildListTile(
                    context,
                    Icons.notifications_none_rounded,
                    'Notifikasi',
                    AppColors.info,
                    onTap: () => _navigateTo(context, const NotifikasiScreen()),
                  ),
                  _buildListTile(
                    context,
                    Icons.palette_outlined,
                    'Tema Aplikasi',
                    AppColors.secondary,
                    onTap: () => _navigateTo(context, const TemaScreen()),
                  ),
                ]),
                const SizedBox(height: AppSizes.xl),

                _buildSectionTitle('Pengaturan Pasangan'),
                const SizedBox(height: AppSizes.sm),
                _buildSettingsGroup([
                  _buildListTile(
                    context,
                    Icons.calendar_today_rounded,
                    'Ubah Tanggal Jadian',
                    AppColors.accentWarm,
                    onTap: () => _navigateTo(context, const UbahTanggalScreen()),
                  ),
                  _buildListTile(
                    context,
                    Icons.link_off_rounded,
                    'Putuskan Koneksi',
                    AppColors.error,
                    isDestructive: true,
                    onTap: () => _navigateTo(context, const PutuskanKoneksiScreen()),
                  ),
                ]),
                const SizedBox(height: AppSizes.xl),

                _buildSectionTitle('Lainnya'),
                const SizedBox(height: AppSizes.sm),
                _buildSettingsGroup([
                  _buildListTile(
                    context,
                    Icons.help_outline_rounded,
                    'Bantuan & Dukungan',
                    AppColors.textHint,
                    onTap: () => _navigateTo(context, const BantuanScreen()),
                  ),
                  _buildListTile(
                    context,
                    Icons.info_outline_rounded,
                    'Tentang Aplikasi',
                    AppColors.textHint,
                    onTap: () => _navigateTo(context, const TentangScreen()),
                  ),
                ]),
                const SizedBox(height: AppSizes.xxxl),

                _buildLogoutButton(context),
                
                // Bottom padding for bottom nav bar
                const SizedBox(height: 120),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: AppSizes.xs, bottom: AppSizes.xs),
      child: Text(
        title,
        style: AppTextStyles.label.copyWith(color: AppColors.textHint),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.2),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: 60,
                backgroundColor: const Color(0xFFFFE5EC),
                child: Text('MR', style: AppTextStyles.h1.copyWith(color: const Color(0xFFFF4D6D), fontWeight: FontWeight.bold, fontSize: 40)),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(AppSizes.xs),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 20),
            ),
          ],
        ),
        const SizedBox(height: AppSizes.md),
        Text(
          'Mas R!',
          style: AppTextStyles.h1.copyWith(color: AppColors.textDark),
        ),
        Text(
          'mas.r@example.com',
          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
        ),
        const SizedBox(height: AppSizes.lg),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg, vertical: AppSizes.sm),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(AppSizes.radiusFull),
            border: Border.all(color: AppColors.primaryLight.withOpacity(0.5)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.favorite_rounded, color: AppColors.primary, size: 16),
              const SizedBox(width: AppSizes.sm),
              Text(
                'Terhubung dengan Pasangan',
                style: AppTextStyles.label.copyWith(color: AppColors.primary),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsGroup(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildListTile(
    BuildContext context,
    IconData icon,
    String title,
    Color color, {
    bool isDestructive = false,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(
        title,
        style: AppTextStyles.bodyLarge.copyWith(
          color: isDestructive ? AppColors.error : AppColors.textDark,
          fontWeight: isDestructive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.textHint),
      onTap: onTap,
    );
  }

  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => screen,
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
  }

  Widget _buildLogoutButton(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white.withOpacity(0.8),
        foregroundColor: AppColors.error,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
          side: BorderSide(color: AppColors.error.withOpacity(0.3)),
        ),
      ),
      icon: const Icon(Icons.logout_rounded),
      label: const Text('Keluar (Log Out)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      onPressed: () {
        context.go(AppRoutes.login);
      },
    );
  }
}
