import 'package:flutter/material.dart';
import '../models/component_model.dart';

class GridWidget extends StatelessWidget {
  final GridModel model;

  const GridWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final columns = model.columns > 0 ? model.columns : 2;
    final spacing = model.spacing ?? 8;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: 1,
      ),
      itemCount: model.images.length,
      itemBuilder: (_, index) => _GridItem(
        url: model.images[index],
        index: index,
      ),
    );
  }
}

class _GridItem extends StatelessWidget {
  final String url;
  final int index;

  const _GridItem({required this.url, required this.index});

  static const _gradientColors = [
    Colors.teal,
    Colors.orange,
    Colors.pink,
    Colors.blue,
    Colors.purple,
    Colors.green,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          url,
          fit: BoxFit.cover,
          loadingBuilder: (_, child, progress) {
            if (progress == null) return child;
            return Container(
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
            final color = _gradientColors[index % _gradientColors.length];
            return Container(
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
                    const Icon(Icons.grid_view_rounded, size: 32, color: Colors.white70),
                    const SizedBox(height: 4),
                    Text(
                      'Item ${index + 1}',
                      style: const TextStyle(color: Colors.white70, fontSize: 12),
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
}
