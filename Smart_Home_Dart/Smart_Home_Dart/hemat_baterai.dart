mixin HematBaterai {
  int _kapasitasBaterai = 100; // Private, nilai awal 100

  void cekBaterai() {
    print('Sisa baterai saat ini: $_kapasitasBaterai%');
  }
}
