import '../models/activity.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class ActivityRepository {
  final ApiService api;
  final StorageService storage;

  ActivityRepository({required this.api, required this.storage});

  Future<List<Activity>> fetchAll() async {
    try {
      final list = await api.getActivities();
      // keep recent 5 in local storage
      final recent = list.take(5).toList();
      await storage.saveRecent(recent);
      return list;
    } catch (e) {
      // fallback: return local cached
      return await storage.loadRecent();
    }
  }

  Future<bool> create(Activity activity) => api.createActivity(activity);

  Future<bool> delete(String id) => api.deleteActivity(id);

  Future<List<Activity>> loadRecentLocal() => storage.loadRecent();
}