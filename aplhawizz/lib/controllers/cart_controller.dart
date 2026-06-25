import 'package:get/get.dart';
import '../data/models/cart_model.dart';
import '../data/repositories/cart_repository.dart';
import 'auth_controller.dart';

class CartController extends GetxController {
  final CartRepository _cartRepository;

  CartController({required CartRepository cartRepository}) : _cartRepository = cartRepository;

  final Rxn<CartModel> cart = Rxn<CartModel>();
  final RxBool isLoading = false.obs;

  int get cartCount => cart.value?.items.fold(0, (sum, item) => sum! + item.quantity) ?? 0;

  @override
  void onInit() {
    super.onInit();
    try {
      if (Get.find<AuthController>().isLoggedIn) {
        fetchCart();
      }
    } catch (_) {}
  }

  Future<void> fetchCart() async {
    isLoading.value = true;
    try {
      cart.value = await _cartRepository.getCart();
    } catch (e) {
      // If user is not logged in, we might get an unauthorized error. Silently handle or log.
      print("Cart loading failed: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addItemToCart({
    required int productId,
    required int variantId,
    required int quantity,
  }) async {
    isLoading.value = true;
    try {
      cart.value = await _cartRepository.addToCart(
        productId: productId,
        variantId: variantId,
        quantity: quantity,
      );
      Get.snackbar("Added to Cart", "Product successfully added to your cart.", snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Add to Cart Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateItemQuantity(int itemId, int quantity) async {
    if (quantity <= 0) {
      await removeItem(itemId);
      return;
    }

    isLoading.value = true;
    try {
      cart.value = await _cartRepository.updateCartItem(itemId, quantity);
    } catch (e) {
      Get.snackbar("Update Quantity Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> removeItem(int itemId) async {
    isLoading.value = true;
    try {
      cart.value = await _cartRepository.removeCartItem(itemId);
      Get.snackbar("Removed from Cart", "Product removed from your cart.", snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Remove Item Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> clearCart() async {
    isLoading.value = true;
    try {
      cart.value = await _cartRepository.clearCart();
      Get.snackbar("Cart Cleared", "All items have been removed.", snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar("Clear Cart Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
