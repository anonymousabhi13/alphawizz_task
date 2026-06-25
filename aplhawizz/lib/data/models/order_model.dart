import 'address_model.dart';

class OrderItemModel {
  final int id;
  final int productId;
  final int variantId;
  final String productName;
  final String? thumbnail;
  final String variantName;
  final String variantValue;
  final int quantity;
  final double price;
  final double subtotal;

  OrderItemModel({
    required this.id,
    required this.productId,
    required this.variantId,
    required this.productName,
    this.thumbnail,
    required this.variantName,
    required this.variantValue,
    required this.quantity,
    required this.price,
    required this.subtotal,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    // Handling nested JSON models
    final product = json['product'] ?? {};
    final variant = json['variant'] ?? {};
    
    return OrderItemModel(
      id: json['id'],
      productId: json['product_id'],
      variantId: json['variant_id'],
      productName: product['name'] ?? '',
      thumbnail: product['thumbnail'],
      variantName: variant['variant_name'] ?? '',
      variantValue: variant['variant_value'] ?? '',
      quantity: json['quantity'] ?? 1,
      price: double.parse(json['price'].toString()),
      subtotal: double.parse(json['subtotal'].toString()),
    );
  }
}

class OrderModel {
  final int id;
  final String orderNumber;
  final int userId;
  final int addressId;
  final double subtotal;
  final double taxAmount;
  final double discountAmount;
  final double shippingAmount;
  final double totalAmount;
  final String paymentMethod;
  final String paymentStatus;
  final String orderStatus;
  final String createdAt;
  final List<OrderItemModel> items;
  final AddressModel? shippingAddress;

  OrderModel({
    required this.id,
    required this.orderNumber,
    required this.userId,
    required this.addressId,
    required this.subtotal,
    required this.taxAmount,
    required this.discountAmount,
    required this.shippingAmount,
    required this.totalAmount,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.orderStatus,
    required this.createdAt,
    required this.items,
    this.shippingAddress,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    final itemList = (json['items'] as List?)?.map((i) => OrderItemModel.fromJson(i)).toList() ?? [];
    
    return OrderModel(
      id: json['id'],
      orderNumber: json['order_number'] ?? '',
      userId: json['user_id'] ?? 0,
      addressId: json['address_id'] ?? 0,
      subtotal: double.parse(json['subtotal'].toString()),
      taxAmount: double.parse(json['tax_amount'].toString()),
      discountAmount: double.parse(json['discount_amount'].toString()),
      shippingAmount: double.parse(json['shipping_amount'].toString()),
      totalAmount: double.parse(json['total_amount'].toString()),
      paymentMethod: json['payment_method'] ?? 'COD',
      paymentStatus: json['payment_status'] ?? 'PENDING',
      orderStatus: json['order_status'] ?? 'PENDING',
      createdAt: json['created_at'] ?? '',
      items: itemList,
      shippingAddress: json['shipping_address'] != null ? AddressModel.fromJson(json['shipping_address']) : null,
    );
  }
}
