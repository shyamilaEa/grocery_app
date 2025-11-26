import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:provider/provider.dart';

import '../viewmodels/grocery_viewmodel.dart';
import 'review_page.dart';

class CapturePage extends StatefulWidget {
  const CapturePage({super.key});

  @override
  State<CapturePage> createState() => _CapturePageState();
}

class _CapturePageState extends State<CapturePage> {
  CameraController? controller;

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  Future<void> initCamera() async {
    final cameras = await availableCameras();
    controller = CameraController(cameras.first, ResolutionPreset.medium);
    await controller!.initialize();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (controller == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Scan Grocery List')),
      body: Column(
        children: [
          Expanded(child: CameraPreview(controller!)),
          ElevatedButton(
            onPressed: () async {
              final file = await controller!.takePicture();
              await context.read<GroceryViewModel>().processImage(file.path);
              if (mounted) {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ReviewPage()));
              }
            },
            child: const Text('Capture & Scan'),
          ),
        ],
      ),
    );
  }
}
