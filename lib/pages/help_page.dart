import 'package:flutter/material.dart';
import 'package:ui_ecommerce/ui/theme/app_theme.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  static const List<Map<String, String>> _faqs = [
    {
      'question': 'How do I place an order?',
      'answer': 'Browse our catalog, add items to your cart, and proceed to checkout. Select your preferred payment method and confirm your order.',
    },
    {
      'question': 'How can I track my order?',
      'answer': 'Go to My Orders section in your account. You can track real-time delivery status and estimated arrival time.',
    },
    {
      'question': 'What is the return policy?',
      'answer': 'We offer a 30-day return policy for most items. Products must be unused and in original packaging. Initiate returns from Order History.',
    },
    {
      'question': 'How do I contact support?',
      'answer': 'You can reach us via in-app chat, email at support@example.com, or call our hotline at 1-800-SUPPORT during business hours.',
    },
    {
      'question': 'Is my payment information secure?',
      'answer': 'Yes, we use industry-standard encryption and comply with PCI DSS requirements. Your payment data is never stored on our servers.',
    },
  ];

  static const List<Map<String, dynamic>> _categories = [
    {'icon': Icons.shopping_bag_outlined, 'title': 'Orders & Shipping', 'color': AppTheme.primary},
    {'icon': Icons.payment_outlined, 'title': 'Payment Issues', 'color': AppTheme.success},
    {'icon': Icons.refresh, 'title': 'Returns & Refunds', 'color': AppTheme.warning},
    {'icon': Icons.person_outline, 'title': 'Account Help', 'color': Color(0xFF7C3AED)},
    {'icon': Icons.local_offer_outlined, 'title': 'Promotions', 'color': Color(0xFFEC4899)},
    {'icon': Icons.support_agent, 'title': 'Technical Support', 'color': Color(0xFF0EA5E9)},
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
          'Help & Support',
          style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.onSurface),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(AppTheme.space4),
          child: Column(
            children: [
              // Search bar
              Container(
                padding: EdgeInsets.all(AppTheme.space4),
                decoration: BoxDecoration(
                  color: AppTheme.surfaceWhite,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLg),
                  boxShadow: AppTheme.shadow1,
                ),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search for help...',
                    hintStyle: const TextStyle(color: AppTheme.divider),
                    prefixIcon: const Icon(Icons.search, color: AppTheme.onSurfaceMuted),
                    border: InputBorder.none,
                  ),
                ),
              ),
              SizedBox(height: AppTheme.space4),
              // Quick contact cards
              Row(
                children: [
                  Expanded(
                    child: _buildQuickCard(
                      icon: Icons.chat_outlined,
                      title: 'Live Chat',
                      subtitle: '24/7 Support',
                      color: AppTheme.primary,
                    ),
                  ),
                  SizedBox(width: AppTheme.space3),
                  Expanded(
                    child: _buildQuickCard(
                      icon: Icons.email_outlined,
                      title: 'Email',
                      subtitle: 'Response in 24h',
                      color: AppTheme.success,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppTheme.space5),
              // Categories
              const Text(
                'Help Categories',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.onSurface),
              ),
              SizedBox(height: AppTheme.space3),
              Wrap(
                spacing: AppTheme.space3,
                runSpacing: AppTheme.space3,
                children: _categories.map((cat) {
                  return InkWell(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppTheme.space4,
                        vertical: AppTheme.space3,
                      ),
                      decoration: BoxDecoration(
                        color: (cat['color'] as Color).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                        border: Border.all(
                          color: (cat['color'] as Color).withValues(alpha: 0.3),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(cat['icon'] as IconData, color: cat['color'] as Color, size: 18),
                          SizedBox(width: AppTheme.space2),
                          Text(cat['title'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: AppTheme.space5),
              // FAQ Section Title
              const Text(
                'Frequently Asked Questions',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.onSurface),
              ),
              SizedBox(height: AppTheme.space3),
              ...List.generate(
                _faqs.length,
                (index) => _buildFAQCard(_faqs[index]['question']!, _faqs[index]['answer']!),
              ),
              SizedBox(height: AppTheme.space6),
              // Contact support button
              Container(
                width: double.infinity,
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
                        SnackBar(
                          content: const Text('Opening chat support...'),
                          backgroundColor: AppTheme.primary,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppTheme.radiusMd),
                          ),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      alignment: Alignment.center,
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.chat_bubble_outline, color: Colors.white, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Contact Support',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppTheme.space6),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return InkWell(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.all(AppTheme.space4),
        decoration: BoxDecoration(
          color: AppTheme.surfaceWhite,
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          boxShadow: AppTheme.shadow1,
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppTheme.radiusMd),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            SizedBox(height: AppTheme.space3),
            Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppTheme.onSurface)),
            Text(subtitle, style: const TextStyle(fontSize: 11, color: AppTheme.onSurfaceMuted)),
          ],
        ),
      ),
    );
  }

  Widget _buildFAQCard(String question, String answer) {
    return _FAQItem(question: question, answer: answer);
  }
}

class _FAQItem extends StatefulWidget {
  final String question;
  final String answer;

  const _FAQItem({required this.question, required this.answer});

  @override
  State<_FAQItem> createState() => _FAQItemState();
}

class _FAQItemState extends State<_FAQItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppTheme.space3),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        boxShadow: AppTheme.shadow1,
      ),
      child: InkWell(
        onTap: () => setState(() => _expanded = !_expanded),
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        child: Padding(
          padding: EdgeInsets.all(AppTheme.space4),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.help_outline, color: AppTheme.primary, size: 20),
                  SizedBox(width: AppTheme.space3),
                  Expanded(
                    child: Text(
                      widget.question,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                        color: AppTheme.onSurface,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _expanded ? 0.25 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      color: AppTheme.primary,
                      size: 24,
                    ),
                  ),
                ],
              ),
              if (_expanded)
                Padding(
                  padding: const EdgeInsets.only(top: AppTheme.space3),
                  child: Text(
                    widget.answer,
                    style: const TextStyle(fontSize: 13, color: AppTheme.onSurfaceMuted, height: 1.5),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
