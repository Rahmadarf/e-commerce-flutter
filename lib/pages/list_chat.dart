import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';

class ListChatPage extends StatelessWidget {
  ListChatPage({super.key});

  final List<Map<String, String>> chatList = [
    {
      'name': 'Nike Official',
      'message': 'Hi, welcome to our store! Your order has been confirmed.',
      'time': '12:30',
      'avatar': 'assets/images/avatar/nike.png',
      'unread': '1',
    },
    {
      'name': 'Expander Store',
      'message': 'Thank you for your purchase!',
      'time': '01:30',
      'avatar': 'assets/images/avatar/xpander.png',
      'unread': '0',
    },
    {
      'name': 'Adidas ID',
      'message': 'Your shipment is on the way 🚚',
      'time': 'Kemarin',
      'avatar': 'assets/images/avatar/nike.png',
      'unread': '3',
    },
    {
      'name': 'Samsung Store',
      'message': 'Promo akhir tahun! Diskon 50% untuk semua produk.',
      'time': 'Kemarin',
      'avatar': 'assets/images/avatar/xpander.png',
      'unread': '0',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.scaffoldBg,
      appBar: AppBar(
        title: const Text(
          'Messages',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface),
        ),
        backgroundColor: AppTheme.surfaceWhite,
        foregroundColor: AppTheme.onSurface,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppTheme.primary),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: AppTheme.onSurface),
            onPressed: () {},
          ),
          SizedBox(width: AppTheme.space3),
        ],
      ),
      body: Column(
        children: [
          // Filter tabs
          Container(
            color: AppTheme.surfaceWhite,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: AppTheme.space4, vertical: AppTheme.space3),
              child: Row(
                children: [
                  _chatTab('All', true),
                  SizedBox(width: AppTheme.space2),
                  _chatTab('Unread', false),
                  SizedBox(width: AppTheme.space2),
                  _chatTab('Groups', false),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: AppTheme.space4, vertical: AppTheme.space3),
              itemCount: chatList.length,
              separatorBuilder: (_, _) => const SizedBox(height: 2),
              itemBuilder: (context, index) {
                final chat = chatList[index];
                final hasUnread = chat['unread'] == '1' || (chat['unread'] ?? '0') != '0';
                return InkWell(
                  onTap: () => Navigator.pushNamed(context, 'DetailChatPage'),
                  child: Container(
                    padding: EdgeInsets.all(AppTheme.space4),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceWhite,
                      borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                      boxShadow: AppTheme.shadow1,
                    ),
                    child: Row(
                      children: [
                        // Avatar
                        Stack(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: hasUnread ? AppTheme.primary : Colors.transparent, width: 2),
                              ),
                              child: CircleAvatar(
                                backgroundImage: AssetImage(chat['avatar']!),
                                radius: 26,
                              ),
                            ),
                            if (hasUnread)
                              Positioned(
                                right: 0,
                                bottom: 0,
                                child: Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(color: AppTheme.success, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.5)),
                                ),
                              ),
                          ],
                        ),
                        SizedBox(width: AppTheme.space3),
                        // Content
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      chat['name']!,
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: hasUnread ? FontWeight.bold : FontWeight.w500,
                                        color: hasUnread ? AppTheme.onSurface : AppTheme.onSurfaceMuted,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  SizedBox(width: AppTheme.space2),
                                  Text(
                                    chat['time']!,
                                    style: TextStyle(fontSize: 11, color: hasUnread ? AppTheme.primary : AppTheme.onSurfaceMuted, fontWeight: hasUnread ? FontWeight.bold : FontWeight.normal),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      chat['message']!,
                                      style: const TextStyle(fontSize: 13, color: AppTheme.onSurfaceMuted),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (hasUnread) ...[
                                    SizedBox(width: AppTheme.space2),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(color: AppTheme.primary, borderRadius: BorderRadius.circular(AppTheme.radiusFull)),
                                      child: Text(
                                        chat['unread']!,
                                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: Container(
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          gradient: AppTheme.buttonGradient,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          boxShadow: AppTheme.shadow2,
        ),
        child: Material(
          color: Colors.transparent,
          child: IconButton(
            icon: const Icon(Icons.edit, color: Colors.white, size: 24),
            onPressed: () {},
          ),
        ),
      ),
    );
  }

  Widget _chatTab(String label, bool isActive) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.primary : AppTheme.surfaceWhite,
          borderRadius: BorderRadius.circular(AppTheme.radiusFull),
          border: Border.all(color: isActive ? AppTheme.primary : AppTheme.divider),
          boxShadow: isActive ? AppTheme.shadow1 : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isActive ? Colors.white : AppTheme.onSurfaceMuted,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
