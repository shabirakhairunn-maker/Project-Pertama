import 'package:flutter/material.dart';

/// Titik masuk utama (entry point) aplikasi Flutter.
/// Fungsi ini memanggil [runApp] untuk menampilkan widget root [ProjectPertamaApp].
void main() {
  runApp(const ProjectPertamaApp());
}

/// Root widget aplikasi menggunakan MaterialApp (Material Design 3).
class ProjectPertamaApp extends StatelessWidget {
  const ProjectPertamaApp({super.key});

  /// Membangun konfigurasi dasar aplikasi seperti judul, tema warna,
  /// dan halaman awal ([HalamanProfil]).
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Project Pertama - Profil Mahasiswa',
      debugShowCheckedModeBanner: false,
    theme: ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFD81B60),
    primary: const Color(0xFFD81B60),
    onPrimary: Colors.white,
    secondary: const Color(0xFF00E5FF),
    onSecondary: const Color(0xFF002F36),
    primaryContainer: const Color(0xFFB2F5FF),
    onPrimaryContainer: const Color(0xFF002F36),
    inversePrimary: const Color(0xFFFF80AB),
  ),
  scaffoldBackgroundColor: const Color(0xFFFFF0F6),
  useMaterial3: true,
),
      home: const HalamanProfil(),
    );
  }
}

/// Halaman utama menggunakan StatefulWidget karena memiliki state _jumlahLike.
class HalamanProfil extends StatefulWidget {
  const HalamanProfil({super.key});

  /// Membuat dan mengembalikan objek state [_HalamanProfilState]
  /// yang mengelola data dinamis pada [HalamanProfil].
  @override
  State<HalamanProfil> createState() => _HalamanProfilState();
}

class _HalamanProfilState extends State<HalamanProfil> {
  // Menyimpan jumlah apresiasi (like) yang diberikan pengguna.
  int _jumlahLike = 0;

  /// Menambah jumlah apresiasi sebanyak 1 dan memicu pembaruan tampilan (UI)
  /// melalui [setState].
  void _tambahApresiasi() {
    setState(() {
      _jumlahLike++;
    });
  }

  /// Mengatur ulang (reset) jumlah apresiasi kembali ke 0 dan memperbarui
  /// tampilan melalui [setState].
  void _resetApresiasi() {
    setState(() {
      _jumlahLike = 0;
    });
  }

  /// Membangun antarmuka pengguna (UI) halaman profil yang terdiri dari:
  /// - [AppBar] dengan tombol reset apresiasi
  /// - [Drawer] sebagai menu navigasi samping
  /// - [Card] di bagian tengah untuk menampilkan data profil dan jumlah apresiasi
  /// - [FloatingActionButton] untuk menambah apresiasi
  @override
  Widget build(BuildContext context) {
    // Mengambil skema warna aktif dari tema aplikasi.
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Mahasiswa'),
        centerTitle: true,
        backgroundColor: colorScheme.inversePrimary,
        actions: [
          IconButton(
            onPressed: _resetApresiasi,
            tooltip: 'Reset Apresiasi',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: colorScheme.primary),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.flutter_dash, color: Colors.white, size: 42),
                  SizedBox(height: 8),
                  Text(
                    'Pemrograman Mobile',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Project Pertama Flutter',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profil Mahasiswa'),
              // Menutup drawer saat item menu ditekan.
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('Tentang Aplikasi'),
              // Menutup drawer saat item menu ditekan.
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 32.0,
                vertical: 28.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: colorScheme.primary,
                    child: const Icon(
                      Icons.person,
                      size: 54,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Shabira Khairun Nisa',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'NIM: 241080200147 | Teknik Informatika',
                    style: TextStyle(
                      fontSize: 14,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Jumlah Apresiasi: $_jumlahLike',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
  onPressed: _tambahApresiasi,
  tooltip: 'Beri Apresiasi',
  backgroundColor: colorScheme.secondary,
  foregroundColor: colorScheme.onSecondary,
  child: const Icon(Icons.thumb_up),
),
    );
  }
}