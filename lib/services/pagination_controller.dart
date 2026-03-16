import 'package:flutter/material.dart';

class PaginationController {
  final ScrollController scrollController;
  final VoidCallback loadMoreData;
  final double threshold;

  PaginationController({
    required this.loadMoreData,
    this.threshold = 500.0, // Roughly 2 items tall to start fetching early
  }) : scrollController = ScrollController() {
    scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (scrollController.position.pixels >= 
        scrollController.position.maxScrollExtent - threshold) {
      loadMoreData();
    }
  }

  void dispose() {
    scrollController.removeListener(_scrollListener);
    scrollController.dispose();
  }
}
