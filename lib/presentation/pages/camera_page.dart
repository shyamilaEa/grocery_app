import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:provider/provider.dart';

import '../viewmodels/grocery_viewmodel.dart';
import 'review_page.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  CameraController? _controller;
  bool _isTakingPicture = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    final cameras = await availableCameras();
    final camera = cameras.first;

    _controller = CameraController(
      camera,
      ResolutionPreset.medium,
    );

    await _controller!.initialize();
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<GroceryViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Scan Grocery List')),
      body: _controller == null || !_controller!.value.isInitialized
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Expanded(child: CameraPreview(_controller!)),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isTakingPicture
                    ? null
                    : () async {
                  setState(() => _isTakingPicture = true);
                  try {
                    final image =
                    await _controller!.takePicture();
                    await vm.processImage(image.path);

                    if (!mounted) return;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ReviewPage(),
                      ),
                    );
                  } catch (e) {
                    debugPrint('Camera error: $e');
                  } finally {
                    if (mounted) {
                      setState(() => _isTakingPicture = false);
                    }
                  }
                },
                icon: const Icon(Icons.camera_alt),
                label: const Text('Capture & Scan'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
