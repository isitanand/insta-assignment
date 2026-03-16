import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../repositories/post_repository.dart';

class FeedProvider with ChangeNotifier {
  final PostRepository _repository;
  
  final List<PostModel> _posts = [];
  bool _isLoading = false;
  bool _isFetchingMore = false;
  int _currentPage = 0;
  bool _hasMorePosts = true;

  FeedProvider({required PostRepository repository}) : _repository = repository;

  List<PostModel> get posts => _posts;
  bool get isLoading => _isLoading;
  bool get isFetchingMore => _isFetchingMore;
  int get currentPage => _currentPage;
  bool get hasMorePosts => _hasMorePosts;

  Future<void> fetchInitialPosts() async {
    if (_isLoading) return;
    
    _isLoading = true;
    _currentPage = 0;
    _posts.clear();
    _hasMorePosts = true;
    notifyListeners();

    try {
      final newPosts = await _repository.fetchPosts(_currentPage);
      _posts.addAll(newPosts);
      _currentPage++;
    } catch (e) {
      // Handle error in a real app
      debugPrint('Error fetching posts: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchNextPage() async {
    if (_isFetchingMore || _isLoading || !_hasMorePosts) return;

    _isFetchingMore = true;
    notifyListeners();

    try {
      final newPosts = await _repository.fetchPosts(_currentPage);
      if (newPosts.isEmpty) {
        _hasMorePosts = false;
      } else {
        _posts.addAll(newPosts);
        _currentPage++;
      }
    } catch (e) {
      debugPrint('Error fetching next page: $e');
    } finally {
      _isFetchingMore = false;
      notifyListeners();
    }
  }

  void toggleLike(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final post = _posts[index];
      final newIsLiked = !post.isLiked;
      
      _posts[index] = post.copyWith(
        isLiked: newIsLiked,
        likesCount: post.likesCount + (newIsLiked ? 1 : -1),
      );
      notifyListeners();
    }
  }

  void toggleSave(String postId) {
    final index = _posts.indexWhere((p) => p.id == postId);
    if (index != -1) {
      final post = _posts[index];
      _posts[index] = post.copyWith(isSaved: !post.isSaved);
      notifyListeners();
    }
  }
}
