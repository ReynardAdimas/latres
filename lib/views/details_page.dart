// views/details_page.dart
import 'package:flutter/material.dart';
import 'package:latres/api/api_service.dart';
import 'package:latres/models/product_detail.dart';
import 'package:latres/models/cart_hive.dart';
import 'package:latres/service/auth_service.dart';
import 'package:latres/service/cart_service.dart';

class DetailsPage extends StatefulWidget {
  final int productId;
  const DetailsPage({super.key, required this.productId});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late Future<ProductDetail> _detailFuture;
  int _qty = 1;

  @override
  void initState() {
    super.initState();
    _detailFuture = ApiService.getSingleProduct(widget.productId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      body: FutureBuilder<ProductDetail>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final p = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(p.image, height: 200, width: double.infinity, fit: BoxFit.cover),
                const SizedBox(height: 12),
                Text(p.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                Text('\$${p.price}', style: const TextStyle(fontSize: 18, color: Colors.green)),
                Text('Brand: ${p.brand} | Kategori: ${p.category}'),
                Text('Rating: ${p.rating} | Stok: ${p.stock}'),
                const SizedBox(height: 8),
                Text(p.description),
                const SizedBox(height: 16),

                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        if (_qty > 1) setState(() => _qty--);
                      },
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    Text('$_qty', style: const TextStyle(fontSize: 18)),
                    IconButton(
                      onPressed: () {
                        if (_qty < p.stock) setState(() => _qty++);
                      },
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                const SizedBox(height: 8),


                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      final username = await AuthService.getUsername();
                      await CartService.addCart(CartHive(
                        id: p.id,
                        name: p.title,
                        image: p.image,
                        stok: p.stock,
                        price: p.price,
                        quantity: _qty,
                        username: username!,
                      ));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Produk ditambahkan ke cart!')),
                      );
                    },
                    child: const Text('Add to Cart'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}