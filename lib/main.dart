import 'package:flutter/material.dart';
import 'ui/theme/app_theme.dart';
import 'pages/auth/login_page.dart';
import 'pages/auth/register_page.dart';
import 'pages/account_page.dart';
import 'pages/change_password_page.dart';
import 'pages/cart_page.dart';
import 'pages/home_page.dart';
import 'pages/list_chat.dart';
import 'pages/detail_chat.dart';
import 'pages/profile_page.dart';
import 'pages/privacy_page.dart';
import 'pages/language_page.dart';
import 'pages/dark_mode_page.dart';
import 'pages/help_page.dart';
import 'pages/about_page.dart';
import 'pages/order_history_page.dart';
import 'pages/wishlist_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: 'HomePage',
      theme: ThemeData(
        fontFamily: 'Inter',
        colorScheme: ColorScheme.fromSeed(seedColor: AppTheme.primary),
        useMaterial3: true,
      ),
      routes: {
        'LoginPage': (context) => const LoginPage(),
        'RegisterPage': (context) => const RegisterPage(),
        'AccountPage': (context) => const AccountPage(),
        'ChangePasswordPage': (context) => const ChangePasswordPage(),
        'CartPage': (context) => const CartPage(),
        'HomePage': (context) => const HomePage(),
        'ListChatPage': (context) => ListChatPage(),
        'DetailChatPage': (context) => const ChatScreen(contactName: 'Nike Official'),
        'ProfilePage': (context) => const ProfilePage(),
        'PrivacyPage': (context) => const PrivacyPage(),
        'LanguagePage': (context) => const LanguagePage(),
        'DarkModePage': (context) => const DarkModePage(),
        'HelpPage': (context) => const HelpPage(),
        'AboutPage': (context) => const AboutPage(),
        'OrderHistoryPage': (context) => const OrderHistoryPage(),
        'WishlistPage': (context) => const WishlistPage(),
      },
    );
  }
}
