import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taghyeer_app_task/widgets/error_widget.dart';

import 'package:taghyeer_app_task/widgets/product_card.dart';
import '../controllers/product_controller.dart';
import '../../../routes/app_routes.dart';

class ProductsScreen extends GetView<ProductController> {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Discover', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: theme.scaffoldBackgroundColor,
        scrolledUnderElevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: Colors.blueAccent),
            onPressed: () => controller.fetchProducts(reset: true),
          )
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: Colors.blueAccent));
        }

        if (controller.hasError.value && controller.products.isEmpty) {
          return CustomErrorWidget(
            message: controller.errorMsg.value,
            onRetry: () => controller.fetchProducts(reset: true),
          );
        }

        if (controller.products.isEmpty) {
          return Center(
            child: Text('No products found',
                style: TextStyle(color: theme.textTheme.bodySmall?.color)),
          );
        }

        return ListView.builder(
          controller: controller.scrollController,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          itemCount: controller.products.length + (controller.isPaginating.value ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == controller.products.length) {
              return const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator(color: Colors.blueAccent)),
              );
            }
            return CustomProductCard(
              product: controller.products[index],
              onTap: () => Get.toNamed(AppRoutes.productDetail, arguments: controller.products[index]),
            );
          },
        );
      }),
    );
  }
}

