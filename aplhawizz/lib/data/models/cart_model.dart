class CartItemModel {
  final int id;
  final int productId;
  final int variantId;
  final String productName;
  final String? thumbnail;
  final String variantName;
  final String variantValue;
  final String sku;
  final int quantity;
  final double price;
  final double subtotal;
  final int stock;

  CartItemModel({
    required this.id,
    required this.productId,
    required this.variantId,
    required this.productName,
    this.thumbnail,
    required this.variantName,
    required this.variantValue,
    required this.sku,
    required this.quantity,
    required this.price,
    required this.subtotal,
    required this.stock,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'],
      productId: json['product_id'],
      variantId: json['variant_id'],
      productName: json['product_name'] ?? '',
      thumbnail: json['thumbnail'],
      variantName: json['variant_name'] ?? '',
      variantValue: json['variant_value'] ?? '',
      sku: json['sku'] ?? '',
      quantity: json['quantity'] ?? 1,
      price: double.parse(json['price'].toString()),
      subtotal: double.parse(json['subtotal'].toString()),
      stock: json['stock'] ?? 0,
    );
  }
}

class CartTotalsModel {
  final double subtotal;
  final double taxAmount;
  final double discountAmount;
  final double shippingAmount;
  final double totalAmount;

  CartTotalsModel({
    required this.subtotal,
    required this.taxAmount,
    required this.discountAmount,
    required this.shippingAmount,
    required this.totalAmount,
  });

  factory CartTotalsModel.fromJson(Map<String, dynamic> json) {
    return CartTotalsModel(
      subtotal: double.parse(json['subtotal'].toString()),
      taxAmount: double.parse(json['tax_amount'].toString()),
      discountAmount: double.parse(json['discount_amount'].toString()),
      shippingAmount: double.parse(json['shipping_amount'].toString()),
      totalAmount: double.parse(json['total_amount'].toString()),
    );
  }
}

class CartModel {
  final int cartId;
  final List<CartItemModel> items;
  final CartTotalsModel totals;

  CartModel({
    required this.cartId,
    required this.items,
    required this.totals,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final itemList = (json['items'] as List?)?.map((i) => CartItemModel.fromJson(i)).toList() ?? [];
    return CartModel(
      cartId: json['cart_id'] ?? 0,
      items: itemList,
      totals: CartTotalsModel.fromJson(json['totals'] ?? {}),
    );
  }
}
