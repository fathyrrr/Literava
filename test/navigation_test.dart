import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:literava/main.dart';
import 'package:literava/providers/library_provider.dart';
import 'package:literava/screens/main_screen.dart';
import 'package:literava/services/storage_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Literava full navigation test between tabs and reading screen',
      (WidgetTester tester) async {
    // Set viewport tinggi agar muat di test runner
    tester.view.physicalSize = const Size(1080, 2200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final storageService = StorageService();
    await storageService.init();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => LibraryProvider(storageService),
          ),
        ],
        child: const LiteravaApp(home: MainScreen()),
      ),
    );

    await tester.pump(const Duration(milliseconds: 300));

    // 1. Verify Katalog Tab
    expect(find.text('LITERAVA'), findsOneWidget);

    // 2. Navigate to Favorit Tab
    await tester.tap(find.text('Favorit'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Buku Favorit'), findsOneWidget);

    // 3. Navigate to Tentang Tab
    await tester.tap(find.text('Tentang'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Tentang Aplikasi'), findsOneWidget);
    expect(find.text('Proyek Pemrograman Mobile'), findsOneWidget);

    // 4. Return to Katalog Tab
    await tester.tap(find.text('Katalog'));
    await tester.pump(const Duration(milliseconds: 300));

    // 5. Tap first book to open Detail Screen
    final firstBookFinder = find.text('The Adventures of Sherlock Holmes');
    expect(firstBookFinder, findsOneWidget);
    await tester.tap(firstBookFinder);
    await tester.pumpAndSettle();

    expect(find.text('Detail Buku'), findsOneWidget);
    expect(find.text('BACA BUKU SEKARANG'), findsOneWidget);

    // 6. Tap Baca Buku Sekarang to open Reading Screen
    await tester.tap(find.text('BACA BUKU SEKARANG'));
    await tester.pumpAndSettle();

    expect(find.text('A Scandal in Bohemia'), findsOneWidget);
  });
}
