class Product {
  final String id;
  final String title;
  final String author;
  final double price;
  final String thumbnail;
  final String description;
  final bool isFeatured;

  Product({
    required this.id,
    required this.title,
    required this.author,
    required this.price,
    required this.thumbnail,
    required this.description,
    this.isFeatured = false,
  });
}
