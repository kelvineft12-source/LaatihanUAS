mixin PelacakGPS {
  String _koordinatSaatIni = 'Belum ada lokasi'; // Private (_), menyimpan lokasi terkini

  // Metode untuk memperbarui lokasi kendaraan
  void updateLokasi(String lokasiBaru) {
    _koordinatSaatIni = lokasiBaru;
    print('Lokasi GPS diperbarui ke: $_koordinatSaatIni');
  }
}
