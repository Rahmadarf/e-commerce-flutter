import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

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
          'Privacy & Security',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppTheme.space4),
          child: Column(
            children: [
              _buildToggleCard(
                context,
                icon: Icons.notifications_outlined,
                title: 'Push Notifications',
                description: 'Receive push notifications for orders and promotions',
                defaultValue: true,
              ),
              SizedBox(height: AppTheme.space3),
              _buildToggleCard(
                context,
                icon: Icons.fingerprint,
                title: 'Biometric Login',
                description: 'Use fingerprint or face recognition to log in quickly',
                defaultValue: false,
              ),
              SizedBox(height: AppTheme.space3),
              _buildToggleCard(
                context,
                icon: Icons.location_on_outlined,
                title: 'Location Services',
                description: 'Allow location access for delivery tracking',
                defaultValue: true,
              ),
              SizedBox(height: AppTheme.space3),
              _buildToggleCard(
                context,
                icon: Icons.share_outlined,
                title: 'Data Sharing',
                description: 'Share anonymous usage data to improve the app',
                defaultValue: false,
              ),
              SizedBox(height: AppTheme.space6),
              // Info card
              Container(
                padding: EdgeInsets.all(AppTheme.space4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                  border: Border.all(color: AppTheme.primary.withValues(alpha: 0.2)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                      ),
                      child: const Icon(Icons.info_outline, color: AppTheme.primary, size: 20),
                    ),
                    SizedBox(width: AppTheme.space3),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Your privacy matters',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.onSurface,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: AppTheme.space2),
                          const Text(
                            'We only use your data to provide better services. You can manage your preferences anytime.',
                            style: TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppTheme.space6),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required bool defaultValue,
  }) {
    return Container(
      padding: EdgeInsets.all(AppTheme.space4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.shadow1,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: Icon(icon, color: AppTheme.primary, size: 22),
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
                    fontSize: 14,
                    color: AppTheme.onSurface,
                  ),
                ),
                SizedBox(height: AppTheme.space1),
                Text(
                  description,
                  style: const TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted),
                ),
              ],
            ),
          ),
          Switch(
            value: defaultValue,
            onChanged: (value) {},
            activeThumbColor: AppTheme.primary,
            activeTrackColor: AppTheme.primary.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }
}
