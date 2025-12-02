import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/activity.dart';
import 'dart:io';
import '../providers/activity_provider.dart';

class CaptureScreen extends StatefulWidget {
  @override
  _CaptureScreenState createState() => _CaptureScreenState();
}

class _CaptureScreenState extends State<CaptureScreen> {
  // NOTE: This is a placeholder. For a full camera integration,
  // initialize CameraController and show camera preview.
  File? imageFile;

  void _simulateCapture() {
    final prov = Provider.of<ActivityProvider>(context, listen: false);
    final now = DateTime.now().toUtc().toIso8601String();
    // This is a simulation. Replace with actual file upload & API create.
    final activity = Activity(latitude: 0.0, longitude: 0.0, imageUrl: 'local/sample.jpg', timestamp: now);
    prov.addActivity(activity);
    showDialog(context: context, builder: (_) => AlertDialog(title:Text('Captured'),content:Text('Activity created (simulated)'))).then((_) => Navigator.pop(context));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Text('Capture')),
      body: Center(
        child: ElevatedButton(
          onPressed: _simulateCapture,
          child: Text('Simulate Capture & Upload'),
        ),
      ),
    );
  }
}