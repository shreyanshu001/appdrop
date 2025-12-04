abstract class ComponentModel {
  final String type;
  final double? padding;

  ComponentModel({required this.type, this.padding});

  factory ComponentModel.fromJson(Map<String, dynamic> json) {
    return switch (json['type'] as String) {
      'banner' => BannerModel.fromJson(json),
      'carousel' => CarouselModel.fromJson(json),
      'grid' => GridModel.fromJson(json),
      'video' => VideoModel.fromJson(json),
      'text' => TextBlockModel.fromJson(json),
      final type => throw Exception('Unknown component type: $type'),
    };
  }
}

class BannerModel extends ComponentModel {
  final String image;
  final double? height;
  final double? radius;

  BannerModel({
    required this.image,
    this.height,
    this.radius,
    super.padding,
  }) : super(type: 'banner');

  factory BannerModel.fromJson(Map<String, dynamic> json) => BannerModel(
    image: json['image'] as String,
    height: (json['height'] as num?)?.toDouble(),
    radius: (json['radius'] as num?)?.toDouble(),
    padding: (json['padding'] as num?)?.toDouble(),
  );
}

class CarouselModel extends ComponentModel {
  final List<String> images;
  final double? height;
  final bool autoPlay;
  final double? spacing;

  CarouselModel({
    required this.images,
    this.height,
    this.autoPlay = false,
    this.spacing,
    super.padding,
  }) : super(type: 'carousel');

  factory CarouselModel.fromJson(Map<String, dynamic> json) => CarouselModel(
    images: List<String>.from(json['images'] as List),
    height: (json['height'] as num?)?.toDouble(),
    autoPlay: json['autoPlay'] as bool? ?? false,
    spacing: (json['spacing'] as num?)?.toDouble(),
    padding: (json['padding'] as num?)?.toDouble(),
  );
}

class GridModel extends ComponentModel {
  final List<String> images;
  final int columns;
  final double? spacing;

  GridModel({
    required this.images,
    this.columns = 2,
    this.spacing,
    super.padding,
  }) : super(type: 'grid');

  factory GridModel.fromJson(Map<String, dynamic> json) => GridModel(
    images: List<String>.from(json['images'] as List),
    columns: json['columns'] as int? ?? 2,
    spacing: (json['spacing'] as num?)?.toDouble(),
    padding: (json['padding'] as num?)?.toDouble(),
  );
}

class VideoModel extends ComponentModel {
  final String url;
  final bool autoPlay;
  final bool loop;
  final double? height;

  VideoModel({
    required this.url,
    this.autoPlay = false,
    this.loop = false,
    this.height,
    super.padding,
  }) : super(type: 'video');

  factory VideoModel.fromJson(Map<String, dynamic> json) => VideoModel(
    url: json['url'] as String,
    autoPlay: json['autoPlay'] as bool? ?? false,
    loop: json['loop'] as bool? ?? false,
    height: (json['height'] as num?)?.toDouble(),
    padding: (json['padding'] as num?)?.toDouble(),
  );
}

class TextBlockModel extends ComponentModel {
  final String value;
  final double? size;
  final String? font;
  final String? weight;
  final String? align;
  final String? color;

  TextBlockModel({
    required this.value,
    this.size,
    this.font,
    this.weight,
    this.align,
    this.color,
    super.padding,
  }) : super(type: 'text');

  factory TextBlockModel.fromJson(Map<String, dynamic> json) => TextBlockModel(
    value: json['value'] as String,
    size: (json['size'] as num?)?.toDouble(),
    font: json['font'] as String?,
    weight: json['weight'] as String?,
    align: json['align'] as String?,
    color: json['color'] as String?,
    padding: (json['padding'] as num?)?.toDouble(),
  );
}

class PageModel {
  final List<ComponentModel> components;

  PageModel({required this.components});

  factory PageModel.fromJson(Map<String, dynamic> json) {
    final pageData = json['page'] as Map<String, dynamic>;
    final componentsList = pageData['components'] as List;

    return PageModel(
      components: componentsList
          .map((c) => ComponentModel.fromJson(c as Map<String, dynamic>))
          .toList(),
    );
  }
}
