import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:ui_ecommerce/pages/account_page.dart';
import 'package:ui_ecommerce/pages/cart_page.dart';
import 'package:ui_ecommerce/services/dummy_data.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';
import 'package:ui_ecommerce/ui/widget/CategoriesWidget.dart';
import 'package:ui_ecommerce/ui/widget/ItemWidget.dart';
import 'package:ui_ecommerce/ui/widget/HomeAppBar.dart';
import 'package:ui_ecommerce/ui/widget/FlashSaleWidget.dart';
import 'package:ui_ecommerce/ui/widget/promo_banner.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) => setState(() => _currentIndex = index),
        children: const [HomePageContent(), CartPage(), AccountPage()],
        physics: const NeverScrollableScrollPhysics(),
      ),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        height: 68,
        color: AppTheme.primary,
        items: const [
          Icon(Icons.home, size: 28, color: Colors.white),
          Icon(Icons.shopping_bag_outlined, size: 28, color: Colors.white),
          Icon(Icons.person_outline, size: 28, color: Colors.white),
        ],
        index: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          _pageController.jumpToPage(index);
        },
      ),
    );
  }
}

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return ListView(
      children: [
        const HomeAppBar(),
        SizedBox(height: AppTheme.space4),
        // Hero Banner
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppTheme.space4),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppTheme.radiusLg),
            child: Container(
              height: screenWidth * 0.42,
              decoration: BoxDecoration(
                gradient: AppTheme.heroGradient,
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -20,
                    bottom: -20,
                    child: Container(
                      width: 160,
                      height: 160,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 30,
                    bottom: 10,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(screenWidth * 0.08),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.warning,
                            borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                          ),
                          child: const Text(
                            '🔥 FLASH SALE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Diskon Hingga',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        const Text(
                          '70% OFF',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                            boxShadow: AppTheme.shadow2,
                          ),
                          child: const Text(
                            'Belanja Sekarang →',
                            style: TextStyle(
                              color: AppTheme.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: AppTheme.space5),
        // Categories
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: AppTheme.space4),
          child: _SectionHeader(title: 'Kategori', subtitle: 'Temukan produk favoritmu'),
        ),
        SizedBox(height: AppTheme.space2),
        const CategoriesWidget(),
        SizedBox(height: AppTheme.space5),
        // Flash Sale
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: AppTheme.space4),
          child: FlashSaleWidget(),
        ),
        SizedBox(height: AppTheme.space5),
        // Promo Banner
        const PromoBanner(),
        SizedBox(height: AppTheme.space5),
        // Product Grid
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: AppTheme.space4),
          child: _SectionHeader(title: 'Produk Terlaris', subtitle: 'Paling banyak dibeli minggu ini'),
        ),
        SizedBox(height: AppTheme.space2),
        const ItemWidget(),
        SizedBox(height: AppTheme.space6),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeader({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.onSurface,
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.onSurfaceMuted,
              ),
            ),
          ],
        ),
        TextButton(
          onPressed: () {},
          child: const Text('Lihat Semua', style: TextStyle(color: AppTheme.primary, fontSize: 13)),
        ),
      ],
    );
  }
}
