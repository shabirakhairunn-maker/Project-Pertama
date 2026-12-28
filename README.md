# Project Pertama — Profil Mahasiswa (Flutter)

Tugas **Pertemuan 14 - Dart Fundamental & Dasar Framework Flutter**
Mata Kuliah Pemrograman Mobile — Informatika

- **Nama:** Shabira Khairun Nisa
- **NIM:** 241080200147
- **Program Studi:** Teknik Informatika
- **Tema Warna (Material 3):** Hot Magenta (`#D81B60`) & Electric Cyan (`#00E5FF`)

## Daftar Isi Tugas
1. **Latihan Dart (`latihan_dart.dart`):** Implementasi `class Mahasiswa` dengan null safety (`String? catatan`). Jalankan dengan:
   ```bash
   dart run latihan_dart.dart
   ```
2. **Modifikasi `project_pertama` (`lib/main.dart`):** Mengubah Nama, NIM, Prodi menjadi data diri dan mengganti `seedColor` serta palet warna aplikasi.
3. **Uji Interaksi & Diagram Widget Tree:**
   - Tombol jempol (`FloatingActionButton`) menambah nilai `Jumlah Apresiasi`.
   - Tombol Reset (`Icons.refresh`) pada `AppBar` mengembalikan nilai ke `0`.

## Menjalankan Aplikasi
```bash
flutter run -d chrome
```

## Diagram Widget Tree (`HalamanProfil`)

```mermaid
flowchart TD
    A["MaterialApp (ProjectPertamaApp)"] --> B["HalamanProfil (StatefulWidget)"]
    B --> C["Scaffold"]

    C --> D["AppBar"]
    D --> D1["Text ('Profil Mahasiswa')"]
    D --> D2["IconButton (Icons.refresh - Reset)"]

    C --> E["Drawer"]
    E --> E1["ListView"]
    E1 --> E2["DrawerHeader"]
    E2 --> E2a["Column"]
    E2a --> E2b["Icon (Icons.flutter_dash)"]
    E2a --> E2c["SizedBox"]
    E2a --> E2d["Text ('Pemrograman Mobile')"]
    E2a --> E2e["Text ('Project Pertama Flutter')"]
    E1 --> E3["ListTile ('Profil Mahasiswa')"]
    E1 --> E4["ListTile ('Tentang Aplikasi')"]

    C --> F["Center (body)"]
    F --> F1["Padding"]
    F1 --> F2["Card"]
    F2 --> F3["Padding"]
    F3 --> F4["Column"]
    F4 --> G1["CircleAvatar"]
    G1 --> G1a["Icon (Icons.person)"]
    F4 --> G2["SizedBox"]
    F4 --> G3["Text ('Shabira Khairun Nisa')"]
    F4 --> G4["SizedBox"]
    F4 --> G5["Text ('NIM: 241080200147 | Teknik Informatika')"]
    F4 --> G6["SizedBox"]
    F4 --> G7["Container"]
    G7 --> G7a["Text ('Jumlah Apresiasi: _jumlahLike')"]

    C --> H["FloatingActionButton"]
    H --> H1["Icon (Icons.thumb_up)"]
```