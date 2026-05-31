import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/widgets/cute_background.dart';

class KuisHarianScreen extends StatefulWidget {
  const KuisHarianScreen({super.key});

  @override
  State<KuisHarianScreen> createState() => _KuisHarianScreenState();
}

class _KuisHarianScreenState extends State<KuisHarianScreen> {
  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'Apa makanan favorit yang paling sering kalian pesan saat gofood bareng?',
      'options': ['Seblak Pedas 🍜', 'Nasi Goreng Gila 🍛', 'Ayam Geprek 🍗', 'Sate Madura 🍡'],
      'answerIndex': 0,
    },
    {
      'question': 'Kapan pertama kali kalian pergi ngedate secara formal?',
      'options': ['Malam Minggu Kelabu 🌃', 'Hari Minggu Pagi ☀️', 'Tanggal Merah / Libur 🏖️', 'Sepulang Sekolah/Kerja 🏫'],
      'answerIndex': 2,
    },
    {
      'question': 'Siapa yang paling sering ngambek duluan kalau ada salah paham kecil?',
      'options': ['Mas R 👦', 'Pasangan 👧', 'Dua-duanya sama aja 😂', 'Gak pernah ngambek 😇'],
      'answerIndex': 1,
    },
  ];

  int _currentIndex = 0;
  int? _selectedAnswerIndex;
  bool _answered = false;
  int _score = 0;
  bool _finished = false;

  void _answerQuestion(int index) {
    if (_answered) return;

    setState(() {
      _selectedAnswerIndex = index;
      _answered = true;
      if (index == _questions[_currentIndex]['answerIndex']) {
        _score += 10;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswerIndex = null;
        _answered = false;
      });
    } else {
      setState(() {
        _finished = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const CuteBackground(child: SizedBox.expand()),
          SafeArea(
            child: _finished ? _buildResultScreen() : _buildQuizScreen(),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizScreen() {
    final currentQ = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header & Back Button
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textDark),
                onPressed: () => Navigator.pop(context),
              ),
              const Spacer(),
              Text(
                '🎮 Kuis Harian',
                style: AppTextStyles.h1.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              const SizedBox(width: 48),
            ],
          ),
          const SizedBox(height: AppSizes.md),

          // Progress bar
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: AppColors.primaryLight.withOpacity(0.2),
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSizes.sm),
          Text(
            'Pertanyaan ${_currentIndex + 1} dari ${_questions.length}',
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.textHint),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSizes.xl),

          // Question Card
          Container(
            padding: const EdgeInsets.all(AppSizes.xl),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSizes.radiusXl),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Text(
              currentQ['question'],
              style: AppTextStyles.h2.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: AppSizes.xl),

          // Answers Options list
          Expanded(
            child: ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: currentQ['options'].length,
              itemBuilder: (context, index) {
                final optionText = currentQ['options'][index];
                final isSelected = _selectedAnswerIndex == index;
                final isCorrect = currentQ['answerIndex'] == index;

                Color optionBorderColor = AppColors.primary.withOpacity(0.2);
                Color optionBgColor = Colors.white;

                if (_answered) {
                  if (isCorrect) {
                    optionBorderColor = AppColors.success;
                    optionBgColor = AppColors.success.withOpacity(0.1);
                  } else if (isSelected) {
                    optionBorderColor = AppColors.error;
                    optionBgColor = AppColors.error.withOpacity(0.1);
                  }
                } else if (isSelected) {
                  optionBorderColor = AppColors.primary;
                }

                return GestureDetector(
                  onTap: () => _answerQuestion(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.all(AppSizes.lg),
                    decoration: BoxDecoration(
                      color: optionBgColor,
                      borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                      border: Border.all(color: optionBorderColor, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: isSelected 
                              ? AppColors.primary.withOpacity(0.1) 
                              : AppColors.primary.withOpacity(0.02),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            optionText,
                            style: AppTextStyles.bodyLarge.copyWith(
                              color: AppColors.textDark,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                        if (_answered)
                          Icon(
                            isCorrect 
                                ? Icons.check_circle_rounded 
                                : isSelected 
                                    ? Icons.cancel_rounded 
                                    : null,
                            color: isCorrect ? AppColors.success : AppColors.error,
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Next Question Button
          if (_answered)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSizes.md),
              child: ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child: Text(
                  _currentIndex == _questions.length - 1 ? 'Lihat Hasil 🏆' : 'Pertanyaan Selanjutnya ➡️',
                  style: AppTextStyles.buttonPrimary.copyWith(color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResultScreen() {
    return Padding(
      padding: const EdgeInsets.all(AppSizes.xl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(
            child: Text(
              '🎉 KUIS SELESAI! 🎉',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.primary),
            ),
          ),
          const SizedBox(height: AppSizes.lg),
          Container(
            padding: const EdgeInsets.all(AppSizes.xl),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSizes.radiusXl),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              children: [
                const Icon(Icons.stars_rounded, size: 80, color: AppColors.warning),
                const SizedBox(height: AppSizes.md),
                Text(
                  'Skor Kecocokan Kalian:',
                  style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark),
                ),
                const SizedBox(height: AppSizes.xs),
                Text(
                  '$_score / 30',
                  style: AppTextStyles.counter.copyWith(color: AppColors.primary),
                ),
                const SizedBox(height: AppSizes.md),
                Text(
                  _score >= 20 
                      ? 'Luar biasa! Hubungan kalian sehati banget ❤️' 
                      : 'Cukup bagus! Tetap asyik ngobrol bareng ya 💕',
                  style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.xxl),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: Text(
              'Kembali ke Dashboard',
              style: AppTextStyles.buttonPrimary.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
