import 'perangkat_pintar.dart';
import 'koneksi_wifi.dart';

class LampuPintar extends PerangkatPintar with KoneksiWifi {
  int kecerahan = 80; // Nilai awal kecerahan diatur 80 sesuai soal

  // Meneruskan nama lampu ke kelas induk (PerangkatPintar)
  LampuPintar(String namaLampu) : super(namaLampu);

  @override
  void jalankanFungsiUtama() {
    // Jika lampu masih mati (false), nyalakan otomatis
    if (cekStatusNyala() == false) {
      ubahDaya();
    }
    print('$nama menerangi ruangan dengan kecerahan $kecerahan%');
  }
}
