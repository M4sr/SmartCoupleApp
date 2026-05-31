import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/widgets/cute_background.dart';

class TugasBersamaScreen extends StatefulWidget {
  const TugasBersamaScreen({super.key});

  @override
  State<TugasBersamaScreen> createState() => _TugasBersamaScreenState();
}

class _TugasBersamaScreenState extends State<TugasBersamaScreen> {
  final List<Map<String, dynamic>> _tasks = [
    {'id': 1, 'title': 'Beli kado ultah Mama', 'assignedTo': 'Mas R', 'done': false, 'icon': '🎁'},
    {'id': 2, 'title': 'Reservasi kafe malam minggu', 'assignedTo': 'Pasangan', 'done': true, 'icon': '☕'},
    {'id': 3, 'title': 'Cuci foto liburan kemarin', 'assignedTo': 'Bersama', 'done': false, 'icon': '📸'},
    {'id': 4, 'title': 'Beli tiket nonton bioskop', 'assignedTo': 'Mas R', 'done': false, 'icon': '🎬'},
    {'id': 5, 'title': 'Siapkan playlist lagu kencan', 'assignedTo': 'Pasangan', 'done': true, 'icon': '🎵'},
  ];

  final TextEditingController _taskController = TextEditingController();
  String _assignedTo = 'Bersama';

  double get _completionProgress {
    if (_tasks.isEmpty) return 0.0;
    final doneCount = _tasks.where((task) => task['done'] == true).length;
    return doneCount / _tasks.length;
  }

  void _addNewTask() {
    if (_taskController.text.trim().isEmpty) return;
    setState(() {
      _tasks.add({
        'id': DateTime.now().millisecondsSinceEpoch,
        'title': _taskController.text.trim(),
        'assignedTo': _assignedTo,
        'done': false,
        'icon': '📌',
      });
      _taskController.clear();
      _assignedTo = 'Bersama';
    });
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Tugas bersama berhasil ditambahkan! 🌸'),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  void _showAddTaskSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(AppSizes.xxl)),
                ),
                padding: const EdgeInsets.all(AppSizes.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: Container(
                        width: 50,
                        height: 5,
                        decoration: BoxDecoration(
                          color: AppColors.textHint.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSizes.lg),
                    Text(
                      '➕ Tambah Tugas Baru',
                      style: AppTextStyles.h2.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSizes.md),
                    TextField(
                      controller: _taskController,
                      style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark),
                      decoration: InputDecoration(
                        hintText: 'Tulis nama tugas di sini...',
                        hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                        filled: true,
                        fillColor: AppColors.bgLight,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.md),
                      ),
                    ),
                    const SizedBox(height: AppSizes.md),
                    Text(
                      'Ditugaskan Kepada:',
                      style: AppTextStyles.label.copyWith(color: AppColors.textDark),
                    ),
                    const SizedBox(height: AppSizes.sm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: ['Mas R', 'Pasangan', 'Bersama'].map((role) {
                        final isSel = _assignedTo == role;
                        return ChoiceChip(
                          label: Text(role),
                          selected: isSel,
                          onSelected: (selected) {
                            setSheetState(() {
                              _assignedTo = role;
                            });
                            setState(() {
                              _assignedTo = role;
                            });
                          },
                          selectedColor: AppColors.primaryLight,
                          backgroundColor: AppColors.bgLight,
                          labelStyle: TextStyle(
                            color: isSel ? Colors.white : AppColors.textDark,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: AppSizes.lg),
                    ElevatedButton(
                      onPressed: _addNewTask,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusXl)),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: Text(
                        'Simpan Tugas',
                        style: AppTextStyles.buttonPrimary.copyWith(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
                        '✅ Tugas Bersama',
                        style: AppTextStyles.h1.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),

                // Progress Card
                Container(
                  margin: const EdgeInsets.all(AppSizes.md),
                  padding: const EdgeInsets.all(AppSizes.lg),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppSizes.radiusXl),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.info.withOpacity(0.1),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                    border: Border.all(color: AppColors.info.withOpacity(0.2)),
                  ),
                  child: Row(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            height: 65,
                            width: 65,
                            child: CircularProgressIndicator(
                              value: _completionProgress,
                              strokeWidth: 8,
                              backgroundColor: AppColors.info.withOpacity(0.15),
                              color: AppColors.info,
                            ),
                          ),
                          Text(
                            '${(_completionProgress * 100).toInt()}%',
                            style: AppTextStyles.h3.copyWith(color: AppColors.info, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(width: AppSizes.lg),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Target Kita Hari Ini! 🎯',
                              style: AppTextStyles.h3.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: AppSizes.xs),
                            Text(
                              'Selesaikan tugas bersama pasangan agar rencana kencan lancar jaya!',
                              style: AppTextStyles.bodySmall.copyWith(color: AppColors.textHint),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Tasks List Title
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg, vertical: AppSizes.xs),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Daftar Tugas',
                        style: AppTextStyles.h2.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${_tasks.length} Total',
                        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
                      ),
                    ],
                  ),
                ),

