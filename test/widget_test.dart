import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:project_pertama/main.dart';

/// Titik masuk utama untuk menjalankan pengujian widget (widget test).
void main() {
  // Menguji tampilan awal HalamanProfil serta fungsi tombol tambah dan reset apresiasi.
  testWidgets('HalamanProfil menampilkan profil dan menambah apresiasi', (
    WidgetTester tester,
  ) async {
    // Merender widget utama aplikasi ke dalam lingkungan pengujian.
    await tester.pumpWidget(const ProjectPertamaApp());

    // Memastikan judul halaman dan nilai awal apresiasi tampil di layar.
    expect(find.text('Profil Mahasiswa'), findsOneWidget);
    expect(find.text('Jumlah Apresiasi: 0'), findsOneWidget);

    // Menekan tombol apresiasi (ikon jempol) lalu membangun ulang frame.
    await tester.tap(find.byIcon(Icons.thumb_up));
    await tester.pump();

    // Memastikan jumlah apresiasi bertambah menjadi 1.
    expect(find.text('Jumlah Apresiasi: 1'), findsOneWidget);

    // Menekan tombol reset (ikon refresh) lalu membangun ulang frame.
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump();

    // Memastikan jumlah apresiasi kembali ke 0.
    expect(find.text('Jumlah Apresiasi: 0'), findsOneWidget);
  });
}
