class InvalidInputException implements Exception {
  final String message;
  InvalidInputException(this.message);

  @override
  String toString() => 'Error: $message';
}

class Kalkulator {
  double hitungTambah(double a, double b) => a + b;
  double hitungKurang(double a, double b) => a - b;
  double hitungKali(double a, double b) => a * b;

  double hitungBagi(double a, double b) {
    if (b == 0) {
      throw InvalidInputException('Tidak bisa membagi dengan nol');
    }
    return a / b;
  }
}
