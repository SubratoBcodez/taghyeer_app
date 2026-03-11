class ProductModel {
  final int id;
  final String title;
  final double price;
  final String thumbnail;
  final String description;
  final String brand;
  final String category;
  final double rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.description,
    required this.brand,
    required this.category,
    required this.rating,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    id: json['id'] ?? 0,
    title: json['title'] ?? '',
    price: (json['price'] ?? 0).toDouble(),
    thumbnail: json['thumbnail'] ?? '',
    description: json['description'] ?? '',
    brand: json['brand'] ?? '',
    category: json['category'] ?? '',
    rating: (json['rating'] ?? 0).toDouble(),
  );
}