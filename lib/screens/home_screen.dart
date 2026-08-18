import 'package:flutter/material.dart';
import '../theme/design_system.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onNavTap(int index) {
    if (index == 3) {
      // open profile screen
      Navigator.of(context)
          .push(MaterialPageRoute(builder: (_) => const ProfileScreen()));
      return;
    }
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.7),
        elevation: 0,
        centerTitle: false,
        title: Text('Voyage',
            style: AppTypography.headlineLg(color: AppColors.primary)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: ClipOval(
              child: Image.network(
                'https://lh3.googleusercontent.com/aida-public/AB6AXuDyPS4sxPVi07qS7x-Kf6uCYTNGf0GZZ5PoBzaIggAEX48K5RTmgZ_CrGRmAeexGCpXYsG2E-4kGK21f2DqV0XX5FIXe1lcd3kU0BYI6_tFvogf944Vs575JeKhfBiXOtQWsFaZKHnzERmx9VI47JRS4qciBDcH2s4lV9DDA1IGo6bJr6nE-Wj37e_zChpCjH5gqghXrIj0qvG2otjfH1irhQTCkv5vZzcVvIRdvH50GX00GXKeszEFww',
                width: 40,
                height: 40,
                fit: BoxFit.cover,
              ),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search
              _buildSearch(),
              const SizedBox(height: 16),
              // Chips
              _buildChips(),
              const SizedBox(height: 20),
              // Popular Destinations
              _buildSectionHeader('Popular Destinations',
                  actionLabel: 'See all'),
              const SizedBox(height: 12),
              _buildDestinationCarousel(),
              const SizedBox(height: 20),
              // Recommended
              Text('Recommended for you',
                  style: AppTypography.headlineLg(
                      color: AppColors.onSurfaceVariant)),
              const SizedBox(height: 12),
              _buildRecommendedList(),
              const SizedBox(height: 96),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildSearch() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: 'Where to?',
              filled: true,
              fillColor: AppColors.surface,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: AppColors.surfaceVariant)),
            ),
          ),
        ),
        const SizedBox(width: 12),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          ),
          child: Text('Search',
              style: AppTypography.labelMd(color: AppColors.onPrimary)),
        )
      ],
    );
  }

  Widget _buildChips() {
    final chips = [
      {'icon': Icons.flight, 'label': 'Flights', 'active': true},
      {'icon': Icons.hotel, 'label': 'Hotels', 'active': false},
      {'icon': Icons.directions_run, 'label': 'Activities', 'active': false},
      {'icon': Icons.restaurant, 'label': 'Dining', 'active': false},
    ];

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: chips.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final item = chips[i];
          final active = item['active'] as bool;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: active
                  ? AppColors.primary.withOpacity(0.12)
                  : AppColors.surface,
              borderRadius: BorderRadius.circular(32),
              border: Border.all(
                  color:
                      active ? Colors.transparent : AppColors.surfaceVariant),
            ),
            child: Row(children: [
              Icon(item['icon'] as IconData,
                  color:
                      active ? AppColors.primary : AppColors.onSurfaceVariant),
              const SizedBox(width: 8),
              Text(item['label'] as String,
                  style: AppTypography.labelMd(
                      color: active
                          ? AppColors.primary
                          : AppColors.onSurfaceVariant))
            ]),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title, {String? actionLabel}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTypography.headlineLg()),
        if (actionLabel != null)
          Text(actionLabel,
              style: AppTypography.labelMd(color: AppColors.primary)),
      ],
    );
  }

  Widget _buildDestinationCarousel() {
    final items = [
      {
        'title': 'Santorini',
        'subtitle': 'Greece',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuAEI9THyBRTONhDi51ynEvTE4mXnOEWHoE1h0BJ2AhPv8jXiJ_L-71A9DrsCHpLbrpfN2P5dY8OOffLQjPuBwt_3PW4eUpn96ZFUWEejZsOTiBoA4m1-95d1JdCf447NVf6_t21ZWdbmIvSMxUj86rAp-DJhepzOr-OqUf8lAtBY8Q4MxGDDj4NEFBMl5DA5yxA4Gjd8C-e7yoZ_hGSRF03qOcr9U3NDoTbHXxHIPAp8SgoOH7HrLjCwQ'
      },
      {
        'title': 'Mount Fuji',
        'subtitle': 'Japan',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuA9bPk3zqWdB-ysNqCANA_UUJHSIMie_MUGJaC7y-zncROveTIFtBlqWK6O37KYzRqkRys0fuVfzWZlQ8pnJTLjSXIIp0CbuM9sOBsr-Cp4_3QKw5d2mTqx6Wab1eqqONtfmFszBuLRlVtyZI5tR42MdSyNGqnVqG_ZSBQ5JWL7vh5SVUr_tmNOue_3JEi_wLCGiV8WmjNPcIn5vZ428N1Pj0xDaE0dWajpOtE62x7TJpNQKmrTAmX8LA'
      },
      {
        'title': 'Amalfi Coast',
        'subtitle': 'Italy',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuBQ8FXbJ34_0EPzcoxaW6-VINgpjLXl_EFa-75EgBHKOMxQ4Kq0ROALuclGk16dx0aHq0XJk-8KzffrOUcTyu4CpQ9PyNwqQQnvYuL5CFk0WUwKtiDqxDJyVTCSLet67Qtlp1we024xYWVG3J62_uMwQtX1uUKRypcvJ0gCmhl-0-SmJZaIQVkoqtgzkntFHznxu1tpCqnpabD3PBYLxIaXt8cQqLRwXevns_zukJn6COUpxU6VmLlpLQ'
      },
    ];

    return SizedBox(
      height: 360,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, idx) {
          final it = items[idx];
          return _destinationCard(it['image'] as String, it['title'] as String,
              it['subtitle'] as String);
        },
      ),
    );
  }

  Widget _destinationCard(String image, String title, String subtitle) {
    return Container(
      width: 280,
      height: 360,
      decoration:
          BoxDecoration(borderRadius: BorderRadius.circular(24), boxShadow: [
        BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 4))
      ]),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(image, fit: BoxFit.cover),
            Container(color: Colors.black.withOpacity(0.24)),
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                        color: AppColors.primaryContainer.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(16)),
                    child: Row(children: [
                      Icon(Icons.star, size: 14, color: AppColors.secondary),
                      const SizedBox(width: 6),
                      Text('4.9',
                          style: AppTypography.labelMd(color: Colors.white))
                    ]),
                  ),
                  const SizedBox(height: 8),
                  Text(title,
                      style:
                          AppTypography.headlineLgMobile(color: Colors.white)),
                  Text(subtitle,
                      style: AppTypography.bodyMd(
                          color: Colors.white.withOpacity(0.9))),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendedList() {
    final items = [
      {
        'title': 'Le Grand Paris',
        'meta': 'Hotel • Paris, France',
        'price': '\$250',
        'rating': '4.7 (120 reviews)',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuCgCSLm1vYqOKiMzOX0HEK6zzBCFtjg-rr-FQLxxFhEJZV1sj2uWrc3m8-NXI71HAXtHXjYtiIVD2VnVOFeR5-QJRbHMYI6nAlNpozVrCsWIyFkyYQvTI-iLhwCIo5PEfqIGdb4_eXQlmCMGmSN67K7pJJwo3cItMyU1UN_MEqvi34WIh3UmuJpT3ZBh4bZkL-HbsnnXsUyIcZ_BCOIXwK41Blpfn_ycIxi5WZeJgOzn08mxxj_-bRN-w'
      },
      {
        'title': 'Jungle Trek',
        'meta': 'Activity • Costa Rica',
        'price': '\$45',
        'rating': '4.9 (85 reviews)',
        'image':
            'https://lh3.googleusercontent.com/aida-public/AB6AXuCXgCrPZxlO3D_faLKsQY9xKc3I_bDTr7lJ7d2tNzmjX87HxrbMNRHML-s79y4GIRlv7DTKACeujfkei64MAms4a47_D8GIYI7W-or-WZHvMlmddmmDgeWbjqsaY2ELO16kbMH34W44MUp5KZmExCJlKdQ-Zh7nAHzzN6MOorRGn2vyaBvKOJzbeEF7E2KYPkUhaUhF7qaNjNFa3dEFvlWbhcA6sVZAsYhXSQ18EItiATW1m1Q61k9Ffw'
      },
    ];

    return Column(
      children: items
          .map((it) => Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: _recommendedCard(
                    it['image'] as String,
                    it['title'] as String,
                    it['meta'] as String,
                    it['rating'] as String,
                    it['price'] as String),
              ))
          .toList(),
    );
  }

  Widget _recommendedCard(
      String image, String title, String meta, String rating, String price) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 20,
                offset: const Offset(0, 4))
          ]),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(image,
                  width: 96, height: 96, fit: BoxFit.cover)),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(title, style: AppTypography.labelMd()),
                Text(meta,
                    style: AppTypography.bodyMd(
                        color: AppColors.onSurfaceVariant)),
                const SizedBox(height: 8),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(children: [
                        Icon(Icons.star, size: 14, color: AppColors.secondary),
                        const SizedBox(width: 6),
                        Text(rating,
                            style: AppTypography.bodyMd(
                                color: AppColors.onSurfaceVariant))
                      ]),
                      Text(price,
                          style:
                              AppTypography.labelMd(color: AppColors.primary))
                    ])
              ])),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomAppBar(
      color: Colors.white.withOpacity(0.85),
      elevation: 8,
      shape: const CircularNotchedRectangle(),
      notchMargin: 6,
      child: SizedBox(
        height: 72,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _navItem(Icons.home, 'Home', 0),
            _navItem(Icons.explore, 'Explore', 1),
            const SizedBox(width: 48),
            _navItem(Icons.confirmation_num, 'Bookings', 2),
            _navItem(Icons.person, 'Profile', 3),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int idx) {
    final active = idx == _selectedIndex;
    return GestureDetector(
      onTap: () => _onNavTap(idx),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon,
              color: active ? AppColors.primary : AppColors.onSurfaceVariant),
          const SizedBox(height: 4),
          Text(label,
              style: AppTypography.labelMd(
                  color:
                      active ? AppColors.primary : AppColors.onSurfaceVariant))
        ],
      ),
    );
  }
}
