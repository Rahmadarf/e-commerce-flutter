import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';

class DarkModePage extends StatelessWidget {
  const DarkModePage({super.key});

  static const List<Map<String, dynamic>> _themes = [
    {'value': 'light', 'label': 'Light', 'icon': Icons.light_mode, 'selected': true},
    {'value': 'dark', 'label': 'Dark', 'icon': Icons.dark_mode, 'selected': false},
    {'value': 'system', 'label': 'System Default', 'icon': Icons.phone_android, 'selected': false},
  ];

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
          'Appearance',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppTheme.space4),
          child: Column(
            children: [
              // Preview card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(AppTheme.space4),
                decoration: BoxDecoration(
                  gradient: AppTheme.heroGradient,
                  borderRadius: BorderRadius.circular(AppTheme.radiusXl),
                  boxShadow: AppTheme.shadow2,
                ),
                child: Column(
                  children: [
                    const Icon(Icons.palette, color: Colors.white, size: 48),
                    SizedBox(height: AppTheme.space3),
                    const Text(
                      'Preview Theme',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: AppTheme.space2),
                    const Text(
                      'Light mode is currently active',
                      style: TextStyle(fontSize: 12, color: Colors.white70),
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppTheme.space6),
              const Text(
                'Choose your preferred theme',
                style: TextStyle(fontSize: 14, color: AppTheme.onSurfaceMuted),
              ),
              SizedBox(height: AppTheme.space3),
              ...List.generate(
                _themes.length,
                (index) => _buildThemeCard(context, _themes[index]),
              ),
              SizedBox(height: AppTheme.space6),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildThemeCard(BuildContext context, Map<String, dynamic> theme) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${theme['label']} theme applied'),
            backgroundColor: AppTheme.success,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(AppTheme.radiusLg),
      child: Container(
        padding: EdgeInsets.all(AppTheme.space4),
        decoration: BoxDecoration(
          color: AppTheme.surfaceWhite,
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          border: theme['selected'] as bool
              ? Border.all(color: AppTheme.primary, width: 2)
              : null,
          boxShadow: theme['selected'] ? AppTheme.shadow2 : AppTheme.shadow1,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme['selected']
                    ? AppTheme.primary.withValues(alpha: 0.1)
                    : AppTheme.scaffoldBg,
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Icon(
                theme['icon'] as IconData,
                color: theme['selected'] ? AppTheme.primary : AppTheme.onSurfaceMuted,
                size: 24,
              ),
            ),
            SizedBox(width: AppTheme.space4),
            Expanded(
              child: Text(
                theme['label'] as String,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: AppTheme.onSurface,
                ),
              ),
            ),
            if (theme['selected'] as bool)
              const Icon(Icons.check_circle, color: AppTheme.primary, size: 24)
            else
              CircleAvatar(
                radius: 12,
                backgroundColor: AppTheme.divider,
                child: SizedBox.shrink(),
              ),
          ],
        ),
      ),
    );
  }
}
