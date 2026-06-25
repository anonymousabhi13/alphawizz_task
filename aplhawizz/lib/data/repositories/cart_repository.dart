import '../../core/constants/api_endpoints.dart';
import '../../core/network/dio_client.dart';
import '../models/cart_model.dart';

class CartRepository {
  final DioClient _dioClient;

  CartRepository({required DioClient dioClient}) : _dioClient = dioClient;

  Future<CartModel> getCart() async {
    final response = await _dioClient.get(ApiEndpoints.cart);
    return CartModel.fromJson(response.data['data']);
  }

  Future<CartModel> addToCart({
    required int productId,
    required int variantId,
    required int quantity,
  }) async {
    final response = await _dioClient.post(
      ApiEndpoints.cartAdd,
      data: {
        'product_id': productId,
        'variant_id': variantId,
        'quantity': quantity,
      },
    );
    return CartModel.fromJson(response.data['data']);
  }

  Future<CartModel> updateCartItem(int itemId, int quantity) async {
    final response = await _dioClient.put(
      '${ApiEndpoints.cartItem}/$itemId',
      data: {
        'quantity': quantity,
      },
    );
    return CartModel.fromJson(response.data['data']);
  }

  Future<CartModel> removeCartItem(int itemId) async {
    final response = await _dioClient.delete('${ApiEndpoints.cartItem}/$itemId');
    return CartModel.fromJson(response.data['data']);
  }

  Future<CartModel> clearCart() async {
    final response = await _dioClient.delete(ApiEndpoints.cartClear);
    return CartModel.fromJson(response.data['data']);
  }
}
