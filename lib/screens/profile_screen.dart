import 'package:flutter/material.dart';
import '../theme/design_system.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.7),
        elevation: 0,
        title: Text('Profile',
            style: AppTypography.headlineLg(color: AppColors.primary)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            children: [
              // Avatar
              Container(
                margin: const EdgeInsets.only(top: 8, bottom: 16),
                child: Column(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 20,
                              offset: const Offset(0, 4))
                        ],
                        border: Border.all(color: AppColors.surface, width: 4),
                      ),
                      child: ClipOval(
                        child: Image.network(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuAnvPcVpSMSU7nk7pfM-Sbt5bU7AvkLxJcvmPMGyLBCSvnpyYwgexh0D4wu4hUIlCDY3yPAYbknbvh9Ksm7BKlCefnUMb2z_Xl16Z8fWiny56DjigLa-atSz5E7GqwAteNWLi0DzhYiRV2cxFdiVeE0eIVrDVFjpKhHDvRevjQ2ADRsil9akNUJNQRm0iofV7TvM9OZZfACcZr166WnZS8TX5OKMxpr80uP9Asdiafm6itIcwnaSs4TcA',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('Alex Rivera', style: AppTypography.headlineLg()),
                    const SizedBox(height: 6),
                    Text('Adventurer & Explorer',
                        style: AppTypography.bodyMd(
                            color: AppColors.onSurfaceVariant)),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 12)),
                      child: Text('Edit Profile',
                          style: AppTypography.labelMd(
                              color: AppColors.onPrimary)),
                    )
                  ],
                ),
              ),

              // Stats
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _statCard('12', 'Trips\nCompleted'),
                  _statCard('48', 'Wishlist\nItems'),
                  _statCard('24', 'Reviews\nWritten'),
                ],
              ),
              const SizedBox(height: 20),

              // Menu
              Container(
                decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.04),
                          blurRadius: 20,
                          offset: const Offset(0, 4))
                    ]),
                child: Column(
                  children: [
                    _menuItem(context, Icons.book_online, 'My Bookings'),
                    _menuDivider(),
                    _menuItem(context, Icons.credit_card, 'Payment Methods'),
                    _menuDivider(),
                    _menuItem(context, Icons.settings, 'Settings'),
                    _menuDivider(),
                    _menuItem(context, Icons.logout, 'Logout',
                        isDestructive: true),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
            color: AppColors.surface, borderRadius: BorderRadius.circular(16)),
        child: Column(
          children: [
            Text(value,
                style: AppTypography.headlineLg(color: AppColors.primary)),
            const SizedBox(height: 6),
            Text(label,
                textAlign: TextAlign.center,
                style: AppTypography.bodyMd(color: AppColors.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }

  Widget _menuDivider() =>
      Container(height: 1, color: AppColors.surfaceVariant);

  Widget _menuItem(BuildContext context, IconData icon, String label,
      {bool isDestructive = false}) {
    final iconBg = isDestructive
        ? Colors.red.withOpacity(0.12)
        : AppColors.primary.withOpacity(0.08);
    final iconColor = isDestructive ? Colors.red : AppColors.primary;
    final textColor = isDestructive ? Colors.red : AppColors.onSurfaceVariant;

    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16),
        child: Row(
          children: [
            Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                    color: iconBg, borderRadius: BorderRadius.circular(12)),
                child: Icon(icon, color: iconColor)),
            const SizedBox(width: 12),
            Expanded(
                child:
                    Text(label, style: AppTypography.bodyMd(color: textColor))),
            Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant)
          ],
        ),
      ),
    );
  }
}
