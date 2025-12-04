import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/component_model.dart';
import 'component_factory.dart';

class PageRenderer extends StatelessWidget {
  final String jsonData;

  const PageRenderer({super.key, required this.jsonData});

  @override
  Widget build(BuildContext context) {
    try {
      final data = json.decode(jsonData) as Map<String, dynamic>;
      final page = PageModel.fromJson(data);
      return _buildContent(page.components);
    } catch (e) {
      return _buildError(e);
    }
  }

  Widget _buildContent(List<ComponentModel> components) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          ...ComponentFactory.createWidgets(components),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildError(Object error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
            const SizedBox(height: 16),
            const Text(
              'Error Parsing JSON',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              error.toString(),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}

class PageModelRenderer extends StatelessWidget {
  final PageModel pageModel;

  const PageModelRenderer({super.key, required this.pageModel});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    physics: const BouncingScrollPhysics(),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 16),
        ...ComponentFactory.createWidgets(pageModel.components),
        const SizedBox(height: 32),
      ],
    ),
  );
}
