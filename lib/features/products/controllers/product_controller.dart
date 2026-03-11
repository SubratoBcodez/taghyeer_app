import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  final products = <ProductModel>[].obs;
  final isLoading = false.obs;
  final isPaginating = false.obs;
  final hasError = false.obs;
  final errorMsg = ''.obs;
  final hasMore = true.obs;

  int _skip = 0;

  // Moved ScrollController here to keep UI stateless!
  final ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_onScroll);
    fetchProducts();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void _onScroll() {
    if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 200) {
      fetchProducts();
    }
  }

  Future<void> fetchProducts({bool reset = false}) async {
    if (reset) {
      _skip = 0;
      products.clear();
      hasMore.value = true;
      hasError.value = false;
    }

    if (!hasMore.value || isPaginating.value) return;

    products.isEmpty ? isLoading.value = true : isPaginating.value = true;

    try {
      final url = '${AppConstants.productsUrl}?limit=${AppConstants.pageSize}&skip=$_skip';
      final data = await ApiClient.get(url);
      final list = (data['products'] as List).map((e) => ProductModel.fromJson(e)).toList();

      if (list.isEmpty || list.length < AppConstants.pageSize) {
        hasMore.value = false;
      }

      products.addAll(list);
      _skip += AppConstants.pageSize;
      hasError.value = false;
    } catch (e) {
      hasError.value = true;
      errorMsg.value = e.toString();
    } finally {
      isLoading.value = false;
      isPaginating.value = false;
    }
  }
}