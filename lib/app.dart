import 'package:ex_3/pages/about/about_page.dart';
import 'package:ex_3/pages/history/history_page.dart';
import 'package:ex_3/pages/order/order_now_page.dart';
import 'package:ex_3/pages/order/orders_page.dart';
import 'package:ex_3/pages/profile/profile_page.dart';
import 'package:ex_3/pages/settings/setting_page.dart';
import 'package:ex_3/pages/wallet/wallet_page.dart';
import 'package:ex_3/screen/home/home_screen.dart';
import 'package:ex_3/screen/splash/splashscreen.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/profile': (context) => const ProfilePage(),
        '/orders': (context) => const OrdersPage(),
        '/wallet': (context) => const WalletPage(),
        '/settings': (context) => const SettingPage(),
        '/about': (context) => const AboutPage(),
        '/history': (context) => const HistoryPage(),
        '/ordernow': (context) => const OrderNowPage()
      },
      theme: ThemeData(fontFamily: 'Faculty'),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
