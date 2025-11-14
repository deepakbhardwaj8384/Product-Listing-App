import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../models/product_model.dart';
import 'package:flutter/material.dart';

class ProductController extends GetxController {
  var isLoading = true.obs;
  var productList = <Product>[].obs;
  var errorMessage = ''.obs;
  var searchQuery = ''.obs;


  final searchController = TextEditingController();

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  void fetchProducts() async {
    try {
      isLoading(true);
      errorMessage('');
      var response = await Dio().get("https://dummyjson.com/products");
      var products = response.data['products'] as List;
      productList.value = products.map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      errorMessage("Failed to load products");
    } finally {
      isLoading(false);
    }
  }
  void updateSearch(String query) {
    searchQuery.value = query;
  }
  List<Product> get filteredProducts {
    if(searchQuery.isEmpty) return productList;
    return productList.where((p)=>p.title.toLowerCase().contains(searchQuery.value.toLowerCase())).toList();

  }

}
