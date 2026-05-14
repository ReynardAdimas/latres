import 'package:hive/hive.dart';
import '../models/cart_hive.dart';

class CartService {
  static Box<CartHive> get _box => Hive.box<CartHive>('cart');

  // Tambah atau update item
  static Future<void> addCart(CartHive cart) async {
    await _box.put('${cart.username}_${cart.id}', cart); // ← key unik per user
  }

  // Hapus item milik user tertentu
  static Future<void> removeCart(int id, String username) async {
    await _box.delete('${username}_$id');
  }

  // Ambil cart milik user tertentu saja
  static List<CartHive> getCart(String username) {
    return _box.values
        .where((item) => item.username == username)
        .toList();
  }

  // Cek apakah produk sudah ada di cart user
  static bool isInCart(int id, String username) {
    return _box.containsKey('${username}_$id');
  }

  // Total harga cart user
  static double getTotalPrice(String username) {
    return getCart(username)
        .fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  // Total jumlah item di cart (untuk badge icon)
  static int getTotalItems(String username) {
    return getCart(username)
        .fold(0, (sum, item) => sum + item.quantity);
  }
}