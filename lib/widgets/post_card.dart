import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/post_model.dart';
import 'image_carousel.dart';
import 'carousel_indicator.dart';
import 'post_actions_bar.dart';
import 'package:provider/provider.dart';
import '../providers/feed_provider.dart';

class PostCard extends StatefulWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  int _currentImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 17,
                backgroundColor: Colors.grey[200],
                backgroundImage: CachedNetworkImageProvider(widget.post.avatarUrl),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.post.username,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
              ),
              const Icon(Icons.more_vert, size: 20, color: Colors.black87),
            ],
          ),
        ),
        
        // Carousel
        GestureDetector(
          onDoubleTap: () {
            context.read<FeedProvider>().toggleLike(widget.post.id);
          },
          child: Stack(
            alignment: Alignment.topRight,
            children: [
              ImageCarousel(
                imageUrls: widget.post.imageUrls,
                onPageChanged: (index) {
                  setState(() {
                    _currentImageIndex = index;
                  });
                },
              ),
              if (widget.post.imageUrls.length > 1)
                 Padding(
                   padding: const EdgeInsets.all(12.0),
                   child: Container(
                     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                     decoration: BoxDecoration(
                       color: Colors.black.withValues(alpha: 0.7),
                       borderRadius: BorderRadius.circular(14),
                     ),
                     child: Text(
                       '${_currentImageIndex + 1}/${widget.post.imageUrls.length}',
                       style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
                     ),
                   ),
                 ),
            ],
          ),
        ),

        // Carousel Indicator
        if (widget.post.imageUrls.length > 1)
          Padding(
            padding: const EdgeInsets.only(top: 14.0),
            child: CarouselIndicator(
              itemCount: widget.post.imageUrls.length,
              currentIndex: _currentImageIndex,
            ),
          ),

        // Actions
        PostActionsBar(post: widget.post),
        
        // Likes, Comments, Shares Counts
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 4.0),
          child: Row(
            children: [
               Text(
                 '${widget.post.likesCount} likes',
                 style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Colors.black87),
               ),
               const SizedBox(width: 12),
               Text(
                 '${widget.post.commentCount} comments',
                 style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Colors.black87),
               ),
               const SizedBox(width: 12),
               Text(
                 '${widget.post.shareCount} shares',
                 style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Colors.black87),
               ),
            ],
          ),
        ),
        
        // Caption
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 2.0),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black87, fontSize: 14),
              children: [
                TextSpan(
                  text: widget.post.username,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: ' ${widget.post.caption}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
