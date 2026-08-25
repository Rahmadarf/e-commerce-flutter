import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';

class LanguagePage extends StatelessWidget {
  const LanguagePage({super.key});

  static const List<Map<String, dynamic>> _languages = [
    {'code': 'en', 'name': 'English', 'native': 'English', 'flag': '🇺🇸', 'selected': true},
    {'code': 'id', 'name': 'Indonesia', 'native': 'Bahasa Indonesia', 'flag': '🇮🇩', 'selected': false},
    {'code': 'ja', 'name': 'Japanese', 'native': '日本語', 'flag': '🇯🇵', 'selected': false},
    {'code': 'ko', 'name': 'Korean', 'native': '한국어', 'flag': '🇰🇷', 'selected': false},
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
          'Language',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppTheme.space4),
          child: Column(
            children: [
              // Selected indicator
              Container(
                padding: EdgeInsets.all(AppTheme.space4),
                decoration: BoxDecoration(
                  color: AppTheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: AppTheme.primary, size: 20),
                    SizedBox(width: AppTheme.space2),
                    const Text(
                      'English is currently selected',
                      style: TextStyle(fontSize: 13, color: AppTheme.primary),
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppTheme.space4),
              ...List.generate(
                _languages.length,
                (index) => _buildLanguageCard(context, _languages[index]),
              ),
              SizedBox(height: AppTheme.space6),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageCard(BuildContext context, Map<String, dynamic> language) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Language changed to ${language['name']}'),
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
          border: language['selected']
              ? Border.all(color: AppTheme.primary, width: 2)
              : null,
          boxShadow: language['selected'] ? AppTheme.shadow2 : AppTheme.shadow1,
        ),
        child: Row(
          children: [
            Text(
              language['flag'] as String,
              style: const TextStyle(fontSize: 28),
            ),
            SizedBox(width: AppTheme.space4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    language['name'] as String,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: AppTheme.onSurface,
                    ),
                  ),
                  Text(
                    language['native'] as String,
                    style: const TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted),
                  ),
                ],
              ),
            ),
            if (language['selected'] as bool)
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 16),
              )
            else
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
