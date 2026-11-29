import '../data/library_books_data.dart';
import '../models/book.dart';

class LibraryService {
  // Mengambil seluruh koleksi 16 buku
  static List<Book> get books => LibraryBooksData.books;

  // Daftar kategori buku untuk filter
  static const List<String> categories = [
    'Semua',
    'Fiksi Klasik',
    'Filsafat',
    'Sejarah',
    'Sains Purba',
  ];

  // Mencari buku berdasarkan ID
  static Book getBookById(String id) {
    return books.firstWhere(
      (b) => b.id == id,
      orElse: () => books.first,
    );
  }
}
