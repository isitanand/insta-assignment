import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/feed_provider.dart';
import '../models/post_model.dart';
import 'like_button.dart';

class PostActionsBar extends StatelessWidget {
  final PostModel post;

  const PostActionsBar({super.key, required this.post});

  void _showNotImplementedSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Feature not implemented'),
        duration: Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        children: [
          LikeButton(
            isLiked: post.isLiked,
            onTap: () {
              context.read<FeedProvider>().toggleLike(post.id);
            },
          ),
          const SizedBox(width: 16),
          // Comment
          GestureDetector(
            onTap: () => _showNotImplementedSnackBar(context),
            child: const Icon(
              Icons.chat_bubble_outline,
              color: Colors.black87,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          // Share
          GestureDetector(
            onTap: () => _showNotImplementedSnackBar(context),
            child: const Icon(
              Icons.send_outlined,
              color: Colors.black87,
              size: 24,
            ),
          ),
          const Spacer(),
          // Save
          GestureDetector(
            onTap: () {
              context.read<FeedProvider>().toggleSave(post.id);
            },
            child: Icon(
              post.isSaved ? Icons.bookmark : Icons.bookmark_border,
              color: Colors.black87,
              size: 26,
            ),
          ),
        ],
      ),
    );
  }
}
