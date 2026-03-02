import 'package:mini_store_app/features/products/domain/entities/product_entity.dart';

/// نموذج المنتج (Data Layer) - يطابق بيانات FakeStore API
class ProductModel extends ProductEntity {
  const ProductModel({
    required String id,
    required String name,
    required String description,
    required double price,
    required double rating,
    required int reviewCount,
    required String imageUrl,
    required String category,
  }) : super(
    id: id,
    name: name,
    description: description,
    price: price,
    rating: rating,
    reviewCount: reviewCount,
    imageUrl: imageUrl,
    category: category,
  );

  /// تحويل من JSON إلى Model (FakeStore API format)
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'].toString(),
      name: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating']?['rate'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['rating']?['count'] as int? ?? 0,
      imageUrl: json['image'] as String? ?? '',
      category: json['category'] as String? ?? '',
    );
  }

  /// تحويل من Model إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': name,
      'description': description,
      'price': price,
      'rating': {
        'rate': rating,
        'count': reviewCount,
      },
      'image': imageUrl,
      'category': category,
    };
  }

  /// إنشاء نسخة جديدة مع تعديلات
  ProductModel copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    double? rating,
    int? reviewCount,
    String? imageUrl,
    String? category,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
    );
  }
}
