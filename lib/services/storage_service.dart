import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyFavorites = 'literava_favorites';
  static const String _keyFontSize = 'literava_font_size';
  static const String _keyReadingStatus = 'literava_reading_status';

  late SharedPreferences _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Daftar ID buku favorit
  List<String> getFavorites() {
    return _prefs.getStringList(_keyFavorites) ?? ['book_dunia_sophie'];
  }

  Future<void> setFavorites(List<String> favorites) async {
    await _prefs.setStringList(_keyFavorites, favorites);
  }

  // Status membaca buku (Map: bookId -> status: 'want_to_read', 'reading', 'finished')
  Map<String, String> getReadingStatuses() {
    final raw = _prefs.getString(_keyReadingStatus);
    if (raw == null || raw.isEmpty) {
      // Data awal yang realistis untuk demo presentasi mahasiswa
      return {
        'book_count_of_monte_cristo': 'reading',
        'book_dunia_sophie': 'finished',
        'book_sherlock_holmes_study_in_scarlet': 'want_to_read',
      };
    }
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((k, v) => MapEntry(k, v.toString()));
    } catch (_) {
      return {};
    }
  }

  Future<void> setReadingStatuses(Map<String, String> statuses) async {
    await _prefs.setString(_keyReadingStatus, jsonEncode(statuses));
  }

  // Ukuran font saat membaca
  double getFontSize() {
    return _prefs.getDouble(_keyFontSize) ?? 16.0;
  }

  Future<void> setFontSize(double size) async {
    await _prefs.setDouble(_keyFontSize, size);
  }
}
