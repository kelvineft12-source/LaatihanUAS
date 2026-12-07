import 'kendaraan.dart';
import 'diskon_member.dart';

class Motor extends Kendaraan with DiskonMember {
  String _transmisi = '';

  Motor({
    required int id,
    required String plat,
    required String merk,
    required double hargaSewa,
    required String transmisi,
  }) : super(id: id, plat: plat, merk: merk, hargaSewa: hargaSewa) {
    _transmisi = transmisi;
  }

  // Getter
  String get gettransmisi {
    return _transmisi;
  }

  // Setter
  set settransmisi(String transmisiBaru) {
    _transmisi = transmisiBaru;
  }
}
