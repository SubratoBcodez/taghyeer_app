import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/post_model.dart';

class PostDetailScreen extends StatelessWidget {
  const PostDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PostModel post = Get.arguments;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor, // Adaptive background
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: theme.iconTheme.color, size: 20),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
              icon: Icon(Icons.share_outlined, color: theme.hintColor),
              onPressed: () {}
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Reactions Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20)
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.favorite_rounded, size: 14, color: Colors.redAccent),
                  const SizedBox(width: 6),
                  Text('${post.reactions} people loved this',
                      style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Title
            Text(
              post.title,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                height: 1.2,
                color: theme.textTheme.headlineMedium?.color, // Adaptive title color
              ),
            ),
            const SizedBox(height: 24),

            // Tags
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: post.tags.map((tag) => _buildDetailTag(context, tag)).toList(),
            ),
            const SizedBox(height: 30),

            // Divider - Uses theme divider color
            Divider(color: theme.dividerColor, thickness: 1),
            const SizedBox(height: 30),

            // Body Content
            Text(
              post.body,
              style: TextStyle(
                fontSize: 17,
                height: 1.8,
                color: theme.textTheme.bodyMedium?.color?.withOpacity(0.8), // Adaptive body color
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailTag(BuildContext context, String label) {
    final theme = Theme.of(context);
    return Chip(
      label: Text(label),
      labelStyle: TextStyle(
          color: theme.brightness == Brightness.dark ? Colors.blue[200] : Colors.blueGrey,
          fontWeight: FontWeight.w600,
          fontSize: 13
      ),
      backgroundColor: theme.cardColor, // Adaptive chip background
      side: BorderSide(color: theme.dividerColor.withOpacity(0.1)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
    );
  }
}