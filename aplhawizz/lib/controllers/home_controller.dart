import 'package:get/get.dart';
import '../data/models/category_model.dart';
import '../data/models/product_model.dart';
import '../data/repositories/product_repository.dart';

class HomeController extends GetxController {
  final ProductRepository _productRepository;

  HomeController({required ProductRepository productRepository}) : _productRepository = productRepository;

  final RxList<CategoryModel> categories = <CategoryModel>[].obs;
  final RxList<ProductModel> featuredProducts = <ProductModel>[].obs;
  final RxList<ProductModel> latestProducts = <ProductModel>[].obs;
  
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  Future<void> fetchHomeData() async {
    isLoading.value = true;
    try {
      // 1. Fetch Categories
      categories.assignAll(await _productRepository.getCategories());

      // 2. Fetch Featured Products (page=1, limit=10)
      final featuredResult = await _productRepository.getProducts(
        page: 1,
        limit: 10,
        sort: 'created_at', // For featured products, sort order is customizable, let's keep it default
      );
      // Filter or assign
      final List<ProductModel> allProducts = featuredResult['products'];
      featuredProducts.assignAll(allProducts.where((p) => p.isFeatured).toList());
      
      // 3. Fetch Latest Products (sorted by newest)
      latestProducts.assignAll(allProducts);

    } catch (e) {
      Get.snackbar("Error loading catalog", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}
