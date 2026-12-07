mixin DiskonMember {
  double _potongan = 0;

  // Method menghitung diskon member sebesar 10% dari total awal
  double hitungPotongan(double totalAwal) {
    double nilaiPotongan = totalAwal * 0.10;
    return nilaiPotongan;
  }

  // Getter
  double get getpotongan {
    return _potongan;
  }

  // Setter
  set setpotongan(double nilaiBaru) {
    _potongan = nilaiBaru;
  }
}
