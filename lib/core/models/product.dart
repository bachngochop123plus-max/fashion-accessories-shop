import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? discountPrice;
  final String imageUrl;
  final List<String> images;
  final String category;
  final String brand;
  final double rating;
  final int reviewCount;
  final int stockQuantity;
  final bool isFeatured;
  final bool isNew;
  final Map<String, dynamic>? attributes;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.discountPrice,
    required this.imageUrl,
    this.images = const [],
    required this.category,
    this.brand = '',
    this.rating = 0.0,
    this.reviewCount = 0,
    this.stockQuantity = 0,
    this.isFeatured = false,
    this.isNew = false,
    this.attributes,
  });

  bool get hasDiscount => discountPrice != null && discountPrice! < price;

  double get effectivePrice => discountPrice ?? price;

  int get discountPercent {
    if (!hasDiscount) return 0;
    return ((price - discountPrice!) / price * 100).round();
  }

  bool get inStock => stockQuantity > 0;

  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    double? discountPrice,
    String? imageUrl,
    List<String>? images,
    String? category,
    String? brand,
    double? rating,
    int? reviewCount,
    int? stockQuantity,
    bool? isFeatured,
    bool? isNew,
    Map<String, dynamic>? attributes,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      discountPrice: discountPrice ?? this.discountPrice,
      imageUrl: imageUrl ?? this.imageUrl,
      images: images ?? this.images,
      category: category ?? this.category,
      brand: brand ?? this.brand,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      isFeatured: isFeatured ?? this.isFeatured,
      isNew: isNew ?? this.isNew,
      attributes: attributes ?? this.attributes,
    );
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      discountPrice: json['discountPrice'] != null
          ? (json['discountPrice'] as num).toDouble()
          : null,
      imageUrl: json['imageUrl'] as String,
      images: List<String>.from(json['images'] as List? ?? []),
      category: json['category'] as String,
      brand: json['brand'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      stockQuantity: json['stockQuantity'] as int? ?? 0,
      isFeatured: json['isFeatured'] as bool? ?? false,
      isNew: json['isNew'] as bool? ?? false,
      attributes: json['attributes'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'discountPrice': discountPrice,
      'imageUrl': imageUrl,
      'images': images,
      'category': category,
      'brand': brand,
      'rating': rating,
      'reviewCount': reviewCount,
      'stockQuantity': stockQuantity,
      'isFeatured': isFeatured,
      'isNew': isNew,
      'attributes': attributes,
    };
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        price,
        discountPrice,
        imageUrl,
        images,
        category,
        brand,
        rating,
        reviewCount,
        stockQuantity,
        isFeatured,
        isNew,
        attributes,
      ];
}
