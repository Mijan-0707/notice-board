import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists notice read/unread state locally so changes survive app restarts.
class NoticeLocalStorage {
  NoticeLocalStorage(this._prefs);

  static const String _readOverridesKey = 'notice_read_overrides_v1';

  final SharedPreferences _prefs;

  Map<String, bool> loadReadOverrides() {
    final raw = _prefs.getString(_readOverridesKey);
    if (raw == null || raw.isEmpty) return {};

    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((key, value) => MapEntry(key, value as bool));
    } catch (_) {
      return {};
    }
  }

  Future<void> saveReadState(String id, bool isRead) async {
    final overrides = loadReadOverrides();
    overrides[id] = isRead;
    await _prefs.setString(_readOverridesKey, jsonEncode(overrides));
  }

  Future<void> saveAllRead(Iterable<String> ids) async {
    final overrides = loadReadOverrides();
    for (final id in ids) {
      overrides[id] = true;
    }
    await _prefs.setString(_readOverridesKey, jsonEncode(overrides));
  }

  Future<void> clearAll() async {
    await _prefs.remove(_readOverridesKey);
  }
}
