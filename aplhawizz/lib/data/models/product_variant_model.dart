class ProductVariantModel {
  final int id;
  final int productId;
  final String variantName;
  final String variantValue;
  final String sku;
  final double price;
  final double? salePrice;
  final int stock;
  final double? weight;
  final String status;

  ProductVariantModel({
    required this.id,
    required this.productId,
    required this.variantName,
    required this.variantValue,
    required this.sku,
    required this.price,
    this.salePrice,
    required this.stock,
    this.weight,
    required this.status,
  });

  factory ProductVariantModel.fromJson(Map<String, dynamic> json) {
    return ProductVariantModel(
      id: json['id'],
      productId: json['product_id'],
      variantName: json['variant_name'],
      variantValue: json['variant_value'],
      sku: json['sku'],
      price: double.parse(json['price'].toString()),
      salePrice: json['sale_price'] != null ? double.parse(json['sale_price'].toString()) : null,
      stock: json['stock'] ?? 0,
      weight: json['weight'] != null ? double.parse(json['weight'].toString()) : null,
      status: json['status'] ?? 'ACTIVE',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product_id': productId,
      'variant_name': variantName,
      'variant_value': variantValue,
      'sku': sku,
      'price': price,
      'sale_price': salePrice,
      'stock': stock,
      'weight': weight,
      'status': status,
    };
  }
}
