import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product_model.dart';

class CartController extends GetxController {
  var cartItems = <Product>[].obs;

  void addToCart(Product product) {
    if (!cartItems.contains(product)) {
      cartItems.add(product);
      Get.snackbar('Added', '${product.title} added to cart',backgroundColor: Colors.white);
    } else {
      Get.snackbar('Already Added', '${product.title} is already in cart',backgroundColor: Colors.white);
    }
  }

  void removeFromCart(Product product) {
    cartItems.remove(product);
    Get.snackbar('Removed', '${product.title} removed from cart',backgroundColor: Colors.teal);
  }

  void clearCart() {
    cartItems.clear();
  }

  double get totalPrice =>
      cartItems.fold(0, (sum, item) => sum + item.price);
}
