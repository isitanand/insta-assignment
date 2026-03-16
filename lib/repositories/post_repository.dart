import '../models/post_model.dart';

class PostRepository {
  // A set of high-quality sample images from Unsplash
  final List<String> _sampleImages = [
    'https://picsum.photos/500/500?random=1',
    'https://picsum.photos/500/500?random=2',
    'https://picsum.photos/500/500?random=3',
  ];

  final List<String> _sampleAvatars = [
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&h=100&fit=crop',
    'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?w=100&h=100&fit=crop',
    'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=100&h=100&fit=crop',
    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=100&h=100&fit=crop',
    'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=100&h=100&fit=crop',
  ];

  final List<String> _sampleUsernames = [
    'alex_explore',
    'wanderlust_jana',
    'photo_mike',
    'nature_lover88',
    'urban_chic',
    'foodie_adventures',
    'minimalist_style',
  ];

  Future<List<PostModel>> fetchPosts(int page) async {
    // Simulate network latency (1500ms as requested)
    await Future.delayed(const Duration(milliseconds: 1500));

    // Page size is 10 posts
    List<PostModel> fetchedPosts = [];
    int startId = page * 10;
    
    for (int i = 0; i < 10; i++) {
      int currentId = startId + i;
      
      // Generate 1 to 3 images for the carousel
      int numImages = (currentId % 3) + 1;
      List<String> images = [];
      for(int j=0; j<numImages; j++) {
         images.add(_sampleImages[(currentId + j) % _sampleImages.length]);
      }

      fetchedPosts.add(
        PostModel(
          id: currentId.toString(),
          username: _sampleUsernames[currentId % _sampleUsernames.length],
          avatarUrl: _sampleAvatars[currentId % _sampleAvatars.length],
          imageUrls: images,
          caption: 'This is an amazing mock post $currentId to showcase the high fidelity Instagram UI replication with Flutter! #flutter #ui #instagram',
          likesCount: (currentId * 17) % 1500 + 42, // somewhat random likes
          commentCount: (currentId * 11) % 500 + 12, // somewhat random comments
          shareCount: (currentId * 7) % 100 + 3, // somewhat random shares
          isLiked: currentId % 5 == 0,
          isSaved: currentId % 7 == 0,
        ),
      );
    }

    return fetchedPosts;
  }
}
