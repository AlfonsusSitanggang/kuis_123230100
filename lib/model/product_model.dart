class Product {
  final String name;
  final String category;
  final String image;
  final int price;
  final double rating;
  final String description;
  bool isFavorite;

  Product({
    required this.name,
    required this.category,
    required this.image,
    required this.price,
    required this.rating,
    required this.description,
    required this.isFavorite,
  });
}