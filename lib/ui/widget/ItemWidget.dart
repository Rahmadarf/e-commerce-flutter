import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';

class ItemWidget extends StatelessWidget {
  const ItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> myProductName = ["Outfit", "Makanan", "Skincare", "Elektronik"];

    return GridView.count(
      childAspectRatio: 0.68,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      shrinkWrap: true,
      padding: EdgeInsets.symmetric(horizontal: AppTheme.space4, vertical: AppTheme.space4),
      children: [
        for (int i = 0; i < myProductName.length; i++)
          Container(
            margin: EdgeInsets.symmetric(vertical: AppTheme.space3, horizontal: AppTheme.space4),
            decoration: BoxDecoration(
              color: AppTheme.surfaceWhite,
              borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              boxShadow: AppTheme.shadow2,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: AppTheme.space3, top: AppTheme.space3, right: AppTheme.space3),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          gradient: AppTheme.badgeGradient,
                          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                        ),
                        child: const Text(
                          '-58%',
                          style: TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                      InkWell(
                        onTap: () {},
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppTheme.surfaceWhite,
                            shape: BoxShape.circle,
                            boxShadow: AppTheme.shadow1,
                          ),
                          child: const Icon(Icons.favorite_border, size: 20, color: AppTheme.error),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: InkWell(
                    onTap: () => Navigator.pushNamed(context, 'ItemsPage'),
                    child: Container(
                      margin: const EdgeInsets.all(10),
                      child: Image.asset(
                        'assets/images/items/${i + 1}.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppTheme.space3, vertical: AppTheme.space2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        myProductName[i],
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.onSurface),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Write Product Description',
                        style: TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppTheme.space3, vertical: AppTheme.space2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        '\$65',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.primary),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: AppTheme.buttonGradient,
                          borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.shopping_cart, size: 18, color: Colors.white),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}