import 'package:flutter/material.dart';
import '../theme/design_system.dart';
import 'login_screen.dart';

class OnboardingTwo extends StatelessWidget {
  const OnboardingTwo({super.key});

  static const String _bgUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuDzrMjT1KNDSWHqb1OILwxDbxhQoj0T-_pzlrNU1daOMnu1dAbZmLrlwNf5c7MoH1wcDQWT5wm00XzdI4maSr7v19OQi66ztXkoCqEkSPQ8N49p2JEKB6K_CWMCyk72OoxWyzCt3GVdK8soqQUoOAK_wriX5zxp2uDkTLScqMvLXEEep2KXka-OTw7o4gnrzARQ0oCBpGtV0XLRIW9CXzlux8ryOZh0W2IkMu2qZq0WAGTCqb0afGJaIQ';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 6,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(_bgUrl, fit: BoxFit.cover),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.06)
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 16,
                      right: 16,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(9999),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: Icon(Icons.flight_takeoff,
                            color: AppColors.primary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20.0, vertical: 20.0),
                child: Column(
                  children: [
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                                color: AppColors.surfaceVariant,
                                borderRadius: BorderRadius.circular(8))),
                        const SizedBox(width: 8),
                        Container(
                            width: 40,
                            height: 8,
                            decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(8))),
                        const SizedBox(width: 8),
                        Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                                color: AppColors.surfaceVariant,
                                borderRadius: BorderRadius.circular(8))),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text('Reserva fácil',
                        style: AppTypography.headlineLgMobile(
                            color: AppColors.primary)),
                    const SizedBox(height: 12),
                    Text(
                      'Encuentra y reserva tu próximo destino en segundos. Una experiencia de viaje sin complicaciones, de principio a fin.',
                      textAlign: TextAlign.center,
                      style: AppTypography.bodyLg(
                          color: AppColors.onSurfaceVariant),
                    ),
                    const Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                    builder: (_) => const LoginScreen()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24)),
                          ),
                          child: Text('Siguiente',
                              style: AppTypography.labelMd(
                                  color: AppColors.onPrimary)),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                    builder: (_) => const LoginScreen()));
                          },
                          child: Text('Saltar',
                              style: AppTypography.labelMd(
                                  color: AppColors.primary)),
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
    );
  }
}
