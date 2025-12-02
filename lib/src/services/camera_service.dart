import 'dart:io';
import 'package:camera/camera.dart';

class CameraService {
  CameraController? controller;

  Future<void> init(CameraDescription cam) async {
    controller = CameraController(cam, ResolutionPreset.medium);
    await controller!.initialize();
  }

  Future<XFile?> takePicture() async {
    if (controller == null || !controller!.value.isInitialized) return null;
    return await controller!.takePicture();
  }

  void dispose() {
    controller?.dispose();
  }
}