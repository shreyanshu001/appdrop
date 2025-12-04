import 'package:flutter/material.dart';
import '../models/component_model.dart';
import 'banner_widget.dart';
import 'carousel_widget.dart';
import 'grid_widget.dart';
import 'video_widget.dart';
import 'text_block_widget.dart';

class ComponentFactory {
  static Widget createWidget(ComponentModel model) {
    final widget = _buildWidget(model);
    return model.padding != null && model.padding! > 0
        ? Padding(padding: EdgeInsets.all(model.padding!), child: widget)
        : widget;
  }

  static Widget _buildWidget(ComponentModel model) => switch (model.type) {
    'banner' => BannerWidget(model: model as BannerModel),
    'carousel' => CarouselWidget(model: model as CarouselModel),
    'grid' => GridWidget(model: model as GridModel),
    'video' => VideoWidget(model: model as VideoModel),
    'text' => TextBlockWidget(model: model as TextBlockModel),
    final type => _buildUnknown(type),
  };

  static Widget _buildUnknown(String type) => Padding(
    padding: const EdgeInsets.all(16),
    child: Text('Unknown component type: $type'),
  );

  static List<Widget> createWidgets(List<ComponentModel> models) =>
      models.map(createWidget).toList();
}
