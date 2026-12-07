abstract class Kendaraan {
  int _id = 0;
  String _plat = '';
  String _merk = '';
  double _hargaSewa = 0;
  String _status = 'Tersedia';

  Kendaraan({
    required int id,
    required String plat,
    required String merk,
    required double hargaSewa,
  }) {
    _id = id;
    _plat = plat;
    _merk = merk;
    _hargaSewa = hargaSewa;
  }

  // Getter
  int get getid {
    return _id;
  }

  String get getplat {
    return _plat;
  }

  String get getmerk {
    return _merk;
  }

  double get getharga {
    return _hargaSewa;
  }

  String get getstatus {
    return _status;
  }

  // Setter
  set setstatus(String statusBaru) {
    _status = statusBaru;
  }

  set setharga(double hargaBaru) {
    _hargaSewa = hargaBaru;
  }
}
