import 'dart:io';
import 'kalkulator.dart';

// Fungsi helper untuk ambil input angka dengan validasi
double inputNumber(String label) {
  for (;;) {
    stdout.write("Input angka $label: ");
    final txt = stdin.readLineSync();

    if (txt != null) {
      try {
        return double.parse(txt);
      } catch (_) {
        print("Hanya angka yang diperbolehkan.");
      }
    }
  }
}

void main() {
  final calc = Kalkulator();
  var running = true;

  while (running) {
    // ambil dua angka dari user
    final a = inputNumber("pertama");
    final b = inputNumber("kedua");

    // tampilkan menu
    print("""
---------------------
Pilih Operasi:
[1] + (Tambah)
[2] - (Kurang)
[3] * (Kali)
[4] / (Bagi)
---------------------""");
    stdout.write("Pilihan: ");
    final opsi = stdin.readLineSync();
    double? hasil;

    try {
      if (opsi == "1") {
        hasil = calc.tambah(a, b);
        print(" $a + $b = $hasil");
      } else if (opsi == "2") {
        hasil = calc.kurang(a, b);
        print(" $a - $b = $hasil");
      } else if (opsi == "3") {
        hasil = calc.kali(a, b);
        print(" $a * $b = $hasil");
      } else if (opsi == "4") {
        hasil = calc.bagi(a, b);
        print(" $a / $b = $hasil");
      } else {
        print("Opsi tidak tersedia!");
      }
    } catch (err) {
      print("Terjadi error: $err");
    }

    // lanjut?
    stdout.write("\nHitung lagi? (y/n): ");
    final next = stdin.readLineSync();
    running = (next?.toLowerCase() == "y");
    print("");
  }

  print(" Program selesai. Terima kasih!");
}
