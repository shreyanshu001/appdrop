import 'package:flutter/material.dart';
import 'widgets/page_renderer.dart';

void main() => runApp(const AppDropEngine());

class AppDropEngine extends StatelessWidget {
  const AppDropEngine({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AppDrop Widget Engine',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const DynamicPage(),
    );
  }
}

class DynamicPage extends StatelessWidget {
  const DynamicPage({super.key});

  static const String sampleJson = '''
{
  "page": {
    "components": [
      {
        "type": "text",
        "value": "Welcome to AppDrop",
        "size": 28,
        "weight": "bold",
        "align": "center",
        "color": "#1a1a1a",
        "padding": 16
      },
      {
        "type": "text",
        "value": "Your dynamic widget rendering engine",
        "size": 16,
        "weight": "normal",
        "align": "center",
        "color": "#666666",
        "padding": 8
      },
      {
        "type": "banner",
        "image": "https://picsum.photos/800/400?random=1",
        "height": 180,
        "padding": 16,
        "radius": 16
      },
      {
        "type": "text",
        "value": "Featured Products",
        "size": 22,
        "weight": "semibold",
        "align": "left",
        "padding": 16
      },
      {
        "type": "carousel",
        "images": [
          "https://picsum.photos/600/400?random=2",
          "https://picsum.photos/600/400?random=3",
          "https://picsum.photos/600/400?random=4",
          "https://picsum.photos/600/400?random=5"
        ],
        "height": 220,
        "autoPlay": true,
        "padding": 12
      },
      {
        "type": "text",
        "value": "Browse Categories",
        "size": 22,
        "weight": "semibold",
        "align": "left",
        "padding": 16
      },
      {
        "type": "grid",
        "images": [
          "https://picsum.photos/300/300?random=6",
          "https://picsum.photos/300/300?random=7",
          "https://picsum.photos/300/300?random=8",
          "https://picsum.photos/300/300?random=9",
          "https://picsum.photos/300/300?random=10",
          "https://picsum.photos/300/300?random=11"
        ],
        "columns": 3,
        "spacing": 10,
        "padding": 16
      },
      {
        "type": "text",
        "value": "Watch Our Demo",
        "size": 22,
        "weight": "semibold",
        "align": "left",
        "padding": 16
      },
      {
        "type": "video",
        "url": "https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4",
        "autoPlay": false,
        "loop": true,
        "height": 250,
        "padding": 16
      },
      {
        "type": "text",
        "value": "New Arrivals",
        "size": 22,
        "weight": "semibold",
        "align": "left",
        "padding": 16
      },
      {
        "type": "grid",
        "images": [
          "https://picsum.photos/400/400?random=12",
          "https://picsum.photos/400/400?random=13",
          "https://picsum.photos/400/400?random=14",
          "https://picsum.photos/400/400?random=15"
        ],
        "columns": 2,
        "spacing": 12,
        "padding": 16
      },
      {
        "type": "banner",
        "image": "https://picsum.photos/800/300?random=16",
        "height": 150,
        "padding": 16,
        "radius": 12
      },
      {
        "type": "text",
        "value": "© 2024 AppDrop. All rights reserved.",
        "size": 14,
        "weight": "normal",
        "align": "center",
        "color": "#999999",
        "padding": 24
      }
    ]
  }
}
''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'AppDrop',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation1, animation2) => const DynamicPage(),
                transitionDuration: Duration.zero,
              ),
            ),
          ),
        ],
      ),
      body: const PageRenderer(jsonData: sampleJson),
    );
  }
}
