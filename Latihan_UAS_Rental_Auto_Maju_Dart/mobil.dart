import 'kendaraan.dart';
import 'asuransi.dart';

class Mobil extends Kendaraan with Asuransi {
  int _kapasitas = 0;

  Mobil({
    required int id,
    required String plat,
    required String merk,
    required double hargaSewa,
    required int kapasitas,
  }) : super(id: id, plat: plat, merk: merk, hargaSewa: hargaSewa) {
    _kapasitas = kapasitas;
  }

  // Getter
  int get getkapasitas {
    return _kapasitas;
  }

  // Setter
  set setkapasitas(int kapasitasBaru) {
    _kapasitas = kapasitasBaru;
  }
}
