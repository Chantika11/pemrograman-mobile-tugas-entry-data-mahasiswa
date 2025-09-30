import 'dart:io';

void main() {
  List<Map<String, String>> mahasiswa = [];

  print("=== Entri Data Mahasiswa (Minimal 10) ===");

  // Entri data mahasiswa (10 kali)
  for (int i = 0; i < 10; i++) {
    print("\nMahasiswa ke-${i + 1}");

    stdout.write("Masukkan NIM      : ");
    String? nim = stdin.readLineSync();

    stdout.write("Masukkan Nama     : ");
    String? nama = stdin.readLineSync();

    stdout.write("Masukkan Prodi    : ");
    String? prodi = stdin.readLineSync();

    stdout.write("Masukkan Angkatan : ");
    String? angkatan = stdin.readLineSync();

    // Simpan data
    mahasiswa.add({
      "NIM": nim ?? "",
      "Nama": nama ?? "",
      "Prodi": prodi ?? "",
      "Angkatan": angkatan ?? "",
    });
  }

  // Pencarian data mahasiswa
  print("\n=== Pencarian Data Mahasiswa ===");
  stdout.write("Masukkan NIM atau Nama mahasiswa yang ingin dicari: ");
  String? cari = stdin.readLineSync();

  bool ditemukan = false;
  for (var m in mahasiswa) {
    if (m["NIM"] == cari || m["Nama"]!.toLowerCase() == (cari ?? "").toLowerCase()) {
      print("\nData Mahasiswa Ditemukan:");
      print("NIM      : ${m['NIM']}");
      print("Nama     : ${m['Nama']}");
      print("Prodi    : ${m['Prodi']}");
      print("Angkatan : ${m['Angkatan']}");
      ditemukan = true;
      break;
    }
  }

  if (!ditemukan) {
    print("\nData mahasiswa tidak ditemukan.");
  }
}
