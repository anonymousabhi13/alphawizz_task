import 'package:get/get.dart';
import '../data/models/address_model.dart';
import '../data/repositories/order_repository.dart';
import 'cart_controller.dart';
import 'order_controller.dart';

class CheckoutController extends GetxController {
  final OrderRepository _orderRepository;

  CheckoutController({required OrderRepository orderRepository}) : _orderRepository = orderRepository;

  final Rxn<AddressModel> selectedAddress = Rxn<AddressModel>();
  final RxString paymentMethod = "COD".obs;
  final RxBool isLoading = false.obs;

  void selectAddress(AddressModel address) {
    selectedAddress.value = address;
  }

  void setPaymentMethod(String method) {
    paymentMethod.value = method;
  }

  Future<void> placeOrder() async {
    if (selectedAddress.value == null) {
      Get.snackbar("Address Required", "Please select a shipping address.", snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isLoading.value = true;
    try {
      final order = await _orderRepository.checkout(
        addressId: selectedAddress.value!.id,
        paymentMethod: paymentMethod.value,
      );

      // Refresh cart details
      final cartController = Get.find<CartController>();
      await cartController.fetchCart();

      // Refresh orders list
      final orderController = Get.find<OrderController>();
      await orderController.fetchOrders();

      Get.offAllNamed('/order-success', arguments: order);
    } catch (e) {
      Get.snackbar("Order Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
