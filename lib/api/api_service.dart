import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../models/product_detail.dart';

class ApiService {
  static const String _baseUrl = 'https://dummyjson.com/products'; 

  static Future<List<Product>> getProduct() async {
    final response = await http.get(Uri.parse(_baseUrl)); 

    if(response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>; 
      final List rawList = data['products'] as List; 
      return rawList.map((e) => Product.fromJson(e)).toList();
    } 
    else {
      throw Exception('Failed to load products (${response.statusCode})');
    }
  } 

  static Future<ProductDetail> getSingleProduct(int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/$id')); 
    if(response.statusCode == 200) {
      final data = jsonDecode(response.body) as Map<String, dynamic>; 
      return ProductDetail.fromJson(data);
    }
    else { 
      throw Exception('Failed to load product $id (${response.statusCode})');
    }
  }
}