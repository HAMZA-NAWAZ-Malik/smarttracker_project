import 'package:flutter/material.dart';
import '../models/activity.dart';

class ActivityCard extends StatelessWidget {
  final Activity activity;
  ActivityCard({required this.activity});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text('${activity.latitude}, ${activity.longitude}'),
        subtitle: Text(activity.timestamp),
      ),
    );
  }
}