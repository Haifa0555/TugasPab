import 'package:latihanp4/latihanp4.dart' as latihanp4;

void main(List<String> arguments) {
  print('Hello world: ${latihanp4.calculate()}!');
}
import 'dart:async';

Future<String> fetchDataFromInternet(String param) async {
  String hasil;

  if (param == 'berhasil') {
    await Future.delayed(Duration(seconds: 2));
    hasil = 'Data berhasil diambil dari internet';
  } else if (param == 'tidak berhasil') {
    await Future.delayed(Duration(seconds: 2));
    throw Exception('Gagal mengambil data dari internet');
  } else {
    throw ArgumentError('Parameter tidak valid');
  }

  return hasil;
}
void main() async {
  try {
    print('Mengambil data dari internet...');
    final data1 = await fetchDataFromInternet('berhasil');
    print('Data 1: $data1');

    final data2 = await fetchDataFromInternet('tidak berhasil');
    print('Data 2: $data2');
  } catch (e) {
    print('Terjadi kesalahan: $e');
  }
}