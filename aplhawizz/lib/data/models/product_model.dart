import 'product_variant_model.dart';

class ProductImageModel {
  final int id;
  final int productId;
  final String imageUrl;
  final int sortOrder;

  ProductImageModel({
    required this.id,
    required this.productId,
    required this.imageUrl,
    required this.sortOrder,
  });

  factory ProductImageModel.fromJson(Map<String, dynamic> json) {
    return ProductImageModel(
      id: json['id'],
      productId: json['product_id'],
      imageUrl: json['image_url'],
      sortOrder: json['sort_order'] ?? 0,
    );
  }
}

class ProductModel {
  final int id;
  final String name;
  final String slug;
  final String? shortDescription;
  final String? description;
  final String? brand;
  final String? sku;
  final String? thumbnail;
  final String? status;
  final bool isFeatured;
  
  // Computed/joined fields for listing/details
  final double price;
  final double? salePrice;
  final bool hasVariants;

  final List<ProductImageModel> images;
  final List<ProductVariantModel> variants;

  ProductModel({
    required this.id,
    required this.name,
    required this.slug,
    this.shortDescription,
    this.description,
    this.brand,
    this.sku,
    this.thumbnail,
    this.status,
    required this.isFeatured,
    required this.price,
    this.salePrice,
    required this.hasVariants,
    this.images = const [],
    this.variants = const [],
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // Check if images or variants are inside json
    final imagesList = (json['images'] as List?)?.map((i) => ProductImageModel.fromJson(i)).toList() ?? [];
    final variantsList = (json['variants'] as List?)?.map((v) => ProductVariantModel.fromJson(v)).toList() ?? [];

    return ProductModel(
      id: json['id'],
      name: json['name'],
      slug: json['slug'] ?? '',
      shortDescription: json['short_description'],
      description: json['description'],
      brand: json['brand'],
      sku: json['sku'],
      thumbnail: json['thumbnail'],
      status: json['status'],
      isFeatured: json['is_featured'] ?? false,
      price: json['price'] != null ? double.parse(json['price'].toString()) : 0.0,
      salePrice: json['sale_price'] != null ? double.parse(json['sale_price'].toString()) : null,
      hasVariants: json['has_variants'] ?? false,
      images: imagesList,
      variants: variantsList,
    );
  }
}
