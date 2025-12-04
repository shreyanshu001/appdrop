import 'package:flutter_test/flutter_test.dart';
import 'package:appdrop/models/component_model.dart';

void main() {
  group('ComponentModel parsing tests', () {
    test('BannerModel parses correctly from JSON', () {
      final json = {
        'type': 'banner',
        'image': 'https://example.com/image.png',
        'height': 180.0,
        'padding': 16.0,
        'radius': 12.0,
      };

      final model = ComponentModel.fromJson(json) as BannerModel;

      expect(model.type, 'banner');
      expect(model.image, 'https://example.com/image.png');
      expect(model.height, 180.0);
      expect(model.padding, 16.0);
      expect(model.radius, 12.0);
    });

    test('CarouselModel parses correctly from JSON', () {
      final json = {
        'type': 'carousel',
        'images': [
          'https://example.com/img1.png',
          'https://example.com/img2.png',
        ],
        'height': 220.0,
        'autoPlay': true,
        'padding': 12.0,
      };

      final model = ComponentModel.fromJson(json) as CarouselModel;

      expect(model.type, 'carousel');
      expect(model.images.length, 2);
      expect(model.height, 220.0);
      expect(model.autoPlay, true);
      expect(model.padding, 12.0);
    });

    test('GridModel parses correctly from JSON', () {
      final json = {
        'type': 'grid',
        'images': [
          'https://example.com/p1.png',
          'https://example.com/p2.png',
          'https://example.com/p3.png',
        ],
        'columns': 3,
        'spacing': 8.0,
        'padding': 16.0,
      };

      final model = ComponentModel.fromJson(json) as GridModel;

      expect(model.type, 'grid');
      expect(model.images.length, 3);
      expect(model.columns, 3);
      expect(model.spacing, 8.0);
      expect(model.padding, 16.0);
    });

    test('VideoModel parses correctly from JSON', () {
      final json = {
        'type': 'video',
        'url': 'https://example.com/video.mp4',
        'autoPlay': false,
        'loop': true,
        'height': 200.0,
        'padding': 12.0,
      };

      final model = ComponentModel.fromJson(json) as VideoModel;

      expect(model.type, 'video');
      expect(model.url, 'https://example.com/video.mp4');
      expect(model.autoPlay, false);
      expect(model.loop, true);
      expect(model.height, 200.0);
      expect(model.padding, 12.0);
    });

    test('TextBlockModel parses correctly from JSON', () {
      final json = {
        'type': 'text',
        'value': 'Welcome to AppDrop',
        'size': 20.0,
        'font': 'Roboto',
        'weight': 'bold',
        'align': 'center',
        'padding': 16.0,
      };

      final model = ComponentModel.fromJson(json) as TextBlockModel;

      expect(model.type, 'text');
      expect(model.value, 'Welcome to AppDrop');
      expect(model.size, 20.0);
      expect(model.font, 'Roboto');
      expect(model.weight, 'bold');
      expect(model.align, 'center');
      expect(model.padding, 16.0);
    });

    test('PageModel parses full page JSON correctly', () {
      final json = {
        'page': {
          'components': [
            {
              'type': 'banner',
              'image': 'https://example.com/banner.png',
              'height': 180,
              'padding': 16,
            },
            {
              'type': 'text',
              'value': 'Hello World',
              'size': 24,
              'weight': 'bold',
              'align': 'center',
              'padding': 16,
            },
          ],
        },
      };

      final pageModel = PageModel.fromJson(json);

      expect(pageModel.components.length, 2);
      expect(pageModel.components[0].type, 'banner');
      expect(pageModel.components[1].type, 'text');
    });

    test('Components have default values when optional fields are missing', () {
      final carouselJson = {
        'type': 'carousel',
        'images': ['https://example.com/img1.png'],
      };

      final gridJson = {
        'type': 'grid',
        'images': ['https://example.com/p1.png'],
      };

      final videoJson = {
        'type': 'video',
        'url': 'https://example.com/video.mp4',
      };

      final carousel = ComponentModel.fromJson(carouselJson) as CarouselModel;
      final grid = ComponentModel.fromJson(gridJson) as GridModel;
      final video = ComponentModel.fromJson(videoJson) as VideoModel;

      expect(carousel.autoPlay, false);
      expect(grid.columns, 2);
      expect(video.autoPlay, false);
      expect(video.loop, false);
    });
  });
}
