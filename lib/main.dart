import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:latres/service/auth_service.dart';
import 'package:latres/views/login_page.dart';
import 'package:latres/views/main_page.dart';
import 'models/cart_hive.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  await Hive.initFlutter(); 
  Hive.registerAdapter(CartHiveAdapter()); 
  await Hive.openBox<CartHive>('cart');
  final isLoggedIn = await AuthService.isLoggedIn();
  runApp(MainApp(isLoggedIn: isLoggedIn));
}

class MainApp extends StatelessWidget {
  final bool isLoggedIn;
  const MainApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isLoggedIn ? const MainPage() : const LoginPage(),
    );
  }
}
