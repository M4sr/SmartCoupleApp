import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/widgets/cute_background.dart';

class PutuskanKoneksiScreen extends StatefulWidget {
  const PutuskanKoneksiScreen({super.key});

  @override
  State<PutuskanKoneksiScreen> createState() => _PutuskanKoneksiScreenState();
}

class _PutuskanKoneksiScreenState extends State<PutuskanKoneksiScreen> {
  final _confirmController = TextEditingController();
  bool _isValid = false;

  @override
  void dispose() {
    _confirmController.dispose();
    super.dispose();
  }

  void _checkValidation(String value) {
    setState(() {
      _isValid = value.trim().toUpperCase() == 'PUTUS';
    });
  }

  void _disconnect() {
    if (!_isValid) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Koneksi dengan pasangan telah diputuskan 💔'),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
    // Go to onboarding/login route page
    context.go('/pair-code');
  }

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
                        'Putuskan Koneksi',
                        style: AppTextStyles.h1.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(AppSizes.xl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Sad broken heart illustration
                        const Center(
                          child: Icon(
                            Icons.heart_broken_rounded,
                            size: 110,
                            color: AppColors.error,
                          ),
                        ),
                        const SizedBox(height: AppSizes.lg),

                        Text(
                          'Apakah Anda Yakin?',
                          style: AppTextStyles.h1.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSizes.sm),

                        Container(
                          padding: const EdgeInsets.all(AppSizes.lg),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                            border: Border.all(color: AppColors.error.withOpacity(0.2)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '⚠️ Konsekuensi Tindakan Ini:',
                                style: AppTextStyles.label.copyWith(color: AppColors.error, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: AppSizes.sm),
                              _buildBulletPoint('Seluruh memori manis kalian di galeri akan dibekukan.'),
                              _buildBulletPoint('Progres hitungan hari jadian akan direset kembali ke nol.'),
                              _buildBulletPoint('Kuis harian dan statistik kecocokan kalian akan dihapus permanen.'),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSizes.xl),

                        Text(
                          'Ketik kata "PUTUS" di bawah untuk memverifikasi tindakan Anda:',
                          style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSizes.sm),

                        TextField(
                          controller: _confirmController,
                          onChanged: _checkValidation,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.h2.copyWith(color: AppColors.error, letterSpacing: 2),
                          decoration: InputDecoration(
                            hintText: 'Tulis di sini...',
                            hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                              borderSide: BorderSide(color: AppColors.error.withOpacity(0.3)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                              borderSide: const BorderSide(color: AppColors.error, width: 2),
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSizes.xl),

                        // Action Buttons: Batal & Putus
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () => Navigator.pop(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusXl)),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                ),
                                child: Text(
                                  'Urungkan 💖',
                                  style: AppTextStyles.buttonPrimary.copyWith(color: Colors.white),
                                ),
                              ),
                            ),
                            const SizedBox(width: AppSizes.md),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _isValid ? _disconnect : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: _isValid ? AppColors.error : Colors.grey.shade300,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusXl)),
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                ),
                                child: Text(
                                  'Putuskan',
                                  style: AppTextStyles.buttonPrimary.copyWith(
                                    color: _isValid ? Colors.white : Colors.grey.shade600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.error)),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
            ),
          ),
        ],
      ),
    );
  }
}
