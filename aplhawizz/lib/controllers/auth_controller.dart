import 'dart:convert';
import 'package:get/get.dart';
import '../core/storage/local_storage.dart';
import '../data/models/user_model.dart';
import '../data/repositories/auth_repository.dart';
import 'cart_controller.dart';
import 'address_controller.dart';
import 'order_controller.dart';

class AuthController extends GetxController {
  final AuthRepository _authRepository;

  AuthController({required AuthRepository authRepository}) : _authRepository = authRepository;

  final Rxn<UserModel> currentUser = Rxn<UserModel>();
  final RxBool isLoading = false.obs;

  bool get isLoggedIn => currentUser.value != null;

  @override
  void onInit() {
    super.onInit();
    _checkSavedSession();
  }

  void _checkSavedSession() {
    final token = LocalStorage.getToken();
    final cachedUserJson = LocalStorage.getUserJson();
    if (token != null && cachedUserJson != null) {
      try {
        currentUser.value = UserModel.fromJson(jsonDecode(cachedUserJson));
        // Safe trigger loads for valid sessions
        _fetchUserData();
      } catch (e) {
        logout();
      }
    }
  }

  void _fetchUserData() {
    try {
      Get.find<CartController>().fetchCart();
      Get.find<AddressController>().fetchAddresses();
      Get.find<OrderController>().fetchOrders();
    } catch (e) {
      print("Error triggering post-auth data fetch: $e");
    }
  }

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    try {
      final result = await _authRepository.login(email, password);
      final token = result['token'] as String;
      final user = result['user'] as UserModel;

      await LocalStorage.saveToken(token);
      await LocalStorage.saveUser(jsonEncode(user.toJson()));
      
      currentUser.value = user;

      _fetchUserData();

      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar("Login Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register({
    required String name,
    required String email,
    required String mobile,
    required String password,
  }) async {
    isLoading.value = true;
    try {
      final result = await _authRepository.register(
        name: name,
        email: email,
        mobile: mobile,
        password: password,
      );
      final token = result['token'] as String;
      final user = result['user'] as UserModel;

      await LocalStorage.saveToken(token);
      await LocalStorage.saveUser(jsonEncode(user.toJson()));

      currentUser.value = user;

      _fetchUserData();

      Get.offAllNamed('/home');
    } catch (e) {
      Get.snackbar("Registration Failed", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    LocalStorage.clear();
    currentUser.value = null;
    Get.offAllNamed('/login');
  }

  void logoutSilently() {
    LocalStorage.clear();
    currentUser.value = null;
  }
}
