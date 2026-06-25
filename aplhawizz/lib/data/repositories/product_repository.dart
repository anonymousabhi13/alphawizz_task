import '../../core/constants/api_endpoints.dart';
import '../../core/network/dio_client.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';
import '../models/product_variant_model.dart';

class ProductRepository {
  final DioClient _dioClient;

  ProductRepository({required DioClient dioClient}) : _dioClient = dioClient;

  Future<List<CategoryModel>> getCategories() async {
    final response = await _dioClient.get(ApiEndpoints.categories);
    final list = response.data['data'] as List;
    return list.map((c) => CategoryModel.fromJson(c)).toList();
  }

  Future<Map<String, dynamic>> getProducts({
    int page = 1,
    int limit = 20,
    int? categoryId,
    String? search,
    String? sort,
  }) async {
    final Map<String, dynamic> query = {
      'page': page,
      'limit': limit,
    };
    if (categoryId != null) query['category_id'] = categoryId;
    if (search != null && search.isNotEmpty) query['search'] = search;
    if (sort != null && sort.isNotEmpty) query['sort'] = sort;

    final response = await _dioClient.get(ApiEndpoints.products, queryParameters: query);
    final data = response.data['data'];
    final list = data['products'] as List;
    final productsList = list.map((p) => ProductModel.fromJson(p)).toList();

    return {
      'products': productsList,
      'total': data['pagination']['total'] ?? 0,
      'totalPages': data['pagination']['total_pages'] ?? 1,
      'page': data['pagination']['page'] ?? 1,
    };
  }

  Future<Map<String, dynamic>> getProductDetail(int id) async {
    final response = await _dioClient.get('${ApiEndpoints.products}/$id');
    final data = response.data['data'];
    
    final product = ProductModel.fromJson(data['product']);
    final images = (data['images'] as List).map((i) => ProductImageModel.fromJson(i)).toList();
    final variants = (data['variants'] as List).map((v) => ProductVariantModel.fromJson(v)).toList();
    final related = (data['related_products'] as List).map((rp) => ProductModel.fromJson(rp)).toList();

    return {
      'product': product,
      'images': images,
      'variants': variants,
      'related_products': related,
    };
  }
}
