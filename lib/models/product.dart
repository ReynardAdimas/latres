class Product {
  final int id; 
  final String title; 
  final String category; 
  final double price; 
  final String image; 

  Product({
    required this.id, 
    required this.title, 
    required this.category, 
    required this.price, 
    required this.image
  }); 

  factory Product.fromJson(Map<String, dynamic> json) {
  return Product(
    id: json['id'] as int, 
    title: json['title'] as String, 
    category: json['category'] as String, 
    price: (json['price'] as num).toDouble(), 
    image: (json['images'] as List).first as String
  );
}
} 

