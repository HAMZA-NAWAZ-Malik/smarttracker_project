import 'package:flutter/foundation.dart';
import '../models/activity.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';
import '../repositories/activity_repository.dart';

class ActivityProvider extends ChangeNotifier {
  final repo = ActivityRepository(api: ApiService(), storage: StorageService());
  List<Activity> activities = [];
  bool loading = false;

  Future<void> loadActivities() async {
    loading = true;
    notifyListeners();
    activities = await repo.fetchAll();
    loading = false;
    notifyListeners();
  }

  Future<void> addActivity(Activity a) async {
    await repo.create(a);
    await loadActivities();
  }

  Future<void> deleteActivity(String id) async {
    await repo.delete(id);
    await loadActivities();
  }
}