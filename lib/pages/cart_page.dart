import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';
import 'package:ui_ecommerce/ui/widget/cart_item_card.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final List<Map<String, dynamic>> _cartItems = [
    {'id': 1, 'name': 'Premium Sneakers', 'price': 89.00, 'qty': 1, 'image': 'assets/images/cart/1.png', 'color': 'Black'},
    {'id': 2, 'name': 'Classic T-Shirt', 'price': 29.00, 'qty': 2, 'image': 'assets/images/cart/2.png', 'color': 'White'},
    {'id': 3, 'name': 'Denim Jacket', 'price': 65.00, 'qty': 1, 'image': 'assets/images/cart/3.png', 'color': 'Blue'},
  ];
  bool _promoApplied = false;

  double get _subtotal => _cartItems.fold(0, (sum, item) => sum + (item['price'] as double) * (item['qty'] as int));
  double get _shipping => _subtotal >= 50 ? 0 : 5.99;
  double get _total => _subtotal + _shipping;

  void _updateQty(int id, int delta) {
    setState(() {
      for (var item in _cartItems) {
        if (item['id'] == id) {
          item['qty'] = (item['qty'] as int) + delta;
          if (item['qty'] < 1) item['qty'] = 1;
        }
      }
    });
  }

  void _removeItem(int id) {
    setState(() {
      _cartItems.removeWhere((item) => item['id'] == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffoldBg,
      appBar: AppBar(
        title: const Text(
          'My Cart',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface),
        ),
        backgroundColor: AppTheme.surfaceWhite,
        foregroundColor: AppTheme.onSurface,
        elevation: 0,
        actions: [
          if (_cartItems.isNotEmpty)
            TextButton(
              onPressed: () => setState(() => _cartItems.clear()),
              child: const Text('Clear All', style: TextStyle(color: AppTheme.error, fontSize: 13)),
            ),
          SizedBox(width: AppTheme.space3),
        ],
      ),
      body: _cartItems.isEmpty
          ? _buildEmptyCart()
          : Column(
              children: [
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async => Future.delayed(const Duration(milliseconds: 500)),
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: AppTheme.space4, vertical: AppTheme.space3),
                      itemCount: _cartItems.length,
                      separatorBuilder: (_, _) => SizedBox(height: AppTheme.space3),
                      itemBuilder: (context, index) {
                        final item = _cartItems[index];
                        return CartItemCard(
                          item: item,
                          onUpdateQty: (delta) => _updateQty(item['id'], delta),
                          onRemove: () => _removeItem(item['id']),
                        );
                      },
                    ),
                  ),
                ),
                _buildCartSummary(),
              ],
            ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppTheme.radiusFull),
            ),
            child: const Icon(Icons.shopping_cart_outlined, size: 64, color: AppTheme.primary),
          ),
          SizedBox(height: AppTheme.space5),
          const Text(
            'Your cart is empty',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.onSurface),
          ),
          SizedBox(height: AppTheme.space2),
          Text(
            'Looks like you haven\'t added anything yet',
            style: TextStyle(fontSize: 14, color: AppTheme.onSurfaceMuted),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppTheme.space6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              gradient: AppTheme.buttonGradient,
              borderRadius: BorderRadius.circular(AppTheme.radiusFull),
              boxShadow: AppTheme.shadow1,
            ),
            child: const Text(
              'Start Shopping',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartSummary() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppTheme.space5, vertical: AppTheme.space5),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(AppTheme.radiusXl), topRight: Radius.circular(AppTheme.radiusXl)),
        boxShadow: AppTheme.shadow3,
      ),
      child: Column(
        children: [
          // Promo code
          if (!_promoApplied)
            InkWell(
              onTap: () => setState(() => _promoApplied = true),
              child: Container(
                margin: EdgeInsets.only(bottom: AppTheme.space4),
                padding: EdgeInsets.symmetric(horizontal: AppTheme.space4, vertical: AppTheme.space3),
                decoration: BoxDecoration(
                  color: AppTheme.primaryContainer,
                  borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                  border: Border.all(color: AppTheme.primaryContainer),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.local_offer, color: AppTheme.primary, size: 20),
                    SizedBox(width: AppTheme.space3),
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Enter promo code',
                          hintStyle: TextStyle(color: AppTheme.onSurfaceMuted),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppTheme.primary,
                        borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                      ),
                      child: const Text('Apply', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ),
          if (_promoApplied)
            Container(
              margin: EdgeInsets.only(bottom: AppTheme.space4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: AppTheme.success, size: 18),
                  SizedBox(width: AppTheme.space2),
                  const Text('SAVE10', style: TextStyle(color: AppTheme.success, fontWeight: FontWeight.bold, fontSize: 13)),
                  const Spacer(),
                  TextButton(
                    onPressed: () => setState(() => _promoApplied = false),
                    child: const Icon(Icons.close, size: 18, color: AppTheme.onSurfaceMuted),
                  ),
                ],
              ),
            ),
          // Summary rows
          _summaryRow('Subtotal', '\$${_subtotal.toStringAsFixed(2)}'),
          _summaryRow('Shipping', _shipping == 0 ? 'Free' : '\$${_shipping.toStringAsFixed(2)}', accent: _shipping == 0 ? AppTheme.success : null),
          if (_promoApplied) _summaryRow('Discount', '-\$${(_subtotal * 0.1).toStringAsFixed(2)}', accent: AppTheme.success),
          Divider(color: AppTheme.divider, height: 1),
          _summaryRow('Total', '\$${_total.toStringAsFixed(2)}', bold: true, accent: AppTheme.primary),
          SizedBox(height: AppTheme.space4),
          // Checkout button
          Container(
            width: double.infinity,
            height: 54,
            decoration: BoxDecoration(
              gradient: AppTheme.buttonGradient,
              borderRadius: BorderRadius.circular(AppTheme.radiusFull),
              boxShadow: AppTheme.shadow2,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Checkout flow coming soon!'), backgroundColor: AppTheme.primary),
                  );
                },
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lock_outline, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Proceed to Checkout',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: AppTheme.space2),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {Color? accent, bool bold = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppTheme.space2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 14, color: accent ?? AppTheme.onSurfaceMuted)),
          Text(
            value,
            style: TextStyle(
              fontSize: bold ? 18 : 14,
              fontWeight: bold ? FontWeight.bold : FontWeight.w500,
              color: accent ?? (bold ? AppTheme.onSurface : AppTheme.onSurface),
            ),
          ),
        ],
      ),
    );
  }
}
