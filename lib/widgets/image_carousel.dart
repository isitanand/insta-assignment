import 'package:flutter/material.dart';
import 'pinch_zoom_image.dart';

class ImageCarousel extends StatefulWidget {
  final List<String> imageUrls;
  final Function(int) onPageChanged;

  const ImageCarousel({
    Key? key,
    required this.imageUrls,
    required this.onPageChanged,
  }) : super(key: key);

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.0, // Instagram square format for feed
      child: PageView.builder(
        controller: _pageController,
        onPageChanged: widget.onPageChanged,
        itemCount: widget.imageUrls.length,
        itemBuilder: (context, index) {
          return PinchZoomImage(imageUrl: widget.imageUrls[index]);
        },
      ),
    );
  }
}
