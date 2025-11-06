import 'package:flutter/material.dart';
import 'package:lixnet_mobile/screens/marketplace_page.dart';
import 'package:lixnet_mobile/screens/register_page.dart';
import 'package:lixnet_mobile/screens/login_page.dart';
import 'package:lixnet_mobile/screens/forgot_password.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lixnet Technologies',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
      ),

      // 👇 Add your routes here
      initialRoute: '/',
      routes: {
        '/': (context) => const MarketplacePage(),
        '/register': (context) => const RegisterPage(),
        '/login': (context) => const LoginPage(),
        '/forgot_password': (context) => const ForgotPassword(),
      },
    );
  }
}
