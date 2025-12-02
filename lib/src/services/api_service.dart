import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/activity.dart';

class ApiService {
  // TODO: set your API base URL here
  final String baseUrl = "http://10.0.2.2:3000/api";

  Future<List<Activity>> getActivities() async {
    final res = await http.get(Uri.parse("$baseUrl/activities"));
    if (res.statusCode == 200) {
      final List data = jsonDecode(res.body);
      return data.map((j) => Activity.fromJson(j)).toList();
    } else {
      throw Exception('Failed to load activities');
    }
  }

  Future<bool> createActivity(Activity activity) async {
    final res = await http.post(Uri.parse("$baseUrl/activities"),
      headers: {'Content-Type':'application/json'},
      body: jsonEncode(activity.toJson()),
    );
    return res.statusCode == 201 || res.statusCode == 200;
  }

  Future<bool> deleteActivity(String id) async {
    final res = await http.delete(Uri.parse("$baseUrl/activities/$id"));
    return res.statusCode == 200;
  }
}