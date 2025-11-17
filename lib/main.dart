import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lixnet_mobile/providers/auth_provider.dart';
import 'package:lixnet_mobile/providers/cart_provider.dart';
import 'package:lixnet_mobile/providers/product_provider.dart';
import 'package:lixnet_mobile/screens/marketplace_page.dart';
import 'package:lixnet_mobile/screens/register_page.dart';
import 'package:lixnet_mobile/screens/login_page.dart';
import 'package:lixnet_mobile/screens/forgot_password.dart';
import 'package:lixnet_mobile/screens/cart_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: MaterialApp(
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
          '/': (context) => const AuthWrapper(),
          '/register': (context) => const RegisterPage(),
          '/login': (context) => const LoginPage(),
          '/forgot_password': (context) => const ForgotPassword(),
          '/cart': (context) => const CartPage(),
        },
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();

    // Show loading while checking authentication
    if (authProvider.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    // If authenticated, show marketplace
    if (authProvider.isAuthenticated) {
      return const MarketplacePage();
    }

    // If not authenticated, show login
    return const LoginPage();
  }
}
