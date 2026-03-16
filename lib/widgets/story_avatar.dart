import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class StoryAvatar extends StatelessWidget {
  final String imageUrl;
  final String username;
  final bool isAddStory;

  const StoryAvatar({
    Key? key,
    required this.imageUrl,
    required this.username,
    this.isAddStory = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 78, 
              height: 78, 
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isAddStory
                    ? null
                    : const LinearGradient(
                        colors: [
                          Color(0xFFF58529),
                          Color(0xFFDD2A7B),
                          Color(0xFF8134AF),
                          Color(0xFF515BD4),
                        ],
                        begin: Alignment.topRight,
                        end: Alignment.bottomLeft,
                      ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(3.0), 
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2.0), 
                    child: CircleAvatar(
                      radius: 34,
                      backgroundColor: Colors.grey[200],
                      backgroundImage: CachedNetworkImageProvider(imageUrl),
                      onBackgroundImageError: (exception, stackTrace) {},
                    ),
                  ),
                ),
              ),
            ),
            if (isAddStory)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        SizedBox(
          width: 74,
          child: Text(
            username,
            style: const TextStyle(
              fontSize: 11,
              overflow: TextOverflow.ellipsis,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
