import 'dart:io';

void main() {
  print('===== Aplikasi Kalkulator BMI =====');

  List<Map<String, dynamic>> riwayat = [];
  String hitungLagi = 'y';

  while (hitungLagi.toLowerCase() == 'y') {
    // Input berat badan
    stdout.write('Masukkan berat badan (kg): ');
    double berat = double.parse(stdin.readLineSync()!);

    // Input tinggi badan
    stdout.write('Masukkan tinggi badan (cm): ');
    double tinggi = double.parse(stdin.readLineSync()!);

    // Validasi tinggi
    if (berat <= 0 || tinggi <= 0) {
      print('Input tidak boleh kurang dari 1!');
      continue;
    }
  }
}
