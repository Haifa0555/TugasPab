import 'dart:io';
import 'kalkulator.dart';

void main() {
  Kalkulator kalkulator = Kalkulator();

  bool ulang = true;

  while (ulang) {
    try {
      double bil1 = mintaBilangan('Masukkan bilangan pertama: ');
      double bil2 = mintaBilangan('Masukkan bilangan kedua: ');

      int pilihan = mintaPilihanOperasi();

      double hasil;

      switch (pilihan) {
        case 1:
          hasil = kalkulator.hitungTambah(bil1, bil2);
          print('Hasil: $bil1 + $bil2 = $hasil');
          break;
        case 2:
          hasil = kalkulator.hitungKurang(bil1, bil2);
          print('Hasil: $bil1 - $bil2 = $hasil');
          break;
        case 3:
          hasil = kalkulator.hitungKali(bil1, bil2);
          print('Hasil: $bil1 * $bil2 = $hasil');
          break;
        case 4:
          hasil = kalkulator.hitungBagi(bil1, bil2);
          print('Hasil: $bil1 / $bil2 = $hasil');
          break;
        default:
          throw InvalidInputException('Pilihan operasi tidak valid');
      }
    } on InvalidInputException catch (e) {
      print(e);
      continue; // ulang dari awal
    } catch (e) {
      print('Terjadi kesalahan: $e');
      continue;
    }

    stdout.write('Apakah ingin menghitung lagi? (Y/T): ');
    String? jawaban = stdin.readLineSync();
    if (jawaban == null || jawaban.toUpperCase() != 'Y') {
      ulang = false;
      print('Terima kasih telah menggunakan kalkulator.');
    }
  }
}

double mintaBilangan(String pesan) {
  while (true) {
    stdout.write(pesan);
    String? input = stdin.readLineSync();

    if (input == null || input.trim().isEmpty) {
      print('Input tidak boleh kosong, coba lagi.');
      continue;
    }

    double? nilai = double.tryParse(input);
    if (nilai == null) {
      print('Input harus berupa angka, coba lagi.');
      continue;
    }

    return nilai;
  }
}

int mintaPilihanOperasi() {
  print('Pilih operasi:');
  print('1. Tambah');
  print('2. Kurang');
  print('3. Kali');
  print('4. Bagi');

  while (true) {
    stdout.write('Masukkan pilihan (1-4): ');
    String? input = stdin.readLineSync();

    if (input == null || input.trim().isEmpty) {
      print('Input tidak boleh kosong, coba lagi.');
      continue;
    }

    int? pilihan = int.tryParse(input);
    if (pilihan == null || pilihan < 1 || pilihan > 4) {
      print('Pilihan harus antara 1 hingga 4, coba lagi.');
      continue;
    }

    return pilihan;
  }
}
