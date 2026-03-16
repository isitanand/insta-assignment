import 'package:flutter/material.dart';
import 'story_avatar.dart';
import 'shimmer_story.dart';

class StoriesRow extends StatelessWidget {
  final bool isLoading;
  // In a real app we would pass a list of story models. Here we hardcode some mock data.
  // First item will be the user's "Add Story"
  
  final List<Map<String, String>> _mockStories = const [
    {
      'imageUrl': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&h=100&fit=crop',
      'username': 'Your Story',
    },
    {
      'imageUrl': 'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=100&h=100&fit=crop',
      'username': 'john_doe',
    },
    {
      'imageUrl': 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=100&h=100&fit=crop',
      'username': 'jane_smith',
    },
    {
      'imageUrl': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&h=100&fit=crop',
      'username': 'travel_pro',
    },
    {
      'imageUrl': 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=100&h=100&fit=crop',
      'username': 'foodie99',
    },
    {
      'imageUrl': 'https://images.unsplash.com/photo-1682687220742-aba13b6e50ba?w=100&h=100&fit=crop',
      'username': 'nature_is_lit',
    },
  ];

  const StoriesRow({Key? key, this.isLoading = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112,
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE0E0E0),
            width: 0.5,
          ),
        ),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: isLoading ? 6 : _mockStories.length,
        itemBuilder: (context, index) {
          if (isLoading) {
            return const ShimmerStory();
          }

          final story = _mockStories[index];
          return StoryAvatar(
            imageUrl: story['imageUrl']!,
            username: story['username']!,
            isAddStory: index == 0,
          );
        },
      ),
    );
  }
}
