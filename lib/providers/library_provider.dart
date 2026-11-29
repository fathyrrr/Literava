import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/library_service.dart';
import '../services/storage_service.dart';

class LibraryProvider extends ChangeNotifier {
  final StorageService _storageService;

  int _currentIndex = 0;
  String _selectedCategory = 'Semua';
  String _searchQuery = '';
  Set<String> _favoriteIds = {};
  double _fontSize = 16.0;

  LibraryProvider(this._storageService) {
    _favoriteIds = _storageService.getFavorites().toSet();
    _fontSize = _storageService.getFontSize();
  }

  // Getters
  int get currentIndex => _currentIndex;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  double get fontSize => _fontSize;
  List<Book> get allBooks => LibraryService.books;

  // Filter buku berdasarkan kategori dan teks pencarian
  List<Book> get filteredBooks {
    return allBooks.where((book) {
      final matchesCategory = _selectedCategory == 'Semua' ||
          book.category.toLowerCase().contains(_selectedCategory.toLowerCase());
      final matchesQuery = _searchQuery.isEmpty ||
          book.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          book.author.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();
  }

  // Mengambil buku yang ditandai favorit
  List<Book> get favoriteBooks {
    return allBooks.where((book) => _favoriteIds.contains(book.id)).toList();
  }

  bool isFavorite(String bookId) {
    return _favoriteIds.contains(bookId);
  }

  // Fungsi navigasi tab bar
  void setNavIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  // Fungsi filter kategori
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // Fungsi pencarian
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Menambah / menghapus favorit
  void toggleFavorite(String bookId) {
    if (_favoriteIds.contains(bookId)) {
      _favoriteIds.remove(bookId);
    } else {
      _favoriteIds.add(bookId);
    }
    _storageService.setFavorites(_favoriteIds.toList());
    notifyListeners();
  }

  // Mengatur ukuran font membaca
  void setFontSize(double size) {
    _fontSize = size.clamp(13.0, 26.0);
    _storageService.setFontSize(_fontSize);
    notifyListeners();
  }

  void increaseFontSize() => setFontSize(_fontSize + 1.5);
  void decreaseFontSize() => setFontSize(_fontSize - 1.5);
}
