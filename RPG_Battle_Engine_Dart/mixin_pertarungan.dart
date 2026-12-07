import 'karakter.dart';

mixin Pemulihan {
  int _jumlahRamuan = 2;

  int get getramuan {
    return _jumlahRamuan;
  }

  void gunakanRamuan(Karakter diriSendiri) {
    if (_jumlahRamuan > 0) {
      _jumlahRamuan = _jumlahRamuan - 1;
      print('[${diriSendiri.getnama}] meminum Ramuan Pemulih! (Sisa ramuan: $_jumlahRamuan)');
      diriSendiri.pulihkanHp(40);
    } else {
      print('[${diriSendiri.getnama}] Ramuan sudah habis!');
    }
  }
}

mixin Pelindung {
  bool _perisaiAktif = false;

  bool get isPerisaiAktif {
    return _perisaiAktif;
  }

  void aktifkanPerisai() {
    _perisaiAktif = true;
    print('Perisai pelindung diaktifkan! Serangan berikutnya akan dikurangi 50%.');
  }

  int hitungDamageSetelahPerisai(int damageMasuk) {
    if (_perisaiAktif == true) {
      _perisaiAktif = false;
      int damageDitahan = damageMasuk ~/ 2;
      print('Perisai menahan serangan! Damage berkurang dari $damageMasuk menjadi $damageDitahan.');
      return damageDitahan;
    } else {
      return damageMasuk;
    }
  }
}
