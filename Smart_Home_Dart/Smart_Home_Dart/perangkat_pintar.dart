abstract class PerangkatPintar {
  String nama = '';
  bool _isNyala = false; // Garis bawah (_) artinya private, status awal mati (false)

  // Constructor: dijalankan pertama kali saat objek perangkat dibuat
  PerangkatPintar(String namaPerangkat) {
    nama = namaPerangkat;
  }

  // Fungsi pembantu agar file lain bisa mengecek apakah perangkat sedang menyala
  bool cekStatusNyala() {
    return _isNyala;
  }

  // Mengubah status mati menjadi menyala (atau sebaliknya) dan menampilkannya
  void ubahDaya() {
    if (_isNyala == false) {
      _isNyala = true;
      print('$nama sekarang MENYALA');
    } else {
      _isNyala = false;
      print('$nama sekarang MATI');
    }
  }

  // Metode abstrak (sengaja dikosongkan, wajib diisi oleh kelas anak)
  void jalankanFungsiUtama();
}
