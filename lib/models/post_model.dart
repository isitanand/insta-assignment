class PostModel {
  final String id;
  final String username;
  final String avatarUrl;
  final List<String> imageUrls;
  final String caption;
  int likesCount;
  int commentCount;
  int shareCount;
  bool isLiked;
  bool isSaved;

  PostModel({
    required this.id,
    required this.username,
    required this.avatarUrl,
    required this.imageUrls,
    required this.caption,
    required this.likesCount,
    required this.commentCount,
    required this.shareCount,
    this.isLiked = false,
    this.isSaved = false,
  });

  PostModel copyWith({
    String? id,
    String? username,
    String? avatarUrl,
    List<String>? imageUrls,
    String? caption,
    int? likesCount,
    int? commentCount,
    int? shareCount,
    bool? isLiked,
    bool? isSaved,
  }) {
    return PostModel(
      id: id ?? this.id,
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      imageUrls: imageUrls ?? this.imageUrls,
      caption: caption ?? this.caption,
      likesCount: likesCount ?? this.likesCount,
      commentCount: commentCount ?? this.commentCount,
      shareCount: shareCount ?? this.shareCount,
      isLiked: isLiked ?? this.isLiked,
      isSaved: isSaved ?? this.isSaved,
    );
  }
}
