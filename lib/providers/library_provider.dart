import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/library_service.dart';
import '../services/storage_service.dart';

class LibraryProvider extends ChangeNotifier {
  final StorageService _storageService;

  static const String statusReading = 'reading';
  static const String statusWantToRead = 'want_to_read';
  static const String statusFinished = 'finished';

  int _currentIndex = 0;
  String _selectedCategory = 'Semua';
  String _searchQuery = '';
  Set<String> _favoriteIds = {};
  Map<String, String> _readingStatuses = {};
  String _selectedShelfStatus = statusReading;
  double _fontSize = 16.0;

  LibraryProvider(this._storageService) {
    _favoriteIds = _storageService.getFavorites().toSet();
    _readingStatuses = Map<String, String>.from(_storageService.getReadingStatuses());
    _fontSize = _storageService.getFontSize();
  }

  // Getters
  int get currentIndex => _currentIndex;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  double get fontSize => _fontSize;
  String get selectedShelfStatus => _selectedShelfStatus;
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

  // Status Membaca (Rak Saya)
  String? getBookStatus(String bookId) {
    return _readingStatuses[bookId];
  }

  List<Book> getBooksByStatus(String status) {
    return allBooks.where((book) => _readingStatuses[book.id] == status).toList();
  }

  int countBooksByStatus(String status) {
    return allBooks.where((book) => _readingStatuses[book.id] == status).length;
  }

  void setBookStatus(String bookId, String? status) {
    if (status == null || status.isEmpty) {
      _readingStatuses.remove(bookId);
    } else {
      _readingStatuses[bookId] = status;
    }
    _storageService.setReadingStatuses(_readingStatuses);
    notifyListeners();
  }

  void setSelectedShelfStatus(String status) {
    _selectedShelfStatus = status;
    notifyListeners();
  }

  // Helper label status untuk UI
  static String getStatusLabel(String? status) {
    switch (status) {
      case statusReading:
        return 'Sedang Dibaca';
      case statusWantToRead:
        return 'Ingin Dibaca';
      case statusFinished:
        return 'Selesai Dibaca';
      default:
        return 'Belum Ditandai';
    }
  }

  static IconData getStatusIcon(String? status) {
    switch (status) {
      case statusReading:
        return Icons.auto_stories_rounded;
      case statusWantToRead:
        return Icons.bookmark_border_rounded;
      case statusFinished:
        return Icons.check_circle_outline_rounded;
      default:
        return Icons.bookmark_add_outlined;
    }
  }

  static Color getStatusColor(String? status) {
    switch (status) {
      case statusReading:
        return const Color(0xFF8D5B4C); // Warm Terracotta
      case statusWantToRead:
        return const Color(0xFF6B584F); // Muted Walnut
      case statusFinished:
        return const Color(0xFF386641); // Forest Green
      default:
        return const Color(0xFF8A817C); // Muted Grey
    }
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
