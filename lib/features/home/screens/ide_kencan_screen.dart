import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/widgets/cute_background.dart';

class IdeKencanScreen extends StatefulWidget {
  const IdeKencanScreen({super.key});

  @override
  State<IdeKencanScreen> createState() => _IdeKencanScreenState();
}

class _IdeKencanScreenState extends State<IdeKencanScreen> {
  String _selectedCategory = 'Semua';
  final List<String> _categories = ['Semua', 'Indoor', 'Outdoor', 'Makan', 'Romantis', 'Hemat'];

  final List<Map<String, dynamic>> _dateIdeas = [
    {
      'title': 'Piknik Estetik di Taman',
      'emoji': '🧺',
      'category': 'Outdoor',
      'cost': '💸',
      'difficulty': 'Mudah',
      'desc': 'Bawa tikar motif kotak-kotak, buah segar, camilan buatan sendiri, dan playlist akustik favorit kalian ke taman kota terdekat.',
    },
    {
      'title': 'Masak Bareng ala Chef Bintang Lima',
      'emoji': '🍳',
      'category': 'Indoor',
      'cost': '💸💸',
      'difficulty': 'Sedang',
      'desc': 'Pilih resep pasta baru yang belum pernah dicoba, belanja bahan bersama, lalu masak sambil memutar lagu jazz romantis.',
    },
    {
      'title': 'Berburu Sunrise / Sunset',
      'emoji': '🌅',
      'category': 'Outdoor',
      'cost': '💸',
      'difficulty': 'Sedang',
      'desc': 'Cari bukit atau spot pantai terdekat, siapkan kopi hangat di dalam termos, dan nikmati momen keemasan berdua.',
    },
    {
      'title': 'Movie Marathon & Bangun Kastil Selimut',
      'emoji': '🍿',
      'category': 'Indoor',
      'cost': '💸',
      'difficulty': 'Mudah',
      'desc': 'Susun bantal dan selimut tebal di ruang tamu, siapkan popcorn hangat, lalu tonton film trilogi favorit kalian.',
    },
    {
      'title': 'Dinner Romantis dengan Lilin di Rumah',
      'emoji': '🕯️',
      'category': 'Romantis',
      'cost': '💸💸',
      'difficulty': 'Sedang',
      'desc': 'Hias meja makan dengan bunga segar, redupkan lampu, pasang lilin aroma terapi, dan berpakaian rapi seolah pergi ke restoran mewah.',
    },
    {
      'title': 'Museum Date & Foto Estetik',
      'emoji': '🏛️',
      'category': 'Hemat',
      'cost': '💸',
      'difficulty': 'Mudah',
      'desc': 'Kunjungi galeri seni atau museum sejarah lokal terdekat. Ambil foto candid pasangan dengan latar belakang karya seni yang indah.',
    },
  ];

  int _currentIndex = 0;
  Offset _dragOffset = Offset.zero;
  double _rotation = 0.0;

  List<Map<String, dynamic>> get _filteredIdeas {
    if (_selectedCategory == 'Semua') return _dateIdeas;
    return _dateIdeas.where((idea) => idea['category'] == _selectedCategory).toList();
  }

