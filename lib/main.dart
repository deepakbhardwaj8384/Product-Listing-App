import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/cart_controller.dart';
import 'routes.dart';
import 'screens/splash_screen.dart';
import 'controllers/product_controller.dart';

void main() {
  Get.put(CartController());
  Get.put(ProductController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
      title: 'Product Listing App',
      getPages: AppRoutes.routes,
      initialRoute: AppRoutes.productList,
    );
  }
}

