import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';
import 'package:ui_ecommerce/services/user_manager.dart';
import 'package:ui_ecommerce/services/dummy_data.dart';

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  void _refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final service = UserService();
    final items = service.userWishlist;

    return Scaffold(
      backgroundColor: AppTheme.scaffoldBg,
      appBar: AppBar(
        backgroundColor: AppTheme.surfaceWhite,
        foregroundColor: AppTheme.onSurface,
        elevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(AppTheme.radiusMd)),
            child: const Icon(Icons.arrow_back, color: AppTheme.primary, size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('My Wishlist', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface)),
        actions: [
          if (items.isNotEmpty)
            TextButton(
              onPressed: () => confirmClearWishlist(context),
              child: const Text('Clear All', style: TextStyle(color: AppTheme.error, fontSize: 13)),
            ),
          SizedBox(width: AppTheme.space3),
        ],
      ),
      body: items.isEmpty
          ? _buildEmpty(context)
          : GridView.builder(
              padding: EdgeInsets.all(AppTheme.space4),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.68, crossAxisSpacing: AppTheme.space3, mainAxisSpacing: AppTheme.space3),
              itemCount: items.length,
              itemBuilder: (context, index) => _WishlistItemCard(item: items[index], onRemove: () {
                removeFromWishlist(items[index].product.id);
                _refresh();
              }),
            ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(AppTheme.radiusFull)),
            child: const Icon(Icons.favorite_border, size: 64, color: AppTheme.error),
          ),
          SizedBox(height: AppTheme.space5),
          const Text('Your wishlist is empty', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.onSurface)),
          SizedBox(height: AppTheme.space2),
          Text('Tap the heart icon on products to save them here', style: TextStyle(fontSize: 14, color: AppTheme.onSurfaceMuted), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  void confirmClearWishlist(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusLg)),
        title: const Text('Clear Wishlist'),
        content: const Text('Remove all items from your wishlist?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              wishlistItems.clear();
              Navigator.pop(context);
              _refresh();
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Wishlist cleared'), backgroundColor: AppTheme.error));
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.error, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.radiusMd))),
            child: const Text('Clear', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _WishlistItemCard extends StatelessWidget {
  final WishlistItem item;
  final VoidCallback onRemove;

  const _WishlistItemCard({required this.item, required this.onRemove});

  void _addToCart(BuildContext context) {
    addToCart(item.product);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Added "${item.product.name}" to cart'), backgroundColor: AppTheme.success),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppTheme.surfaceWhite, borderRadius: BorderRadius.circular(AppTheme.radiusLg), boxShadow: AppTheme.shadow2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 120,
                decoration: const BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.vertical(top: Radius.circular(AppTheme.radiusLg))),
                child: Center(child: item.product.image.isNotEmpty ? Image.asset(item.product.image, fit: BoxFit.cover) : const Icon(Icons.shopping_bag, size: 48, color: AppTheme.onSurfaceMuted)),
              ),
              Positioned(
                top: AppTheme.space2,
                right: AppTheme.space2,
                child: InkWell(
                  onTap: onRemove,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: AppTheme.shadow1),
                    child: const Icon(Icons.favorite, size: 18, color: AppTheme.error),
                  ),
                ),
              ),
              if (item.product.discount > 0)
                Positioned(
                  top: AppTheme.space2,
                  left: AppTheme.space2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(gradient: AppTheme.badgeGradient, borderRadius: BorderRadius.circular(AppTheme.radiusFull)),
                    child: Text('-${item.product.discount}%', style: const TextStyle(fontSize: 11, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(AppTheme.space3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.product.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.onSurface), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (item.product.discount > 0)
                            Text('\$${item.product.price}', style: const TextStyle(fontSize: 11, color: AppTheme.onSurfaceMuted, decoration: TextDecoration.lineThrough)),
                          Text('\$${item.product.discountedPrice.toStringAsFixed(0)}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppTheme.primary)),
                        ],
                      ),
                      InkWell(
                        onTap: () => _addToCart(context),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(gradient: AppTheme.buttonGradient, borderRadius: BorderRadius.circular(AppTheme.radiusMd), boxShadow: AppTheme.shadow1),
                          child: const Icon(Icons.add_shopping_cart, size: 16, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
