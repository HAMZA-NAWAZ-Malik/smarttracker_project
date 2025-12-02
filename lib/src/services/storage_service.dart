import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/activity.dart';

class StorageService {
  static const String key = 'recentActivities';

  Future<void> saveRecent(List<Activity> activities) async {
    final prefs = await SharedPreferences.getInstance();
    final toSave = activities.map((a) => a.toJson()).toList();
    await prefs.setString(key, jsonEncode(toSave));
  }

  Future<List<Activity>> loadRecent() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null) return [];
    final List data = jsonDecode(raw);
    return data.map((j) => Activity.fromJson(j)).toList();
  }
}