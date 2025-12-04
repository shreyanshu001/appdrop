import 'package:flutter/material.dart';
import '../models/component_model.dart';

class TextBlockWidget extends StatelessWidget {
  final TextBlockModel model;

  const TextBlockWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) => Text(
    model.value,
    style: _getStyle(),
    textAlign: _getAlign(),
  );

  TextStyle _getStyle() => TextStyle(
    fontSize: model.size ?? 16,
    fontFamily: model.font,
    fontWeight: _parseWeight(),
    color: _parseColor(),
    height: 1.4,
  );

  FontWeight _parseWeight() => switch (model.weight?.toLowerCase()) {
    'thin' => FontWeight.w100,
    'extralight' || 'extra-light' => FontWeight.w200,
    'light' => FontWeight.w300,
    'normal' || 'regular' => FontWeight.w400,
    'medium' => FontWeight.w500,
    'semibold' || 'semi-bold' => FontWeight.w600,
    'bold' => FontWeight.w700,
    'extrabold' || 'extra-bold' => FontWeight.w800,
    'black' => FontWeight.w900,
    _ => FontWeight.normal,
  };

  TextAlign _getAlign() => switch (model.align?.toLowerCase()) {
    'left' => TextAlign.left,
    'right' => TextAlign.right,
    'center' => TextAlign.center,
    'justify' => TextAlign.justify,
    'start' => TextAlign.start,
    'end' => TextAlign.end,
    _ => TextAlign.start,
  };

  Color _parseColor() {
    if (model.color == null) return Colors.black87;

    final hex = model.color!.replaceAll('#', '');
    if (hex.length == 6) {
      try {
        return Color(int.parse('FF$hex', radix: 16));
      } catch (_) {}
    }
    if (hex.length == 8) {
      try {
        return Color(int.parse(hex, radix: 16));
      } catch (_) {}
    }

    return switch (model.color!.toLowerCase()) {
      'red' => Colors.red,
      'blue' => Colors.blue,
      'green' => Colors.green,
      'yellow' => Colors.yellow,
      'orange' => Colors.orange,
      'purple' => Colors.purple,
      'pink' => Colors.pink,
      'black' => Colors.black,
      'white' => Colors.white,
      'grey' || 'gray' => Colors.grey,
      'teal' => Colors.teal,
      'cyan' => Colors.cyan,
      'brown' => Colors.brown,
      'indigo' => Colors.indigo,
      'amber' => Colors.amber,
      _ => Colors.black87,
    };
  }
}