  void _swipe(bool like) {
    setState(() {
      _dragOffset = Offset(like ? 500.0 : -500.0, 50.0);
      _rotation = like ? 0.5 : -0.5;
    });

    Future.delayed(const Duration(milliseconds: 200), () {
      if (!mounted) return;
      setState(() {
        _currentIndex = (_currentIndex + 1) % _filteredIdeas.length;
        _dragOffset = Offset.zero;
        _rotation = 0.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final ideas = _filteredIdeas;
    final currentIdea = ideas.isNotEmpty ? ideas[_currentIndex % ideas.length] : null;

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
                        '💡 Ide Kencan',
                        style: AppTextStyles.h1.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
                      ),
                      const Spacer(),
                      const SizedBox(width: 48), // Balancing width
                    ],
                  ),
                ),

                // Category List
                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      final isSelected = _selectedCategory == cat;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedCategory = cat;
                            _currentIndex = 0;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(right: AppSizes.sm, bottom: 8, top: 4),
                          padding: const EdgeInsets.symmetric(horizontal: AppSizes.md),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.accentWarm : Colors.white.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                            boxShadow: [
                              BoxShadow(
                                color: isSelected 
                                    ? AppColors.accentWarm.withOpacity(0.3) 
                                    : AppColors.primary.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            cat,
                            style: AppTextStyles.label.copyWith(
                              color: isSelected ? Colors.white : AppColors.textDark,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: AppSizes.lg),

                // Swipeable Card Area
                Expanded(
                  child: currentIdea == null
                      ? Center(
                          child: Text(
                            'Tidak ada ide kencan di kategori ini 🥺',
                            style: AppTextStyles.h3.copyWith(color: AppColors.textHint),
                          ),
                        )
                      : Center(
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: AppSizes.xl),
                            height: 380,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                // Background Card for Depth
                                Transform.translate(
                                  offset: const Offset(0, 15),
                                  child: Transform.scale(
                                    scale: 0.92,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.6),
                                        borderRadius: BorderRadius.circular(AppSizes.xxl),
                                      ),
                                    ),
                                  ),
                                ),
                                // Main Tinder Card
                                GestureDetector(
                                  onPanUpdate: (details) {
                                    setState(() {
                                      _dragOffset += details.delta;
                                      _rotation = _dragOffset.dx / 300;
                                    });
                                  },
                                  onPanEnd: (details) {
                                    if (_dragOffset.dx > 100) {
                                      _swipe(true);
                                    } else if (_dragOffset.dx < -100) {
                                      _swipe(false);
                                    } else {
                                      setState(() {
                                        _dragOffset = Offset.zero;
                                        _rotation = 0.0;
                                      });
                                    }
                                  },
                                  child: Transform.translate(
                                    offset: _dragOffset,
                                    child: Transform.rotate(
                                      angle: _rotation,
                                      child: _buildIdeaCard(currentIdea),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                ),

                const SizedBox(height: AppSizes.lg),

                // Bottom Actions Buttons
                if (currentIdea != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSizes.xl, vertical: AppSizes.xl),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildRoundButton(
                          icon: Icons.close_rounded,
                          color: AppColors.error,
                          onTap: () => _swipe(false),
                        ),
                        _buildPlanButton(currentIdea),
                        _buildRoundButton(
                          icon: Icons.favorite_rounded,
                          color: AppColors.primary,
                          onTap: () => _swipe(true),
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

  Widget _buildIdeaCard(Map<String, dynamic> idea) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSizes.xxl),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(color: AppColors.primaryLight.withOpacity(0.3), width: 1.5),
      ),
      padding: const EdgeInsets.all(AppSizes.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.xs),
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withOpacity(0.2),
                borderRadius: BorderRadius.circular(AppSizes.radiusLg),
              ),
              child: Text(
                idea['category'],
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSizes.sm),
          Center(
            child: Text(
              idea['emoji'],
              style: const TextStyle(fontSize: 70),
            ),
          ),
          const SizedBox(height: AppSizes.md),
          Text(
            idea['title'],
            style: AppTextStyles.h2.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSizes.sm),
          Expanded(
            child: Text(
              idea['desc'],
              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint),
              textAlign: TextAlign.center,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Divider(height: 30, color: Color(0xFFF1F1F1)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildMetaInfo('Biaya', idea['cost']),
              _buildMetaInfo('Tingkat', idea['difficulty']),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetaInfo(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: AppTextStyles.caption.copyWith(color: AppColors.textHint),
        ),
        const SizedBox(height: AppSizes.xs),
        Text(
          value,
          style: AppTextStyles.label.copyWith(color: AppColors.textDark, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildRoundButton({required IconData icon, required Color color, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        width: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.2),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Icon(icon, color: color, size: 28),
      ),
    );
  }

  Widget _buildPlanButton(Map<String, dynamic> idea) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Rencana "${idea['title']}" ditambahkan ke Agenda! 📅✨',
              style: AppTextStyles.bodyMedium.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            backgroundColor: AppColors.accentWarm,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.lg, vertical: 14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.accentWarm, Color(0xFFFF9F43)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppSizes.xxl),
          boxShadow: [
            BoxShadow(
              color: AppColors.accentWarm.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.rocket_launch_rounded, color: Colors.white, size: 20),
            const SizedBox(width: AppSizes.xs),
            Text(
              'Jadikan Rencana',
              style: AppTextStyles.buttonPrimary.copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
