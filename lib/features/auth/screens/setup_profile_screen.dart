import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_sizes.dart';

class SetupProfileScreen extends StatefulWidget {
  const SetupProfileScreen({super.key});

  @override
  State<SetupProfileScreen> createState() => _SetupProfileScreenState();
}

class _SetupProfileScreenState extends State<SetupProfileScreen> {
  final _nameController = TextEditingController();
  final _partnerNameController = TextEditingController();
  bool _isLoading = false;

  void _saveProfile() async {
    final name = _nameController.text.trim();
    final partnerName = _partnerNameController.text.trim();
    
    if (name.isEmpty || partnerName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama tidak boleh kosong')),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1)); // Mock save
    setState(() => _isLoading = false);

    if (mounted) {
      context.push(AppRoutes.permissions);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _partnerNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Kenalan Dulu, Yuk!',
                style: AppTextStyles.displayMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSizes.sm),
              const Text(
                'Lengkapi profil kalian berdua agar pengalaman lebih personal.',
                style: AppTextStyles.bodyLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSizes.xxl),
              
              // Mock Avatar Upload
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: AppSizes.avatarLg,
                      backgroundColor: AppColors.bgCardLight,
                      child: Icon(
                        Icons.person_rounded,
                        size: 64,
                        color: AppColors.textHint,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(AppSizes.sm),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_alt_rounded, color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppSizes.xxl),
              
              TextFormField(
                controller: _nameController,
                style: AppTextStyles.bodyLarge,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.bgCardLight,
                  hintText: 'Nama panggilan kamu',
                  hintStyle: AppTextStyles.bodyMedium,
                  prefixIcon: const Icon(Icons.person_outline_rounded, color: AppColors.textHint),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                    borderSide: BorderSide(
                      color: AppColors.primaryLight.withOpacity(0.2), width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                    borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              ),
              const SizedBox(height: AppSizes.md),
              
              TextFormField(
                controller: _partnerNameController,
                style: AppTextStyles.bodyLarge,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.bgCardLight,
                  hintText: 'Nama panggilan pasanganmu',
                  hintStyle: AppTextStyles.bodyMedium,
                  prefixIcon: const Icon(Icons.favorite_border_rounded, color: AppColors.textHint),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                    borderSide: BorderSide(
                      color: AppColors.primaryLight.withOpacity(0.2), width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                    borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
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
                  onPressed: _isLoading ? null : _saveProfile,
                  child: _isLoading 
                      ? const SizedBox(
                          height: 20, width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Text('Lanjut', style: AppTextStyles.buttonPrimary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
