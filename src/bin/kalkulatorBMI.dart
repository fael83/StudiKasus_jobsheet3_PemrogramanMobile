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

    // Konversi tinggi ke meter
    double tinggiMeter = tinggi / 100;

    // Hitung BMI
    double bmi = berat / (tinggiMeter * tinggiMeter);

    // Menentukan kategori BMI
    String kategori;

    if (bmi < 18.5) {
      kategori = 'Kurus';
    } else if (bmi < 25) {
      kategori = 'Normal';
    } else if (bmi < 30) {
      kategori = 'Gemuk';
    } else {
      kategori = 'Obesitas';
    }

    // Tampilkan hasil
    print('\n=== Hasil Perhitungan ===');
    print('BMI    : ${bmi.toStringAsFixed(2)}');
    print('Status : $kategori');

    // Simpan ke riwayat
    riwayat.add({
      'berat': berat,
      'tinggi': tinggi,
      'bmi': bmi,
      'kategori': kategori
    });

    // Tanya ulang
    stdout.write('\nHitung lagi? (y/n): ');
    hitungLagi = stdin.readLineSync() ?? 'n';
  }

  // Tampilkan riwayat
  print('\n===== Riwayat Perhitungan =====');

  for (var data in riwayat) {
    print(
        'Berat: ${data['berat']} kg | Tinggi: ${data['tinggi']} cm | BMI: ${data['bmi'].toStringAsFixed(2)} | Status: ${data['kategori']}');
  }
}