                // Tasks List view
                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
                    itemCount: _tasks.length,
                    itemBuilder: (context, index) {
                      final task = _tasks[index];
                      final isDone = task['done'] == true;

                      return Dismissible(
                        key: ValueKey(task['id']),
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: AppSizes.lg),
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.error.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                          ),
                          child: const Icon(Icons.delete_sweep_rounded, color: Colors.white, size: 28),
                        ),
                        direction: DismissDirection.endToStart,
                        onDismissed: (direction) {
                          setState(() {
                            _tasks.removeAt(index);
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Tugas berhasil dihapus 🗑️'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.all(AppSizes.md),
                          decoration: BoxDecoration(
                            color: isDone ? Colors.white.withOpacity(0.5) : Colors.white,
                            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                            border: Border.all(
                              color: isDone ? Colors.transparent : AppColors.info.withOpacity(0.15),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: isDone ? Colors.transparent : AppColors.primary.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              Text(
                                task['icon'],
                                style: const TextStyle(fontSize: 24),
                              ),
                              const SizedBox(width: AppSizes.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      task['title'],
                                      style: AppTextStyles.bodyLarge.copyWith(
                                        color: isDone ? AppColors.textHint : AppColors.textDark,
                                        decoration: isDone ? TextDecoration.lineThrough : null,
                                        fontWeight: isDone ? FontWeight.normal : FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: _getRoleColor(task['assignedTo']).withOpacity(0.15),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        task['assignedTo'] == 'Bersama' 
                                            ? '👩‍❤️‍👨 Bersama' 
                                            : task['assignedTo'] == 'Mas R' 
                                                ? '👦 Mas R' 
                                                : '👧 Pasangan',
                                        style: AppTextStyles.caption.copyWith(
                                          color: _getRoleColor(task['assignedTo']),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    task['done'] = !isDone;
                                  });
                                  if (task['done']) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Hore! "${task['title']}" selesai! 🎉💖'),
                                        duration: const Duration(seconds: 1),
                                        backgroundColor: AppColors.success,
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                      ),
                                    );
                                  }
                                },
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  height: 28,
                                  width: 28,
                                  decoration: BoxDecoration(
                                    color: isDone ? AppColors.success : Colors.transparent,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isDone ? AppColors.success : AppColors.textHint.withOpacity(0.5),
                                      width: 2,
                                    ),
                                  ),
                                  child: isDone
                                      ? const Icon(Icons.check_rounded, color: Colors.white, size: 18)
                                      : null,
                                ),
                              ),
                            ],
                          ),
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
        onPressed: _showAddTaskSheet,
        backgroundColor: AppColors.info,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        child: const Icon(Icons.add_rounded, color: Colors.white, size: 30),
      ),
    );
  }

  Color _getRoleColor(String role) {
    if (role == 'Mas R') return AppColors.primary;
    if (role == 'Pasangan') return AppColors.secondary;
    return AppColors.info;
  }
}
