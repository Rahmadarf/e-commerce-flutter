import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';
import 'package:ui_ecommerce/services/user_manager.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffoldBg,
      appBar: AppBar(
        title: const Text(
          'My Account',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface),
        ),
        backgroundColor: AppTheme.surfaceWhite,
        foregroundColor: AppTheme.onSurface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: AppTheme.onSurface),
            onPressed: () {},
          ),
          SizedBox(width: AppTheme.space3),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header Card
            _buildProfileHeader(context),
            SizedBox(height: AppTheme.space4),
            // Stats
            _buildStatsRow(),
            SizedBox(height: AppTheme.space5),
            // Quick Actions
            _buildQuickActions(context),
            SizedBox(height: AppTheme.space4),
            // Menu Grid
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppTheme.space4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Settings & More',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.onSurface),
                  ),
                  SizedBox(height: AppTheme.space3),
                  _buildSettingsGrid(context),
                ],
              ),
            ),
            SizedBox(height: AppTheme.space6),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppTheme.space4),
      padding: EdgeInsets.all(AppTheme.space5),
      decoration: BoxDecoration(
        gradient: AppTheme.heroGradient,
        borderRadius: BorderRadius.circular(AppTheme.radiusXl),
        boxShadow: AppTheme.shadow2,
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 3),
              boxShadow: AppTheme.shadow1,
            ),
            child: ClipOval(
              child: Image.asset('assets/images/A.png', width: 64, height: 64, fit: BoxFit.cover),
            ),
          ),
          SizedBox(width: AppTheme.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Rahmad Arifin',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  'rahmadarifin@gmail.com',
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                SizedBox(height: AppTheme.space3),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  ),
                  child: const Text(
                    '⭐ Premium Member',
                    style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.white, size: 20),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    final service = UserService();
    final stats = [
      {'icon': Icons.shopping_bag_outlined, 'value': '${service.userOrders.length}', 'label': 'Orders'},
      {'icon': Icons.favorite_border, 'value': '${service.userWishlist.length}', 'label': 'Wishlist'},
      {'icon': Icons.local_offer_outlined, 'value': '3', 'label': 'Coupons'},
      {'icon': Icons.star_border, 'value': '4.8', 'label': 'Rating'},
    ];
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppTheme.space4),
      padding: EdgeInsets.all(AppTheme.space4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.shadow1,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: stats.map((s) {
          return Expanded(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryContainer,
                    borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  ),
                  child: Icon(s['icon'] as IconData, color: AppTheme.primary, size: 20),
                ),
                SizedBox(height: AppTheme.space2),
                Text(
                  s['value'] as String,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.onSurface),
                ),
                Text(
                  s['label'] as String,
                  style: const TextStyle(fontSize: 11, color: AppTheme.onSurfaceMuted),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      {'icon': Icons.receipt_long_outlined, 'label': 'My Orders', 'route': 'OrderHistoryPage', 'color': AppTheme.primary},
      {'icon': Icons.favorite_outline, 'label': 'Wishlist', 'route': 'WishlistPage', 'color': AppTheme.error},
      {'icon': Icons.location_on_outlined, 'label': 'Addresses', 'color': AppTheme.warning},
      {'icon': Icons.payment_outlined, 'label': 'Payment', 'color': AppTheme.success},
      {'icon': Icons.headset_mic_outlined, 'label': 'Support', 'color': const Color(0xFF7C3AED)},
    ];
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppTheme.space4),
      padding: EdgeInsets.all(AppTheme.space4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.shadow1,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: actions.map((a) {
          return InkWell(
            onTap: () {
              final route = a['route'] as String?;
              if (route != null) Navigator.pushNamed(context, route);
            },
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: (a['color'] as Color).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  ),
                  child: Icon(a['icon'] as IconData, color: a['color'] as Color, size: 22),
                ),
                SizedBox(height: AppTheme.space2),
                Text(
                  a['label'] as String,
                  style: const TextStyle(fontSize: 11, color: AppTheme.onSurfaceMuted),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSettingsGrid(BuildContext context) {
    final settings = [
      {'icon': Icons.person_outline, 'label': 'Edit Profile', 'route': 'ProfilePage'},
      {'icon': Icons.lock_outline, 'label': 'Change Password', 'route': 'ChangePasswordPage'},
      {'icon': Icons.shield_outlined, 'label': 'Privacy', 'route': 'PrivacyPage'},
      {'icon': Icons.language, 'label': 'Language', 'route': 'LanguagePage'},
      {'icon': Icons.dark_mode_outlined, 'label': 'Dark Mode', 'route': 'DarkModePage'},
      {'icon': Icons.help_outline, 'label': 'Help & FAQ', 'route': 'HelpPage'},
      {'icon': Icons.info_outline, 'label': 'About Us', 'route': 'AboutPage'},
      {'icon': Icons.logout, 'label': 'Logout', 'route': 'LogoutPage'},
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: AppTheme.space3,
      mainAxisSpacing: AppTheme.space3,
      childAspectRatio: 2.5,
      children: settings.map((s) {
        final isLogout = s['label'] == 'Logout';
        return InkWell(
          onTap: () {
            if (isLogout) {
              _showLogoutDialog(context);
            } else if (s['route'] != null) {
              Navigator.pushNamed(context, s['route'] as String);
            }
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: AppTheme.space4, vertical: AppTheme.space3),
            decoration: BoxDecoration(
              color: isLogout ? const Color(0xFFFFEBEE) : AppTheme.surfaceWhite,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              border: isLogout ? Border.all(color: AppTheme.error.withValues(alpha: 0.3)) : null,
              boxShadow: !isLogout ? AppTheme.shadow1 : null,
            ),
            child: Row(
              children: [
                Icon(
                  s['icon'] as IconData,
                  color: isLogout ? AppTheme.error : AppTheme.primary,
                  size: 20,
                ),
                SizedBox(width: AppTheme.space3),
                Expanded(
                  child: Text(
                    s['label'] as String,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: isLogout ? AppTheme.error : AppTheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: isLogout ? AppTheme.error.withValues(alpha: 0.5) : AppTheme.onSurfaceMuted,
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusLg)),
        icon: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: const Color(0xFFFFEBEE), borderRadius: BorderRadius.circular(AppTheme.radiusFull)),
          child: const Icon(Icons.logout, color: AppTheme.error, size: 28),
        ),
        title: const Text('Logout', style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: Navigator.of(context).pop,
            child: const Text('Cancel', style: TextStyle(color: AppTheme.onSurfaceMuted)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.pushNamedAndRemoveUntil(context, 'LoginPage', (route) => false);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusMd))),
            child: const Text('Logout', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
