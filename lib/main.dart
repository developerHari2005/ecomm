import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/products_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/buyer_dashboard.dart';
import 'screens/seller_dashboard.dart';
import 'screens/seller_analytics_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/order_history_screen.dart';
import 'screens/add_product_screen.dart';
import 'screens/seller_orders_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: 'AIzaSyA0Zrv-vgs9Bz_0LQF_jHiX_3y0mSJ2NMU',
      appId: '1:409150060733:web:6c5de2564d9aa360e95fd4',
      messagingSenderId: '409150060733',
      projectId: 'ecomm-mobile-project',
      storageBucket: 'ecomm-mobile-project.firebasestorage.app',
      authDomain: 'ecomm-mobile-project.firebaseapp.com',
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ProductsProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Ecommerce App',
            debugShowCheckedModeBanner: false,
            theme: themeProvider.lightTheme,
            darkTheme: themeProvider.darkTheme,
            themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            initialRoute: '/',
            routes: {
              '/': (context) => const SplashScreen(),
              '/login': (context) => const LoginScreen(),
              '/register': (context) => const RegisterScreen(),
              '/home': (context) => const HomeScreen(),
              '/buyer-dashboard': (context) => const BuyerDashboard(),
              '/seller-dashboard': (context) => const SellerDashboard(),
              '/seller-analytics': (context) => const SellerAnalyticsScreen(),
              '/add-product': (context) => const AddProductScreen(),
              '/seller-orders': (context) => const SellerOrdersScreen(),
              '/product-detail': (context) => const ProductDetailScreen(),
              '/cart': (context) => const CartScreen(),
              '/checkout': (context) => const CheckoutScreen(),
              '/orders': (context) => const OrderHistoryScreen(),
            },
          );
        },
      ),
    );
  }
}
