abstract class KendaraanLogistik {
  String idKendaraan = '';
  bool _mesinMenyala = false; // Private (_), status awal mesin mati (false)

  // Constructor: dijalankan saat objek kendaraan pertama kali dibuat
  KendaraanLogistik(String id) {
    idKendaraan = id;
  }

  // Metode untuk menyalakan mesin
  void nyalakanMesin() {
    if (_mesinMenyala == false) {
      _mesinMenyala = true;
      print('[$idKendaraan] Mesin sekarang MENYALA.');
    } else {
      print('[$idKendaraan] Mesin sudah dalam keadaan menyala.');
    }
  }

  // Metode untuk mematikan mesin
  void matikanMesin() {
    if (_mesinMenyala == true) {
      _mesinMenyala = false;
      print('[$idKendaraan] Mesin sekarang MATI.');
    } else {
      print('[$idKendaraan] Mesin sudah dalam keadaan mati.');
    }
  }

  // Metode abstrak: wajib diisi rumusnya oleh masing-masing kelas turunan
  int hitungEstimasiBiaya(int jarakKm);
}
