import 'package:flutter/material.dart';
import 'package:latres/api/api_service.dart';
import 'package:latres/models/product.dart';
import 'package:latres/service/auth_service.dart';
import 'package:latres/views/login_page.dart';
import 'package:latres/views/details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _username; 

  @override 
  void initState() {
    super.initState(); 
    _loadUsername;
  } 

  Future<void> _loadUsername() async {
    final username = await AuthService.getUsername(); 
    setState(() => _username = username);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hi, ${_username}'),
        actions:[
          IconButton(
          onPressed: () {

          }, 
          icon: Icon(Icons.shopping_cart)
        ),
        ] 
      ),
      body: Center(
        child: Text('Home'),
      ),
    );
  }
}