import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/widgets/cute_background.dart';

class UbahTanggalScreen extends StatefulWidget {
  const UbahTanggalScreen({super.key});

  @override
  State<UbahTanggalScreen> createState() => _UbahTanggalScreenState();
}

class _UbahTanggalScreenState extends State<UbahTanggalScreen> {
  DateTime _selectedDate = DateTime(2023, 5, 20); // Default jadian mock

  int get _daysTogether {
    final difference = DateTime.now().difference(_selectedDate);
    return difference.inDays;
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: AppColors.textDark,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _saveChanges() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Tanggal jadian berhasil diperbarui! 🎉💕'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
    Navigator.pop(context);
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
                        'Tanggal Jadian',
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
                        // Calendar Icon Card
                        Container(
                          padding: const EdgeInsets.all(AppSizes.xl),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(AppSizes.radiusXl),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.accentWarm.withOpacity(0.08),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ],
                            border: Border.all(color: AppColors.accentWarm.withOpacity(0.2)),
                          ),
                          child: Column(
                            children: [
                              const Icon(Icons.calendar_month_rounded, size: 72, color: AppColors.accentWarm),
                              const SizedBox(height: AppSizes.md),
                              Text(
                                '${_selectedDate.day} ${_monthName(_selectedDate.month)} ${_selectedDate.year}',
                                style: AppTextStyles.h1.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: AppSizes.xs),
                              Text(
                                'Sudah $_daysTogether hari kalian lewati bersama! 🥰',
                                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSizes.xxl),

                        // Action Date Picker Trigger Button
                        ElevatedButton.icon(
                          onPressed: () => _selectDate(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.accentWarm,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                              side: BorderSide(color: AppColors.accentWarm.withOpacity(0.3)),
                            ),
                          ),
                          icon: const Icon(Icons.edit_calendar_rounded),
                          label: Text(
                            'Pilih Tanggal Baru',
                            style: AppTextStyles.buttonPrimary.copyWith(color: AppColors.accentWarm),
                          ),
                        ),
                        const SizedBox(height: AppSizes.lg),

                        // Save Button
                        ElevatedButton(
                          onPressed: _saveChanges,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accentWarm,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusXl)),
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            elevation: 4,
                          ),
                          child: Text(
                            'Simpan Perubahan',
                            style: AppTextStyles.buttonPrimary.copyWith(color: Colors.white),
                          ),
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

  String _monthName(int month) {
    const months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return months[month - 1];
  }
}
