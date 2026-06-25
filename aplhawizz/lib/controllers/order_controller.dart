import 'package:get/get.dart';
import '../data/models/order_model.dart';
import '../data/repositories/order_repository.dart';
import 'auth_controller.dart';

class OrderController extends GetxController {
  final OrderRepository _orderRepository;

  OrderController({required OrderRepository orderRepository}) : _orderRepository = orderRepository;

  final RxList<OrderModel> orders = <OrderModel>[].obs;
  final Rxn<OrderModel> orderDetail = Rxn<OrderModel>();
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    try {
      if (Get.find<AuthController>().isLoggedIn) {
        fetchOrders();
      }
    } catch (_) {}
  }

  Future<void> fetchOrders() async {
    isLoading.value = true;
    try {
      orders.assignAll(await _orderRepository.getOrders());
    } catch (e) {
      print("Orders loading failed: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchOrderDetail(int id) async {
    isLoading.value = true;
    try {
      orderDetail.value = await _orderRepository.getOrderDetail(id);
    } catch (e) {
      Get.snackbar("Error loading order detail", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
