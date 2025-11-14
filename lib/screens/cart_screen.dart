import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
import '../models/product_model.dart';

class CartScreen extends StatelessWidget {
  final CartController cartController = Get.find<CartController>();

  CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: cartController.clearCart,
          ),
        ],
      ),
      body: Obx(() {
        if (cartController.cartItems.isEmpty) {
          return const Center(child: Text('Cart is empty'));
        }

        return ListView.builder(
          itemCount: cartController.cartItems.length,
          itemBuilder: (_, index) {
            Product product = cartController.cartItems[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: Image.network(product.thumbnail, width: 60),
                title: Text(product.title),
                subtitle: Text('₹${product.price}'),
                trailing: IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () => cartController.removeFromCart(product),
                ),
              ),
            );
          },
        );
      }),
      bottomNavigationBar: Obx(() => Container(
        padding: const EdgeInsets.all(16),
        color: Colors.teal,
        child: Text(
          'Total: ₹${cartController.totalPrice.toStringAsFixed(2)}',
          style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18),
          textAlign: TextAlign.center,
        ),
      )),
    );
  }
}
