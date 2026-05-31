import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/widgets/cute_background.dart';

class KalenderScreen extends StatefulWidget {
  const KalenderScreen({super.key});

  @override
  State<KalenderScreen> createState() => _KalenderScreenState();
}

class _KalenderScreenState extends State<KalenderScreen> {
  late DateTime _focusedDay;
  late DateTime _selectedDay;

  // Mock events
  final Map<String, List<Map<String, dynamic>>> _events = {
    '2026-05-14': [
      {'title': 'Anniversary Ke-3 Tahun! 🎉💕', 'type': 'anniversary', 'time': 'All Day'},
    ],
    '2026-05-20': [
      {'title': 'Nonton Bioskop & Dinner 🍿🍷', 'type': 'datenight', 'time': '19:00'},
    ],
    '2026-05-30': [
      {'title': 'Video Call Rutin Mingguan 📞', 'type': 'event', 'time': '20:30'},
      {'title': 'Belanja Bahan Masak Kencan 🛒', 'type': 'event', 'time': '15:00'},
    ],
    '2026-06-05': [
      {'title': 'Date Night: Piknik Taman 🧺', 'type': 'datenight', 'time': '16:00'},
    ],
  };

  @override
  void initState() {
    super.initState();
    _focusedDay = DateTime.now();
    _selectedDay = DateTime.now();
  }

  List<Map<String, dynamic>> _getEventsForDay(DateTime day) {
    final key = '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
    return _events[key] ?? [];
  }

  void _previousMonth() {
    setState(() {
      _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1);
    });
  }

  List<String> _monthNames = [
    'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
    'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
  ];

  @override
  Widget build(BuildContext context) {
    final daysInMonth = DateUtils.getDaysInMonth(_focusedDay.year, _focusedDay.month);
    final firstDayOffset = DateTime(_focusedDay.year, _focusedDay.month, 1).weekday - 1; // 0 = Senin, 6 = Minggu in standard, but let's adjust for Mon=0, Sun=6.
    
    final selectedDayEvents = _getEventsForDay(_selectedDay);

    return Scaffold(
      body: Stack(
        children: [
          const CuteBackground(child: SizedBox.expand()),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Custom App Bar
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
                        '📅 Kalender Cinta',
                        style: AppTextStyles.h1.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),

                // Month Navigator
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left_rounded, color: AppColors.primary, size: 30),
                        onPressed: _previousMonth,
                      ),
                      Text(
                        '${_monthNames[_focusedDay.month - 1]} ${_focusedDay.year}',
                        style: AppTextStyles.h2.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right_rounded, color: AppColors.primary, size: 30),
                        onPressed: _nextMonth,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSizes.md),

                // Calendar Grid Container
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: AppSizes.md),
                  padding: const EdgeInsets.all(AppSizes.md),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppSizes.radiusXl),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Weekdays Headers
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: ['Sn', 'Sl', 'Rb', 'Km', 'Jm', 'Sb', 'Mg'].map((day) {
                          return Container(
                            width: 40,
                            alignment: Alignment.center,
                            child: Text(
                              day,
                              style: AppTextStyles.label.copyWith(color: AppColors.textHint, fontWeight: FontWeight.bold),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: AppSizes.sm),
                      // Days Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 7,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                        ),
                        itemCount: daysInMonth + firstDayOffset,
                        itemBuilder: (context, index) {
                          if (index < firstDayOffset) {
                            return const SizedBox.shrink();
                          }
                          final dayNum = index - firstDayOffset + 1;
                          final currentDay = DateTime(_focusedDay.year, _focusedDay.month, dayNum);
                          final isSelected = DateUtils.isSameDay(currentDay, _selectedDay);
                          final isToday = DateUtils.isSameDay(currentDay, DateTime.now());
                          final events = _getEventsForDay(currentDay);

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedDay = currentDay;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              decoration: BoxDecoration(
                                color: isSelected 
                                    ? AppColors.primary 
                                    : isToday 
                                        ? AppColors.primaryLight.withOpacity(0.2) 
                                        : Colors.transparent,
                                shape: BoxShape.circle,
                                border: isToday && !isSelected
                                    ? Border.all(color: AppColors.primary, width: 1.5)
                                    : null,
                              ),
                              alignment: Alignment.center,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Text(
                                    '$dayNum',
                                    style: AppTextStyles.label.copyWith(
                                      color: isSelected 
                                          ? Colors.white 
                                          : AppColors.textDark,
                                      fontWeight: isSelected || isToday ? FontWeight.bold : FontWeight.normal,
                                    ),
                                  ),
                                  if (events.isNotEmpty && !isSelected)
                                    Positioned(
                                      bottom: 4,
                                      child: Container(
                                        height: 5,
                                        width: 5,
                                        decoration: const BoxDecoration(
                                          color: AppColors.primary,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: AppSizes.lg),

                // Agenda List Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg),
                  child: Text(
                    'Agenda Tanggal ${_selectedDay.day} ${_monthNames[_selectedDay.month - 1]}',
                    style: AppTextStyles.h2.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: AppSizes.sm),

                // Agenda Items View
                Expanded(
                  child: selectedDayEvents.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.event_busy_rounded, size: 48, color: AppColors.textHint.withOpacity(0.5)),
                              const SizedBox(height: AppSizes.sm),
                              Text(
                                'Tidak ada agenda di hari ini.\nTulis kenangan atau buat kencan baru! ✨',
                                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
                          itemCount: selectedDayEvents.length,
                          itemBuilder: (context, index) {
                            final event = selectedDayEvents[index];
                            final isAnniv = event['type'] == 'anniversary';
                            final isDate = event['type'] == 'datenight';

                            return Container(
                              margin: const EdgeInsets.symmetric(vertical: 6),
                              padding: const EdgeInsets.all(AppSizes.md),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                                border: Border.all(
                                  color: isAnniv 
                                      ? AppColors.primary.withOpacity(0.3) 
                                      : isDate 
                                          ? AppColors.secondary.withOpacity(0.3) 
                                          : Colors.grey.withOpacity(0.1),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withOpacity(0.03),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(AppSizes.sm),
                                    decoration: BoxDecoration(
                                      color: isAnniv 
                                          ? AppColors.primary.withOpacity(0.15) 
                                          : isDate 
                                              ? AppColors.secondary.withOpacity(0.15) 
                                              : Colors.grey.withOpacity(0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      isAnniv 
                                          ? Icons.favorite_rounded 
                                          : isDate 
                                              ? Icons.celebration_rounded 
                                              : Icons.notifications_rounded,
                                      color: isAnniv 
                                          ? AppColors.primary 
                                          : isDate 
                                              ? AppColors.secondary 
                                              : Colors.grey,
                                      size: 24,
                                    ),
                                  ),
                                  const SizedBox(width: AppSizes.md),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          event['title'],
                                          style: AppTextStyles.bodyLarge.copyWith(
                                            color: AppColors.textDark,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          event['time'],
                                          style: AppTextStyles.caption.copyWith(color: AppColors.textHint),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Buat Acara Baru belum diaktifkan 🎀'),
              backgroundColor: AppColors.secondary,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
          );
        },
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        child: const Icon(Icons.add_alert_rounded, color: Colors.white, size: 28),
      ),
    );
  }
}
