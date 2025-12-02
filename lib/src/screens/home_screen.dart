import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/activity_provider.dart';
import 'activity_list_screen.dart';
import 'capture_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<ActivityProvider>(context, listen:false);
    return Scaffold(
      appBar: AppBar(title: Text('SmartTracker')),
      body: Center(child: Text('Map placeholder - integrate google_maps_flutter')),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton.extended(
            heroTag: 'capture',
            onPressed: () async {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CaptureScreen()));
            },
            label: Text('Capture Activity'),
            icon: Icon(Icons.camera_alt),
          ),
          SizedBox(height:10),
          FloatingActionButton.extended(
            heroTag: 'history',
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => ActivityListScreen()));
            },
            label: Text('History'),
            icon: Icon(Icons.list),
          ),
        ],
      ),
    );
  }
}