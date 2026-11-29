import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyFavorites = 'literava_favorites';
  static const String _keyFontSize = 'literava_font_size';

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

  // Ukuran font saat membaca
  double getFontSize() {
    return _prefs.getDouble(_keyFontSize) ?? 16.0;
  }

  Future<void> setFontSize(double size) async {
    await _prefs.setDouble(_keyFontSize, size);
  }
}
