mixin Asuransi {
  double _biayaAsuransi = 0;

  // Method menghitung biaya asuransi harian (50.000 per hari)
  double hitungAsuransi(int hari) {
    double totalAsuransi = 50000.0 * hari;
    return totalAsuransi;
  }

  // Getter
  double get getbiayaasuransi {
    return _biayaAsuransi;
  }

  // Setter
  set setbiayaasuransi(double nilaiBaru) {
    _biayaAsuransi = nilaiBaru;
  }
}
