import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/widgets/cute_background.dart';

class BantuanScreen extends StatefulWidget {
  const BantuanScreen({super.key});

  @override
  State<BantuanScreen> createState() => _BantuanScreenState();
}

class _BantuanScreenState extends State<BantuanScreen> {
  final _feedbackController = TextEditingController();

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _sendFeedback() {
    if (_feedbackController.text.trim().isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Masukan kamu berhasil dikirim! Terima kasih banyak 💖🌸'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
    _feedbackController.clear();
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
                        'Bantuan & Dukungan',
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
                      Text(
                        'Pertanyaan Umum (FAQ) 💬',
                        style: AppTextStyles.h2.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: AppSizes.md),
                      _buildFAQTile(
                        'Bagaimana cara menghubungkan akun dengan pasangan?',
                        'Kamu cukup membagikan "Pair Code" yang ada di halaman awal pendaftaran ke pasanganmu, atau masukkan kode pasanganmu di halaman masukkan kode.',
                      ),
                      _buildFAQTile(
                        'Apakah data chat dan kenangan kami aman?',
                        'Tentu saja! Seluruh data chat, lokasi real-time, dan kenangan foto kalian disimpan secara aman menggunakan enkripsi cloud Firestore database.',
                      ),
                      _buildFAQTile(
                        'Bagaimana cara mengganti tanggal jadian?',
                        'Kamu bisa masuk ke menu Profil > grup Pengaturan Pasangan > lalu pilih opsi "Ubah Tanggal Jadian" untuk memperbaruinya.',
                      ),
                      const SizedBox(height: AppSizes.xl),
                      Text(
                        'Kirim Masukan atau Lapor Masalah 📝',
                        style: AppTextStyles.h2.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: AppSizes.sm),
                      TextField(
                        controller: _feedbackController,
                        maxLines: 4,
                        style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark),
                        decoration: InputDecoration(
                          hintText: 'Tulis pesan atau masukan kamu untuk developer di sini...',
                          hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                          filled: true,
                          fillColor: Colors.white.withOpacity(0.9),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                            borderSide: BorderSide(color: AppColors.primaryLight.withOpacity(0.3)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSizes.md),
                      ElevatedButton(
                        onPressed: _sendFeedback,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusXl)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          elevation: 2,
                        ),
                        child: Text(
                          'Kirim Masukan',
                          style: AppTextStyles.buttonPrimary.copyWith(color: Colors.white),
                        ),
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

  Widget _buildFAQTile(String question, String answer) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
      ),
      child: ExpansionTile(
        title: Text(
          question,
          style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
        ),
        iconColor: AppColors.primary,
        collapsedIconColor: AppColors.textHint,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: AppSizes.md, right: AppSizes.md, bottom: AppSizes.md),
            child: Text(
              answer,
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
            ),
          ),
        ],
      ),
    );
  }
}
