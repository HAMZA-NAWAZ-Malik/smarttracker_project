import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/activity_provider.dart';

class ActivityListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<ActivityProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Activity History')),
      body: prov.loading
        ? Center(child: CircularProgressIndicator())
        : ListView.builder(
            itemCount: prov.activities.length,
            itemBuilder: (ctx, i) {
              final a = prov.activities[i];
              return ListTile(
                title: Text('Activity at ${a.latitude}, ${a.longitude}'),
                subtitle: Text(a.timestamp),
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () => prov.deleteActivity(a.id ?? ''),
                ),
              );
            },
          ),
    );
  }
}