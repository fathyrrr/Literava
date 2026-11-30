import 'package:flutter_test/flutter_test.dart';
import 'package:literava/data/library_books_data.dart';

void main() {
  test('audit all 16 books chapters content quality', () {
    final books = LibraryBooksData.books;
    print('Total books: ${books.length}');

    for (int i = 0; i < books.length; i++) {
      final b = books[i];
      print('========================================================');
      print('[$i] ${b.title} (${b.author}) - Chapters: ${b.chapters.length}');
      for (int c = 0; c < b.chapters.length; c++) {
        final ch = b.chapters[c];
        final cleanContent = ch.content.replaceAll(RegExp(r'\s+'), ' ').trim();
        final preview = cleanContent.length > 150 ? cleanContent.substring(0, 150) : cleanContent;
        print('  Ch ${c + 1} (${ch.chapterNumber} - ${ch.title}): [len: ${ch.content.length}] $preview');
      }
    }
  });
}
