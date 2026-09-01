import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:ui_ecommerce/ui/theme/app_theme.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppTheme.space6),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        boxShadow: AppTheme.shadow1,
      ),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppTheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: const Icon(Icons.sort, size: 24, color: AppTheme.primary),
          ),
          SizedBox(width: AppTheme.space4),
          const Text(
            "EcoGlobal",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.primary,
            ),
          ),
          const Spacer(),
          badges.Badge(
            badgeStyle: badges.BadgeStyle(
              badgeColor: AppTheme.error,
              padding: const EdgeInsets.all(4),
            ),
            badgeContent: const Text(
              "7",
              style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
            ),
            child: InkWell(
              onTap: () => Navigator.pushNamed(context, 'ListChatPage'),
              child: Container(
                padding: const EdgeInsets.all(AppTheme.space2),
                decoration: BoxDecoration(
                  color: AppTheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                ),
                child: const Icon(
                  Icons.message_sharp,
                  size: 24,
                  color: AppTheme.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}