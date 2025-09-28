// class kalkulator.dart
class Kalkulator {
  // method untuk operasi penambahan
  double tambah(double a, double b) {
    return a + b;
  }

  // method untuk operasi pengurangan
  double kurang(double a, double b) {
    return a - b;
  }

  // method untuk operasi perkalian
  double kali(double a, double b) {
    return a * b;
  }

  // method untuk operasi pembagian
  // melemparkan error jika terjadi pembagian dengan nol
  double bagi(double a, double b) {
    if (b == 0) {
      throw ArgumentError('Error: Tidak bisa membagi dengan angka nol.');
    }
    return a / b;
  }
}