abstract class Karakter {
  String _nama = '';
  int _hp = 0;
  int _maxHp = 0;
  int _attack = 0;

  Karakter({required String nama, required int maxHp, required int attack}) {
    _nama = nama;
    _maxHp = maxHp;
    _hp = maxHp;
    _attack = attack;
  }

  // Getter
  String get getnama {
    return _nama;
  }

  int get gethp {
    return _hp;
  }

  int get getmaxhp {
    return _maxHp;
  }

  int get getattack {
    return _attack;
  }

  bool get masihHidup {
    return _hp > 0;
  }

  // Method menerima damage dengan batas minimum 0
  void terimaDamage(int damage) {
    _hp = _hp - damage;
    if (_hp < 0) {
      _hp = 0;
    }
    print('[$_nama] menerima $damage damage! Sisa HP: $_hp/$_maxHp');
  }

  // Method memulihkan HP dengan batas maksimum _maxHp
  void pulihkanHp(int jumlah) {
    _hp = _hp + jumlah;
    if (_hp > _maxHp) {
      _hp = _maxHp;
    }
    print('[$_nama] memulihkan $jumlah HP! HP sekarang: $_hp/$_maxHp');
  }

  // Method abstrak wajib diisi oleh kelas turunan
  void serang(Karakter target);
}
