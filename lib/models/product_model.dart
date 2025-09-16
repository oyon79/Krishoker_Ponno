// models/product_model.dart
class Product {
  final String id;
  final String name;
  final String category;
  final double minPrice;
  final double maxPrice;
  final String unit;
  final String imageUrl;
  final String farmerId;
  final DateTime listedDate;
  final bool isAvailable;
  final String status; // pending, approved, rejected

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.minPrice,
    required this.maxPrice,
    required this.unit,
    required this.imageUrl,
    required this.farmerId,
    required this.listedDate,
    this.isAvailable = true,
    this.status = 'pending',
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      minPrice: json['minPrice'].toDouble(),
      maxPrice: json['maxPrice'].toDouble(),
      unit: json['unit'],
      imageUrl: json['imageUrl'],
      farmerId: json['farmerId'],
      listedDate: DateTime.parse(json['listedDate']),
      isAvailable: json['isAvailable'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'minPrice': minPrice,
      'maxPrice': maxPrice,
      'unit': unit,
      'imageUrl': imageUrl,
      'farmerId': farmerId,
      'listedDate': listedDate.toIso8601String(),
      'isAvailable': isAvailable,
      'status': status,
    };
  }
}