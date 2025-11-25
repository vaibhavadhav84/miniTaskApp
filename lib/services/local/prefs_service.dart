import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  static const _kFilterKey = 'task_filter';
  static const _kLastSyncKey = 'last_sync';

  Future<void> setFilter(String filter) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_kFilterKey, filter);
  }

  Future<String?> getFilter() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_kFilterKey);
  }

  Future<void> setLastSync(DateTime dt) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(_kLastSyncKey, dt.toIso8601String());
  }

  Future<DateTime?> getLastSync() async {
    final prefs = await SharedPreferences.getInstance();
    final s = prefs.getString(_kLastSyncKey);
    return s != null ? DateTime.parse(s) : null;
  }
}
