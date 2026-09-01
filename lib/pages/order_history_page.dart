import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';
import 'package:ui_ecommerce/services/user_manager.dart';
import 'package:ui_ecommerce/services/dummy_data.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final service = UserService();
    final orderList = service.userOrders;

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
        title: const Text('Order History', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface)),
      ),
      body: orderList.isEmpty
          ? _buildEmpty(context)
          : ListView.separated(
              padding: EdgeInsets.all(AppTheme.space4),
              itemCount: orderList.length,
              separatorBuilder: (_, _) => SizedBox(height: AppTheme.space3),
              itemBuilder: (context, index) => _OrderCard(order: orderList[index]),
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
            child: const Icon(Icons.receipt_long_outlined, size: 64, color: AppTheme.primary),
          ),
          SizedBox(height: AppTheme.space5),
          const Text('No orders yet', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppTheme.onSurface)),
          SizedBox(height: AppTheme.space2),
          Text('Start shopping to see your orders here', style: TextStyle(fontSize: 14, color: AppTheme.onSurfaceMuted), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Order order;

  const _OrderCard({required this.order});

  Color _statusColor(String status) {
    switch (status) {
      case 'Processing':
        return AppTheme.warning;
      case 'Shipped':
        return AppTheme.primary;
      case 'Delivered':
        return AppTheme.success;
      default:
        return AppTheme.onSurfaceMuted;
    }
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case 'Processing':
        return Icons.pending_outlined;
      case 'Shipped':
        return Icons.local_shipping_outlined;
      case 'Delivered':
        return Icons.check_circle_outline;
      default:
        return Icons.info_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppTheme.space4),
      decoration: BoxDecoration(color: AppTheme.surfaceWhite, borderRadius: BorderRadius.circular(AppTheme.radiusLg), boxShadow: AppTheme.shadow1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: order id + date + status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order.orderId, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.onSurface)),
                  SizedBox(height: 2),
                  Text(
                    '${order.orderDate.day}/${order.orderDate.month}/${order.orderDate.year}',
                    style: TextStyle(fontSize: 12, color: AppTheme.onSurfaceMuted),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: _statusColor(order.status).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(_statusIcon(order.status), size: 14, color: _statusColor(order.status)),
                    SizedBox(width: 4),
                    Text(order.status, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _statusColor(order.status))),
                  ],
                ),
              ),
            ],
          ),
          Divider(height: AppTheme.space4, color: AppTheme.divider),
          // Items
          ...order.items.map((item) => Padding(
                padding: EdgeInsets.only(bottom: AppTheme.space2),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(color: AppTheme.primaryContainer, borderRadius: BorderRadius.circular(AppTheme.radiusMd)),
                      child: item.image.isNotEmpty ? Image.asset(item.image, fit: BoxFit.cover) : Icon(Icons.shopping_bag, size: 24, color: AppTheme.onSurfaceMuted),
                    ),
                    SizedBox(width: AppTheme.space3),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppTheme.onSurface), maxLines: 1, overflow: TextOverflow.ellipsis),
                          Text('x${item.quantity} · ${item.color}', style: TextStyle(fontSize: 11, color: AppTheme.onSurfaceMuted)),
                        ],
                      ),
                    ),
                    Text('\$${(item.price * item.quantity).toStringAsFixed(0)}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppTheme.primary)),
                  ],
                ),
              )),
          Divider(height: AppTheme.space3, color: AppTheme.divider),
          // Total
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total', style: TextStyle(fontSize: 14, color: AppTheme.onSurfaceMuted)),
              Text('\$${order.total.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.primary)),
            ],
          ),
          SizedBox(height: AppTheme.space3),
          // Reorder button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                for (final item in order.items) {
                  final product = dummyProducts.firstWhere((p) => p.id == item.productId, orElse: () => dummyProducts.first);
                  addToCart(product, color: item.color.isEmpty ? null : item.color);
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${order.items.length} item(s) added to cart'), backgroundColor: AppTheme.success),
                );
                Navigator.pop(context);
              },
              icon: const Icon(Icons.add_shopping_cart, size: 16),
              label: const Text('Reorder'),
              style: OutlinedButton.styleFrom(foregroundColor: AppTheme.primary, side: BorderSide(color: AppTheme.primary), padding: EdgeInsets.symmetric(vertical: AppTheme.space3)),
            ),
          ),
        ],
      ),
    );
  }
}
