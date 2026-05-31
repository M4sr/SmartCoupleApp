import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import '../widgets/cute_background.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../shared/providers/auth_provider.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isGoogleLoading = false;

  void _doRegister() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua kolom harus diisi')),
      );
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password tidak cocok')),
      );
      return;
    }

    await ref.read(authNotifierProvider.notifier).register(email, password);

    final authState = ref.read(authNotifierProvider);
    if (!authState.hasError) {
      if (mounted) {
        context.push(AppRoutes.selectRole);
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${authState.error}')),
        );
      }
    }
  }

  void _doGoogleSignIn() async {
    setState(() {
      _isGoogleLoading = true;
    });

    await ref.read(authNotifierProvider.notifier).signInWithGoogle();
    
    final authState = ref.read(authNotifierProvider);

    if (mounted) {
      setState(() {
        _isGoogleLoading = false;
      });
    }

    if (!authState.hasError) {
      if (mounted) {
        context.push(AppRoutes.selectRole);
      }
    } else {
      if (mounted) {
        final errorMsg = authState.error.toString();
        if (errorMsg.contains('canceled') || errorMsg.contains('12501')) {
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${authState.error}')),
        );
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authNotifierProvider);
    final isLoading = authState.isLoading;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: CuteBackground(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  color: AppColors.textDark,
                  onPressed: () => context.pop(),
                ),
              ),
              const SizedBox(height: AppSizes.sm),
              // Lottie Animation instead of heart icon
              Center(
                child: Lottie.network(
                  'https://lottie.host/4d617f97-bdad-4618-bfad-fc26a564130d/OxFz2zqWtf.json',
                  height: 220,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.favorite_rounded,
                      size: 60,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -20),
                child: Column(
                  children: [
                    Text(
                      'Buat Akun Baru',
                      style: AppTextStyles.displayMedium.copyWith(color: AppColors.textDark),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSizes.sm),
                    Text(
                      'Mulailah perjalanan cintamu dengan membuat akun',
                      style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark.withOpacity(0.8)),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSizes.lg),
              
              TextFormField(
                controller: _emailController,
                style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark),
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined, color: AppColors.textDark.withOpacity(0.5)),
                ),
              ),
              const SizedBox(height: AppSizes.md),
              
              TextFormField(
                controller: _passwordController,
                obscureText: _obscurePassword,
                style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark),
                decoration: InputDecoration(
                  hintText: 'Password',
                  prefixIcon: Icon(Icons.lock_outline_rounded, color: AppColors.textDark.withOpacity(0.5)),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: AppColors.textDark.withOpacity(0.5),
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.md),

              TextFormField(
                controller: _confirmPasswordController,
                obscureText: _obscureConfirmPassword,
                style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textDark),
                decoration: InputDecoration(
                  hintText: 'Konfirmasi Password',
                  prefixIcon: Icon(Icons.lock_outline_rounded, color: AppColors.textDark.withOpacity(0.5)),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirmPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: AppColors.textDark.withOpacity(0.5),
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureConfirmPassword = !_obscureConfirmPassword;
                      });
                    },
                  ),
                ),
              ),
              
              const SizedBox(height: AppSizes.xxl),
              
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
                  onPressed: isLoading ? null : _doRegister,
                  child: (isLoading && !_isGoogleLoading) 
                      ? const SizedBox(
                          height: 20, width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Text('Daftar', style: AppTextStyles.buttonPrimary),
                ),
              ),
              
              const SizedBox(height: AppSizes.xl),
              Row(
                children: [
                  Expanded(child: Divider(color: AppColors.primaryLight.withOpacity(0.5))),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('Atau daftar dengan', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textDark.withOpacity(0.7))),
                  ),
                  Expanded(child: Divider(color: AppColors.primaryLight.withOpacity(0.5))),
                ],
              ),
              const SizedBox(height: AppSizes.xl),
              
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppColors.primaryLight.withOpacity(0.5), width: 1),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const StadiumBorder(),
                  backgroundColor: Colors.white.withOpacity(0.8),
                ),
                onPressed: isLoading ? null : _doGoogleSignIn,
                child: _isGoogleLoading
                    ? const SizedBox(
                        height: 20, width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.network('https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/120px-Google_%22G%22_logo.svg.png', height: 24),
                          const SizedBox(width: AppSizes.sm),
                          const Text('Google', style: AppTextStyles.buttonSecondary),
                        ],
                      ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
