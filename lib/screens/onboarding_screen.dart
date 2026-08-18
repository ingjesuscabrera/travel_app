import 'package:flutter/material.dart';
import '../theme/design_system.dart';
import 'onboarding_two.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const String _bgUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuCxFS-iol1lpTaxCk6oahjmLzhEy9gefzw3Zo1klfKX65X_m0nApZ1bQPAGudmD1CIPCWE2FoY0abtA8BupmzM_A4cLet1866o8cuwj7lsCGBi3Ajsf73KpFpxv9EypXUcXTEU2FCYtKSVLVrcYHTmC0XYgQH77pNCpTDsUa8nFd2-WGfJpS2Lt5scGn0DF94QqBevPSNwVVQZ7Et31sjAbExz92peAV8e1t8K4XB9JYMOsN66_5Vg4gQ';

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(_bgUrl),
                  fit: BoxFit.cover,
                ),
              ),
              child: const SizedBox.expand(),
            ),
          ),
          // Gradient overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.6),
                    Colors.black.withOpacity(0.2),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          // Content
          SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  // Progress indicators
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                                color: const Color(0xFF005D90),
                                borderRadius: BorderRadius.circular(8))),
                        const SizedBox(width: 8),
                        Container(
                            width: 8,
                            height: 4,
                            decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.6),
                                borderRadius: BorderRadius.circular(8))),
                        const SizedBox(width: 6),
                        Container(
                            width: 8,
                            height: 4,
                            decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.6),
                                borderRadius: BorderRadius.circular(8))),
                      ],
                    ),
                  ),
                  const Spacer(),
                  // Headline and description
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Explora el mundo',
                      style: size.width < 600
                          ? AppTypography.headlineLgMobile(color: Colors.white)
                          : AppTypography.headlineLg(color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Text(
                        'Descubre destinos increíbles, planifica viajes inolvidables y crea recuerdos que durarán toda la vida.',
                        style: AppTypography.bodyMd(
                            color: Colors.white.withOpacity(0.95)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Actions row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                  builder: (_) => const LoginScreen()));
                        },
                        child: Text(
                          'Omitir',
                          style: AppTypography.bodyMd(
                              color: Colors.white.withOpacity(0.85)),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) => const OnboardingTwo()));
                        },
                        icon: const Icon(Icons.arrow_forward, size: 20),
                        label: Text(
                          'Siguiente',
                          style:
                              AppTypography.labelMd(color: AppColors.onPrimary),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 22, vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppRadii.lg)),
                          elevation: 6,
                          shadowColor: Colors.black.withOpacity(0.15),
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
    );
  }
}
