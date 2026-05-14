import 'package:flutter/material.dart';
import 'package:latres/api/api_service.dart';
import 'package:latres/models/product.dart';
import 'package:latres/service/auth_service.dart';
import 'package:latres/views/cart_page.dart';
import 'package:latres/views/details_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _username;
  late Future<List<Product>> _productsFuture; 

  @override 
  void initState() {
    super.initState(); 
    _loadUsername();
    _productsFuture = ApiService.getProduct();
  } 

  Future<void> _loadUsername() async {
    final username = await AuthService.getUsername(); 
    setState(() => _username = username);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hi, ${_username ?? 'User'}'),
        actions:[
          IconButton(
          onPressed: () {
            Navigator.push(context, 
            MaterialPageRoute(builder: (_) => const CartPage()));
          }, 
          icon: Icon(Icons.shopping_cart)
        ),
        ] 
      ),
      body: FutureBuilder<List<Product>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(),);
          }
          if(snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'),); 
          } 

          final products = snapshot.data!; 
          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final p = products[index]; 
              return ListTile(
                leading: Image.network(p.image, width: 50, fit: BoxFit.cover,),
                title: Text(p.title),
                subtitle: Text('\$${p.price}'),
                onTap: () {
                  Navigator.push(context, 
                  MaterialPageRoute(builder: (_) => DetailsPage(productId: p.id)));
                },
              );
            },
          );
        },
      )
    );
  }
}