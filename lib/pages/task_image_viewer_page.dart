// lib/pages/task_image_viewer_page.dart

import 'package:flutter/material.dart';

class TaskImageViewerPage extends StatelessWidget {
  final String imageUrl;
  const TaskImageViewerPage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รูปภาพหลักฐานการทำงาน'),
        backgroundColor: Colors.black,
      ),
      backgroundColor: Colors.black,
      body: Center(
        child: InteractiveViewer(
          panEnabled: true,
          minScale: 0.5,
          maxScale: 4,
          child: Image.network(imageUrl),
        ),
      ),
    );
  }
}
