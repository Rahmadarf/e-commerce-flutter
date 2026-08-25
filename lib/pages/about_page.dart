import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppTheme.surfaceWhite,
        foregroundColor: AppTheme.onSurface,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: AppTheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: const Icon(Icons.arrow_back, color: AppTheme.primary, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'About Us',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppTheme.space4),
          child: Column(
            children: [
              // Logo
              Center(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: AppTheme.heroGradient,
                    borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                    boxShadow: AppTheme.shadow2,
                  ),
                  child: const Icon(
                    Icons.shopping_bag_outlined,
                    color: Colors.white,
                    size: 56,
                  ),
                ),
              ),
              SizedBox(height: AppTheme.space4),
              const Text(
                'ShopEase',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.onSurface,
                ),
              ),
              SizedBox(height: AppTheme.space1),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                ),
                child: const Text(
                  'Version 1.0.0',
                  style: TextStyle(fontSize: 12, color: AppTheme.primary),
                ),
              ),
              SizedBox(height: AppTheme.space5),
              const Text(
                'Your one-stop destination for everything you need. Shop with confidence and enjoy a seamless experience from browsing to delivery.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: AppTheme.onSurfaceMuted),
              ),
              SizedBox(height: AppTheme.space6),
              // Links section title
              const Padding(
                padding: EdgeInsets.only(left: 4),
                child: Text(
                  'Legal & Information',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.onSurface,
                  ),
                ),
              ),
              SizedBox(height: AppTheme.space3),
              _buildLinkCard(
                icon: Icons.description_outlined,
                title: 'Terms of Service',
                subtitle: 'Our terms and conditions',
                onTap: () {},
              ),
              SizedBox(height: AppTheme.space3),
              _buildLinkCard(
                icon: Icons.shield_outlined,
                title: 'Privacy Policy',
                subtitle: 'How we handle your data',
                onTap: () {
                  Navigator.pushNamed(context, 'PrivacyPage');
                },
              ),
              SizedBox(height: AppTheme.space3),
              _buildLinkCard(
                icon: Icons.gavel_outlined,
                title: 'Licenses',
                subtitle: 'Open source licenses used',
                onTap: () {},
              ),
              SizedBox(height: AppTheme.space6),
              // Made with love
              const Text(
                'Made with love in Indonesia',
                style: TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted),
              ),
              SizedBox(height: AppTheme.space3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLinkCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppTheme.radiusLg),
      child: Container(
        padding: EdgeInsets.all(AppTheme.space4),
        decoration: BoxDecoration(
          color: AppTheme.surfaceWhite,
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          boxShadow: AppTheme.shadow1,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Icon(icon, color: AppTheme.primary, size: 24),
            ),
            SizedBox(width: AppTheme.space4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: AppTheme.onSurface,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: AppTheme.onSurfaceMuted,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
