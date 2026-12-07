import 'kendaraan_logistik.dart';
import 'pelacak_gps.dart';
import 'pendingin_kargo.dart';

class TrukPendingin extends KendaraanLogistik with PelacakGPS, PendinginKargo {
  // Meneruskan ID kendaraan ke kelas induk (KendaraanLogistik)
  TrukPendingin(String id) : super(id);

  @override
  int hitungEstimasiBiaya(int jarakKm) {
    int biayaPerKm = 8000;
    int biayaDasar = 100000;
    int totalBiaya = (jarakKm * biayaPerKm) + biayaDasar;

    print('[$idKendaraan] Estimasi biaya pengiriman ($jarakKm km): Rp $totalBiaya');
    return totalBiaya;
  }
}
