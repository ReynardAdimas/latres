class ProductDetail {
  final int id; 
  final String title; 
  final String category; 
  final double price; 
  final String image; 
  final String description; 
  final String brand; 
  final double rating; 
  final int stock;

  ProductDetail({
    required this.id, 
    required this.title, 
    required this.category, 
    required this.price, 
    required this.image, 
    required this.description, 
    required this.brand, 
    required this.rating ,
    required this.stock
  }); 

  factory ProductDetail.fromJson(Map<String, dynamic> json) {
    return ProductDetail(
      id: json['id'] as int, 
      title: json['title'] as String, 
      category: json['category'] as String, 
      price: (json['price'] as num).toDouble(), 
      image: (json['images'] as List).first as String, 
      description: json['description'] as String, 
      brand: json['brand'] as String? ?? 'Unknown', 
      rating: (json['rating'] as num).toDouble(), 
      stock: json['stock'] as int
    );
  }
}