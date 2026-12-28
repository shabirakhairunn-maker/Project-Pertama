class Mahasiswa {
  final String nim;
  final String nama;
  final String prodi;
  String? catatan; // Nullable: boleh bernilai null

  Mahasiswa({
    required this.nim,
    required this.nama,
    required this.prodi,
    this.catatan,
  });

  void tampilkanInfo() {
    print('=== Data Mahasiswa ===');
    print('Nama    : $nama');
    print('NIM     : $nim');
    print('Prodi   : $prodi');
    print('Catatan : ${catatan ?? "Tidak ada catatan"}');
    print('Panjang : ${catatan?.length ?? 0} karakter\n');
  }
}

void main() {
  // Contoh 1: catatan bernilai null
  final mhs1 = Mahasiswa(
    nim: '241080200147',
    nama: 'Shabira Khairun Nisa',
    prodi: 'Teknik Informatika',
  );
  mhs1.tampilkanInfo();

  // Contoh 2: catatan diisi teks
  final mhs2 = Mahasiswa(
    nim: '241080200147',
    nama: 'Shabira Khairun Nisa',
    prodi: 'Teknik Informatika',
    catatan: 'Sedang belajar Flutter & Dart',
  );
  mhs2.tampilkanInfo();
  if (mhs2.catatan != null) {
    print('Catatan (kapital): ${mhs2.catatan!.toUpperCase()}');
  }
}