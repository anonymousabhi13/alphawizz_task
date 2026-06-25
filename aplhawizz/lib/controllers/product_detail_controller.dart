import 'package:get/get.dart';
import '../data/models/product_model.dart';
import '../data/models/product_variant_model.dart';
import '../data/repositories/product_repository.dart';
import 'cart_controller.dart';

class ProductDetailController extends GetxController {
  final ProductRepository _productRepository;

  ProductDetailController({required ProductRepository productRepository}) : _productRepository = productRepository;

  final Rxn<ProductModel> product = Rxn<ProductModel>();
  final RxList<ProductImageModel> images = <ProductImageModel>[].obs;
  final RxList<ProductVariantModel> variants = <ProductVariantModel>[].obs;
  final RxList<ProductModel> relatedProducts = <ProductModel>[].obs;
  
  final Rxn<ProductVariantModel> selectedVariant = Rxn<ProductVariantModel>();
  final RxBool isLoading = false.obs;

  // Reactives computed from variant selection
  final RxDouble currentPrice = 0.0.obs;
  final RxnDouble currentSalePrice = RxnDouble();
  final RxString currentSku = "".obs;
  final RxInt currentStock = 0.obs;

  Future<void> fetchProductDetail(int id) async {
    isLoading.value = true;
    try {
      final result = await _productRepository.getProductDetail(id);
      
      product.value = result['product'];
      images.assignAll(result['images']);
      variants.assignAll(result['variants']);
      relatedProducts.assignAll(result['related_products']);

      // Pre-select first variant if available
      if (variants.isNotEmpty) {
        selectVariant(variants.first);
      } else {
        // Fallback for no variants
        currentPrice.value = product.value?.price ?? 0.0;
        currentSalePrice.value = product.value?.salePrice;
        currentSku.value = product.value?.sku ?? '';
        currentStock.value = 0;
      }
    } catch (e) {
      Get.snackbar("Error loading product details", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  void selectVariant(ProductVariantModel variant) {
    selectedVariant.value = variant;
    currentPrice.value = variant.price;
    currentSalePrice.value = variant.salePrice;
    currentSku.value = variant.sku;
    currentStock.value = variant.stock;
  }

  Future<void> addToCart() async {
    if (product.value == null) return;
    if (selectedVariant.value == null && variants.isNotEmpty) {
      Get.snackbar("Selection Required", "Please select a variant option first.", snackPosition: SnackPosition.BOTTOM);
      return;
    }

    final variantId = selectedVariant.value?.id ?? 0;
    final cartController = Get.find<CartController>();
    
    await cartController.addItemToCart(
      productId: product.value!.id,
      variantId: variantId,
      quantity: 1,
    );
  }

  Future<void> buyNow() async {
    if (product.value == null) return;
    if (selectedVariant.value == null && variants.isNotEmpty) {
      Get.snackbar("Selection Required", "Please select a variant option first.", snackPosition: SnackPosition.BOTTOM);
      return;
    }

    final variantId = selectedVariant.value?.id ?? 0;
    final cartController = Get.find<CartController>();
    
    await cartController.addItemToCart(
      productId: product.value!.id,
      variantId: variantId,
      quantity: 1,
    );
    
    // Redirect to cart or checkout directly
    Get.toNamed('/cart');
  }
}
