import 'dart:async';
import 'package:flutter/material.dart';
import '../models/component_model.dart';

class CarouselWidget extends StatefulWidget {
  final CarouselModel model;

  const CarouselWidget({super.key, required this.model});

  @override
  State<CarouselWidget> createState() => _CarouselWidgetState();
}

class _CarouselWidgetState extends State<CarouselWidget> {
  late PageController _controller;
  int _currentIndex = 0;
  Timer? _autoPlayTimer;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.9);
    if (widget.model.autoPlay && widget.model.images.length > 1) {
      _startAutoplay();
    }
  }

  void _startAutoplay() {
    _autoPlayTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (_controller.hasClients) {
        final nextIndex = (_currentIndex + 1) % widget.model.images.length;
        _controller.animateToPage(
          nextIndex,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _autoPlayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = widget.model.height ?? 220;
    final spacing = widget.model.spacing ?? 12;
    final count = widget.model.images.length;

    return Column(
      children: [
        SizedBox(
          height: height,
          child: PageView.builder(
            controller: _controller,
            onPageChanged: (index) => setState(() => _currentIndex = index),
            itemCount: count,
            itemBuilder: (_, index) => AnimatedBuilder(
              animation: _controller,
              builder: (_, _) {
                final scale = _getScale(index, height);
                return Center(
                  child: Transform.scale(
                    scale: scale,
                    child: _buildImageCard(index, height, spacing),
                  ),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 12),
        _buildIndicators(count),
      ],
    );
  }

  double _getScale(int index, double height) {
    if (!_controller.position.haveDimensions) return 1.0;
    final distance = (_controller.page! - index).abs();
    return (1 - (distance * 0.1)).clamp(0.9, 1.0);
  }

  Widget _buildImageCard(int index, double height, double spacing) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: spacing / 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.network(
          widget.model.images[index],
          fit: BoxFit.cover,
          loadingBuilder: (_, child, progress) {
            if (progress == null) return child;
            return Container(
              height: height,
              color: Colors.grey[200],
              child: Center(
                child: CircularProgressIndicator(
                  value: progress.expectedTotalBytes != null
                      ? progress.cumulativeBytesLoaded / progress.expectedTotalBytes!
                      : null,
                  strokeWidth: 2,
                  color: Colors.deepPurple,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            final color = Colors.primaries[index % Colors.primaries.length];
            return Container(
              height: height,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color.shade300, color.shade600],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.image_outlined, size: 40, color: Colors.white70),
                    const SizedBox(height: 8),
                    Text(
                      'Image ${index + 1}',
                      style: const TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildIndicators(int count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: _currentIndex == index ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: _currentIndex == index ? Colors.deepPurple : Colors.grey[300],
          ),
        ),
      ),
    );
  }
}
