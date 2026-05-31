import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_sizes.dart';
import '../widgets/cute_background.dart';

class PairCodeScreen extends StatefulWidget {
  const PairCodeScreen({super.key});

  @override
  State<PairCodeScreen> createState() => _PairCodeScreenState();
}

class _PairCodeScreenState extends State<PairCodeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _codeController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  void _verifyConnection() async {
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2)); // Mock verification
    setState(() => _isLoading = false);

    if (mounted) {
      context.go(AppRoutes.home);
    }
  }

  @override
  void dispose() {
    _codeController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text('Hubungkan Akun', style: AppTextStyles.h2.copyWith(color: AppColors.textDark)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textDark),
          onPressed: () => context.pop(),
        ),
      ),
      body: CuteBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.screenPadding),
            child: Column(
              children: [
                const SizedBox(height: AppSizes.md),
                Container(
                  padding: const EdgeInsets.all(AppSizes.xs),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    dividerColor: Colors.transparent,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    labelColor: Colors.white,
                    unselectedLabelColor: AppColors.textHint,
                    labelStyle: AppTextStyles.label.copyWith(fontWeight: FontWeight.bold),
                    splashBorderRadius: BorderRadius.circular(AppSizes.radiusFull),
                    tabs: const [
                      Tab(text: 'Kode', height: 40),
                      Tab(text: 'Link', height: 40),
                      Tab(text: 'QR Code', height: 40),
                    ],
                  ),
                ),
                const SizedBox(height: AppSizes.xl),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildCodeTab(),
                      _buildLinkTab(),
                      _buildQRTab(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCodeTab() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSizes.lg),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(AppSizes.radiusXl),
            ),
            child: Column(
              children: [
                Text('Kode Anda:', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textHint)),
                const SizedBox(height: AppSizes.xs),
                Text(
                  '8294',
                  style: AppTextStyles.counter.copyWith(color: AppColors.primary, letterSpacing: 8),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.xxxl),
          Text(
            'Masukkan kode pasangan:',
            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark),
          ),
          const SizedBox(height: AppSizes.md),
          TextFormField(
            controller: _codeController,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 4,
            style: AppTextStyles.h1.copyWith(letterSpacing: 16, color: AppColors.textDark),
            decoration: InputDecoration(
              counterText: '',
              filled: true,
              fillColor: Colors.white.withOpacity(0.8),
              hintText: '0000',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: AppSizes.xxxl),
          _buildConnectButton(),
        ],
      ),
    );
  }

  Widget _buildLinkTab() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: AppSizes.xxl),
          Icon(Icons.link_rounded, size: 80, color: AppColors.primary.withOpacity(0.5)),
          const SizedBox(height: AppSizes.xl),
          Text(
            'Bagikan link ini ke pasanganmu',
            style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark),
          ),
          const SizedBox(height: AppSizes.md),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.md),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(AppSizes.radiusMd),
              border: Border.all(color: AppColors.primaryLight),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'smartcouple.app/join/8294',
                    style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary),
                  ),
                ),
                Icon(Icons.copy_rounded, color: AppColors.primary),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.xxxl),
          _buildConnectButton(),
        ],
      ),
    );
  }

  Widget _buildQRTab() {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: AppSizes.xl),
          Text(
            'Scan QR ini di HP pasanganmu',
            style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark),
          ),
          const SizedBox(height: AppSizes.lg),
          Container(
            padding: const EdgeInsets.all(AppSizes.lg),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSizes.radiusLg),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: Icon(Icons.qr_code_2_rounded, size: 200, color: AppColors.textDark),
          ),
          const SizedBox(height: AppSizes.xl),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.bgLight,
              foregroundColor: AppColors.primary,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: AppSizes.xl, vertical: AppSizes.md),
              shape: const StadiumBorder(),
            ),
            icon: const Icon(Icons.camera_alt_rounded),
            label: const Text('Buka Kamera untuk Scan'),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Fitur Kamera Scanner segera hadir! ✨')),
              );
            },
          ),
          const SizedBox(height: AppSizes.xl),
          _buildConnectButton(),
        ],
      ),
    );
  }

  Widget _buildConnectButton() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: const StadiumBorder(),
        ),
        onPressed: _isLoading ? null : _verifyConnection,
        child: _isLoading 
            ? const SizedBox(
                height: 20, width: 20,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
            : const Text('Hubungkan Sekarang', style: AppTextStyles.buttonPrimary),
      ),
    );
  }
}
