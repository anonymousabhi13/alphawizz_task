import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// Theme & Storage
import 'core/theme/app_theme.dart';
import 'core/storage/local_storage.dart';
import 'core/network/dio_client.dart';

// Repositories
import 'data/repositories/auth_repository.dart';
import 'data/repositories/product_repository.dart';
import 'data/repositories/cart_repository.dart';
import 'data/repositories/address_repository.dart';
import 'data/repositories/order_repository.dart';

// Controllers
import 'controllers/auth_controller.dart';
import 'controllers/product_controller.dart';
import 'controllers/cart_controller.dart';
import 'controllers/address_controller.dart';
import 'controllers/checkout_controller.dart';
import 'controllers/order_controller.dart';
import 'controllers/product_detail_controller.dart';
import 'controllers/home_controller.dart';

// Views / Pages
import 'views/splash/splash_screen.dart';
import 'views/auth/login_screen.dart';
import 'features/home/presentation/pages/home_page.dart';
import 'views/cart/cart_screen.dart';
import 'views/address/address_screen.dart';
import 'views/product_list/product_list_screen.dart';
import 'views/product_detail/product_detail_screen.dart';
import 'views/checkout/checkout_screen.dart';
import 'views/checkout/order_success_screen.dart';
import 'views/order/order_detail_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Local Storage
  await LocalStorage.init();
  
  // Set preferred orientation to portrait only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  
  // Set translucent status bar
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  // Initialize Global Client & Repos
  final dioClient = Get.put(DioClient(), permanent: true);
  final authRepo = Get.put(AuthRepository(dioClient: dioClient), permanent: true);
  final productRepo = Get.put(ProductRepository(dioClient: dioClient), permanent: true);
  final cartRepo = Get.put(CartRepository(dioClient: dioClient), permanent: true);
  final addressRepo = Get.put(AddressRepository(dioClient: dioClient), permanent: true);
  final orderRepo = Get.put(OrderRepository(dioClient: dioClient), permanent: true);

  // Initialize Global Controllers
  Get.put(ProductController(productRepository: productRepo), permanent: true);
  Get.put(CartController(cartRepository: cartRepo), permanent: true);
  Get.put(AddressController(addressRepository: addressRepo), permanent: true);
  Get.put(CheckoutController(orderRepository: orderRepo), permanent: true);
  Get.put(OrderController(orderRepository: orderRepo), permanent: true);
  Get.put(ProductDetailController(productRepository: productRepo), permanent: true);
  Get.put(HomeController(productRepository: productRepo), permanent: true);
  Get.put(AuthController(authRepository: authRepo), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // Standard mobile resolution
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'AlphaCart',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          initialRoute: '/',
          getPages: [
            GetPage(name: '/', page: () => const SplashScreen()),
            GetPage(name: '/login', page: () => const LoginScreen()),
            GetPage(name: '/home', page: () => const HomePage()),
            GetPage(name: '/cart', page: () => const CartScreen()),
            GetPage(name: '/addresses', page: () => const AddressScreen()),
            GetPage(name: '/product-list', page: () => const ProductListingScreen()),
            GetPage(name: '/product-detail', page: () => const ProductDetailScreen()),
            GetPage(name: '/checkout', page: () => const CheckoutScreen()),
            GetPage(name: '/order-success', page: () => const OrderSuccessScreen()),
            GetPage(name: '/order-detail', page: () => const OrderDetailScreen()),
          ],
        );
      },
    );
  }
}
