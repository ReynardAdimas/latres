import 'package:hive/hive.dart';

part 'cart_hive.g.dart'; 

@HiveType(typeId: 0)
class CartHive extends HiveObject {
  @HiveField(0)
  final int id; 

  @HiveField(1) 
  final String name; 

  @HiveField(2)
  final String image; 

  @HiveField(3)
  final int stok; 

  @HiveField(4)
  final double price; 

  @HiveField(5)
  int quantity;

  @HiveField(6)
  final String username;

  CartHive({
    required this.id, 
    required this.name, 
    required this.image, 
    required this.stok, 
    required this.price, 
    required this.quantity, 
    required this.username
  });
}