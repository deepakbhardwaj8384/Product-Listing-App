import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product_model.dart';
import '../controllers/cart_controller.dart';
import '../routes.dart';
import 'add_to_cart.dart';

class ProductDetailScreen extends StatelessWidget{
  const ProductDetailScreen ({super.key, required product});



  @override
  Widget build(BuildContext context) {
    final Product product = Get.arguments;
    final CartController cartController = Get.put(CartController());

    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        actions: [

            AddToCartWidget(),
          ],
        title: Text(product.title),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        Center(
        child: Column(
        children: [
           //( Image.network(product.thumbnail, height: 250)),
          Image.asset('assets/image.jpeg', height: 250,),
        const SizedBox(height: 25),
          ElevatedButton.icon(
            onPressed: () {
              cartController.addToCart(product);
            },
            icon: const Icon(Icons.add_shopping_cart,
              color: Colors.black,
            ),
            label: const Text("Add to Cart",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        ],
      ),
    ),
            const SizedBox(height: 20),


    Text(product.title,style: const TextStyle(fontSize: 17,fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text(product.description,style: const TextStyle(fontSize: 15)),
            const SizedBox(height: 20),
            Text("Price: \$${product.price}",
                style: const TextStyle(
                    fontSize: 22,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,

                )),
            const SizedBox(height: 20),



    Center(
    child: ElevatedButton(
    onPressed: () {
    Get.snackbar("Buy Now", "Thank you for your purchase!",snackPosition: SnackPosition.BOTTOM,
    backgroundColor: Colors.teal,
    colorText: Colors.white);
    },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25)),
        padding: const EdgeInsets.symmetric(
            horizontal: 24, vertical: 12),
      ),
      child: const Text(
        "Buy Now",
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),

    ),

    ),
          ],
        ),
      ),
    );
  }
}