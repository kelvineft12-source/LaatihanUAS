import 'kendaraan_logistik.dart';
import 'pelacak_gps.dart';

class TrukBox extends KendaraanLogistik with PelacakGPS {
  // Meneruskan ID kendaraan ke kelas induk (KendaraanLogistik)
  TrukBox(String id) : super(id);

  @override
  int hitungEstimasiBiaya(int jarakKm) {
    int biayaPerKm = 5000;
    int biayaDasar = 50000;
    int totalBiaya = (jarakKm * biayaPerKm) + biayaDasar;

    print('[$idKendaraan] Estimasi biaya pengiriman ($jarakKm km): Rp $totalBiaya');
    return totalBiaya;
  }
}
