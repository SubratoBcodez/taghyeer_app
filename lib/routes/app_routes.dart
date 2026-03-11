import 'package:get/get.dart';
import '../features/auth/views/login_screen.dart';
import '../features/auth/controllers/auth_controller.dart';
import '../features/products/views/product_detail_screen.dart';
import '../features/products/controllers/product_controller.dart';
import '../features/posts/views/post_detail_screen.dart';
import '../features/posts/controllers/post_controller.dart';
import 'home_wrapper.dart';

class AppRoutes {
  static const login = '/login';
  static const home = '/home';
  static const productDetail = '/product-detail';
  static const postDetail = '/post-detail';

  static final pages = [
    GetPage(
      name: login,
      page: () => LoginScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(()=>AuthController())),
    ),
    GetPage(
      name: home,
      page: () => const HomeWrapper(),
      bindings: [
        BindingsBuilder(() => Get.lazyPut(()=>ProductController())),
        BindingsBuilder(() => Get.lazyPut(()=>PostController())),
      ],
    ),
    GetPage(
      name: productDetail,
      page: () => const ProductDetailScreen(),
    ),
    GetPage(
      name: postDetail,
      page: () => const PostDetailScreen(),
    ),
  ];
}