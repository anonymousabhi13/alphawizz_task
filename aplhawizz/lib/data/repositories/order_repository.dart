import '../../core/constants/api_endpoints.dart';
import '../../core/network/dio_client.dart';
import '../models/order_model.dart';

class OrderRepository {
  final DioClient _dioClient;

  OrderRepository({required DioClient dioClient}) : _dioClient = dioClient;

  Future<List<OrderModel>> getOrders() async {
    final response = await _dioClient.get(ApiEndpoints.orders);
    final list = response.data['data'] as List;
    return list.map((o) => OrderModel.fromJson(o)).toList();
  }

  Future<OrderModel> getOrderDetail(int id) async {
    final response = await _dioClient.get('${ApiEndpoints.orders}/$id');
    return OrderModel.fromJson(response.data['data']);
  }

  Future<OrderModel> checkout({
    required int addressId,
    required String paymentMethod,
  }) async {
    final response = await _dioClient.post(
      ApiEndpoints.checkout,
      data: {
        'address_id': addressId,
        'payment_method': paymentMethod,
      },
    );
    return OrderModel.fromJson(response.data['data']);
  }
}
