import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Manages event creation draft data via SharedPreferences.
/// Handles serialization of complex types (DateTime → ISO string).
class DraftManager {
  static const String _draftKey = 'event_draft';

  /// Saves the current form data as a draft.
  /// Converts non-serializable types before storing.
  static Future<void> saveDraft(Map<String, dynamic> formData) async {
    final prefs = await SharedPreferences.getInstance();
    final serializable = _toSerializable(formData);
    final jsonString = jsonEncode(serializable);
    await prefs.setString(_draftKey, jsonString);
  }

  /// Loads the saved draft, returning null if none exists.
  static Future<Map<String, dynamic>?> loadDraft() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_draftKey);
    if (jsonString == null) return null;

    try {
      final raw = jsonDecode(jsonString) as Map<String, dynamic>;
      return _fromSerializable(raw);
    } catch (e) {
      // Corrupted draft — discard silently
      await clearDraft();
      return null;
    }
  }

  /// Removes the saved draft.
  static Future<void> clearDraft() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_draftKey);
  }

  /// Returns true if a draft exists.
  static Future<bool> hasDraft() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_draftKey);
  }

  // ── Serialization helpers ──────────────────────────

  static Map<String, dynamic> _toSerializable(Map<String, dynamic> data) {
    final result = <String, dynamic>{};

    data.forEach((key, value) {
      if (value is DateTime) {
        result[key] = value.toIso8601String();
        result['__dt_$key'] = true; // marker for deserialization
      } else if (value is List) {
        result[key] = value.map((e) {
          if (e is Map<String, dynamic>) return e;
          return e;
        }).toList();
      } else {
        // Only store JSON-safe primitives
        if (value == null ||
            value is String ||
            value is num ||
            value is bool) {
          result[key] = value;
        }
        // Skip non-serializable values (File objects, etc.)
      }
    });

    return result;
  }

  static Map<String, dynamic> _fromSerializable(Map<String, dynamic> raw) {
    final result = <String, dynamic>{};

    raw.forEach((key, value) {
      if (key.startsWith('__dt_')) return; // skip markers

      if (raw['__dt_$key'] == true && value is String) {
        // Restore DateTime
        result[key] = DateTime.tryParse(value);
      } else if (value is List) {
        result[key] = value.map((e) {
          if (e is Map) return Map<String, dynamic>.from(e);
          return e;
        }).toList();
      } else {
        result[key] = value;
      }
    });

    return result;
  }
}
