import 'package:get/get.dart';
import 'models/product_model.dart';
import 'screens/product_list_screen.dart';
import 'screens/product_detail_screen.dart';
import '../screens/cart_screen.dart';

class AppRoutes {
  static const String productList = '/';
  static const String home = '/home';
  static const String productDetail = '/product-detail';
  static const cart = '/cart';



  static final routes = [
    GetPage(name: productList,
        page: () => const ProductListScreen(),
        transition :  Transition.leftToRight
    ),
    GetPage(name: productDetail,
        page: () {

      final product = Get.arguments as Product;
      return ProductDetailScreen(product:product);

    },
      transition: Transition.rightToLeft,
    ),
  GetPage(
  name: cart,
  page: () => CartScreen(),
  transition: Transition.downToUp,
  ),
    ];
}