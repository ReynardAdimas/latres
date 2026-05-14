import 'package:flutter/material.dart';
import 'package:latres/models/cart_hive.dart';
import 'package:latres/service/auth_service.dart';
import 'package:latres/service/cart_service.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  List<CartHive> _cartItems = []; 
  String? _username; 

  @override
  void initState() {
    super.initState();
    _loadCart();
  }

  Future<void> _loadCart() async {
    final username = await AuthService.getUsername(); 
    setState(() {
      _username = username; 
      _cartItems = CartService.getCart(username!);
    });
  }
  @override
  Widget build(BuildContext context) {
    final total = CartService.getTotalPrice(_username ?? ''); 
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Belanja'),
      ),
      body: _cartItems.isEmpty
          ? const Center(child: Text('Keranjang kosong'))
          : Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: _cartItems.length,
                  itemBuilder: (context, index) {
                    final item = _cartItems[index]; 
                    return ListTile(
                      leading: Image.network(item.image, width: 50, fit: BoxFit.cover),
                      title: Text(item.name),
                      subtitle: Text('Qty: ${item.quantity} | \$${item.price}'),
                      trailing: IconButton(
                        onPressed: () async {
                          await CartService.removeCart(item.id, _username!);
                          _loadCart();
                        }, 
                        icon: const Icon(Icons.delete, color: Colors.red,)
                      ),
                    );
                  }
                )
              ), 
              Padding(
                padding: const EdgeInsets.all(16), 
                child: Text('Total: \$$total', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
              )
            ],
          )
    );
  }
}