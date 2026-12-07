import 'perangkat_pintar.dart';
import 'koneksi_wifi.dart';
import 'hemat_baterai.dart';

class KunciPintuPintar extends PerangkatPintar with KoneksiWifi, HematBaterai {
  String _pinRahasia = ''; // Private, hanya diisi saat pembuatan objek

  // Meneruskan nama kunci ke induk, dan menyimpan PIN rahasia awal
  KunciPintuPintar(String namaKunci, String pinBaru) : super(namaKunci) {
    _pinRahasia = pinBaru;
  }

  // Mengecek apakah PIN yang dimasukkan sesuai dengan _pinRahasia
  void bukaPintu(String inputPin) {
    if (inputPin == _pinRahasia) {
      // Jika PIN benar dan perangkat masih mati, nyalakan dulu
      if (cekStatusNyala() == false) {
        ubahDaya();
      }
      print('$nama: PIN valid! Pintu berhasil dibuka.');
    } else {
      print('$nama: PIN tidak valid! Akses ditolak.');
    }
  }

  @override
  void jalankanFungsiUtama() {
    print('$nama sedang aktif menjaga pintu.');
  }
}
