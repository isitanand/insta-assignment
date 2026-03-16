import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/feed_provider.dart';
import '../services/pagination_controller.dart';
import '../widgets/stories_row.dart';
import '../widgets/post_card.dart';
import '../widgets/shimmer_post.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  late PaginationController _paginationController;

  @override
  void initState() {
    super.initState();
    // Start initial fetch
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FeedProvider>().fetchInitialPosts();
    });

    _paginationController = PaginationController(
      loadMoreData: () {
        context.read<FeedProvider>().fetchNextPage();
      },
    );
  }

  @override
  void dispose() {
    _paginationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.add, color: Colors.black, size: 28),
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Feature not implemented'), duration: Duration(seconds: 3)),
            );
          },
        ),
        title: const Text(
          'Instagram',
          style: TextStyle(
            fontFamily: 'Billabong',
            fontSize: 32,
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black, size: 28),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Feature not implemented'), duration: Duration(seconds: 3)),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.maps_ugc_outlined, color: Colors.black, size: 26),
            padding: const EdgeInsets.only(right: 12.0, left: 4.0),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Feature not implemented'), duration: Duration(seconds: 3)),
              );
            },
          ),
        ],
      ),
      body: Consumer<FeedProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading && provider.posts.isEmpty) {
            return ListView.builder(
              itemCount: 5, // stories + divider + 3 shimmers
              itemBuilder: (context, index) {
                if (index == 0) return const StoriesRow(isLoading: true);
                if (index == 1) return const Divider(height: 1, color: Color(0xFFE0E0E0));
                return const ShimmerPost();
              },
            );
          }

          return RefreshIndicator(
            onRefresh: () => provider.fetchInitialPosts(),
            child: ListView.builder(
              controller: _paginationController.scrollController,
              itemCount: provider.posts.length + 2, // +1 for stories, +1 for loading indicator
              itemBuilder: (context, index) {
                if (index == 0) {
                  return const Column(
                    children: [
                      StoriesRow(isLoading: false),
                      Divider(height: 1, color: Color(0xFFE0E0E0)),
                    ],
                  );
                }

                final postIndex = index - 1;

                if (postIndex >= provider.posts.length - 2 && !provider.isFetchingMore) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    context.read<FeedProvider>().fetchNextPage();
                  });
                }

                if (postIndex < provider.posts.length) {
                  return Column(
                    children: [
                      PostCard(post: provider.posts[postIndex]),
                      const SizedBox(height: 8),
                    ],
                  );
                } else if (provider.hasMorePosts) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32.0),
                    child: Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.grey,
                      ),
                    ),
                  );
                } else {
                  return const SizedBox(height: 60); // Padding at the end
                }
              },
            ),
          );
        },
      ),
    );
  }
}
