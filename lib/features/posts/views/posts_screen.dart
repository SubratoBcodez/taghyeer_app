import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taghyeer_app_task/widgets/error_widget.dart';
import '../controllers/post_controller.dart';
import '../models/post_model.dart';
import '../../../routes/app_routes.dart';

class PostsScreen extends GetView<PostController> {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Articles', style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: theme.scaffoldBackgroundColor,
        centerTitle: true,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            onPressed: () => controller.fetchPosts(reset: true),
            icon: const Icon(Icons.refresh_rounded, color: Colors.blueAccent),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: Colors.blueAccent));
        }

        if (controller.hasError.value && controller.posts.isEmpty) {
          return CustomErrorWidget(
            message: controller.errorMsg.value,
            onRetry: () => controller.fetchPosts(reset: true),
          );
        }

        return ListView.builder(
          controller: controller.scrollController,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          itemCount: controller.posts.length + (controller.isPaginating.value ? 1 : 0),
          itemBuilder: (context, index) {
            if (index == controller.posts.length) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
              );
            }
            return _PostCard(
              post: controller.posts[index],
              onTap: () => Get.toNamed(AppRoutes.postDetail, arguments: controller.posts[index]),
            );
          },
        );
      }),
    );
  }
}

class _PostCard extends StatelessWidget {
  final PostModel post;
  final VoidCallback onTap;

  const _PostCard({required this.post, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: theme.cardColor, // Automatically flips between white and dark surface
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
              blurRadius: 20,
              offset: const Offset(0, 10)
          )
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tags Row
                Wrap(
                  spacing: 8,
                  children: post.tags.take(2).map((tag) => _buildMiniTag(tag)).toList(),
                ),
                const SizedBox(height: 12),

                // Title
                Text(
                  post.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                      color: theme.textTheme.bodyLarge?.color // Adaptive text color
                  ),
                ),
                const SizedBox(height: 10),

                // Excerpt
                Text(
                  post.body,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: theme.textTheme.bodyMedium?.color?.withOpacity(0.6),
                      fontSize: 14,
                      height: 1.5
                  ),
                ),
                const SizedBox(height: 20),

                // Footer
                Row(
                  children: [
                    Icon(Icons.favorite_rounded, size: 18, color: Colors.red[400]),
                    const SizedBox(width: 6),
                    Text('${post.reactions} reactions',
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            color: theme.hintColor // Using hint color for secondary info
                        )),
                    const Spacer(),
                    const Text('Read More',
                        style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 13)),
                    const Icon(Icons.arrow_forward_rounded, size: 16, color: Colors.blueAccent),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMiniTag(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8)
      ),
      child: Text('#$label',
          style: const TextStyle(color: Colors.blueAccent, fontSize: 11, fontWeight: FontWeight.bold)
      ),
    );
  }
}

