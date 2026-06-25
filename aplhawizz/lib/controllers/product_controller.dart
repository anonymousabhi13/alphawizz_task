import 'package:get/get.dart';
import '../data/models/product_model.dart';
import '../data/repositories/product_repository.dart';
import '../core/utils/debouncer.dart';

class ProductController extends GetxController {
  final ProductRepository _productRepository;

  ProductController({required ProductRepository productRepository}) : _productRepository = productRepository;

  final RxList<ProductModel> products = <ProductModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingMore = false.obs;

  // Pagination parameters
  int _currentPage = 1;
  int _totalPages = 1;
  final int _limit = 10;
  final RxBool hasMore = true.obs;

  // Filter parameters
  final RxnInt selectedCategoryId = RxnInt();
  final RxString searchQuery = "".obs;
  final RxString selectedSort = "price_asc".obs;

  final _debouncer = Debouncer(delay: const Duration(milliseconds: 500));

  @override
  void onInit() {
    super.onInit();
    // Default search action listener
    ever(searchQuery, (_) {
      _debouncer.run(() => refreshProducts());
    });
  }

  Future<void> fetchProducts({bool isRefresh = false}) async {
    if (isRefresh) {
      _currentPage = 1;
      products.clear();
      hasMore.value = true;
      isLoading.value = true;
    } else {
      if (!hasMore.value || isLoadingMore.value) return;
      isLoadingMore.value = true;
    }

    try {
      final result = await _productRepository.getProducts(
        page: _currentPage,
        limit: _limit,
        categoryId: selectedCategoryId.value,
        search: searchQuery.value,
        sort: selectedSort.value,
      );

      final List<ProductModel> newProducts = result['products'];
      _totalPages = result['totalPages'];
      _currentPage = result['page'] + 1;
      
      products.addAll(newProducts);
      hasMore.value = _currentPage <= _totalPages;
    } catch (e) {
      Get.snackbar("Error fetching products", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  void refreshProducts() {
    fetchProducts(isRefresh: true);
  }

  void setCategory(int? categoryId) {
    selectedCategoryId.value = categoryId;
    refreshProducts();
  }

  void setSort(String sortOption) {
    selectedSort.value = sortOption;
    refreshProducts();
  }

  @override
  void onClose() {
    _debouncer.dispose();
    super.onClose();
  }
}
