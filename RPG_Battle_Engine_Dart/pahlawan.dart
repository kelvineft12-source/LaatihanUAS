import 'karakter.dart';
import 'kemampuan_ultimate.dart';
import 'mixin_pertarungan.dart';

class Ksatria extends Karakter with Pelindung implements KemampuanUltimate {
  Ksatria({required String nama, required int maxHp, required int attack})
      : super(nama: nama, maxHp: maxHp, attack: attack);

  @override
  void serang(Karakter target) {
    print('[$getnama] menebas ${target.getnama} dengan pedang!');
    target.terimaDamage(getattack);
  }

  @override
  void gunakanUltimate(Karakter target) {
    int damageUltimate = getattack * 2;
    print('[$getnama] melancarkan ULTIMATE: TEBASAN NAGA ke ${target.getnama}!');
    target.terimaDamage(damageUltimate);
  }

  @override
  void terimaDamage(int damage) {
    int damageAkhir = hitungDamageSetelahPerisai(damage);
    super.terimaDamage(damageAkhir);
  }
}

class Penyihir extends Karakter with Pemulihan implements KemampuanUltimate {
  int _mana = 100;

  Penyihir({required String nama, required int maxHp, required int attack})
      : super(nama: nama, maxHp: maxHp, attack: attack);

  int get getmana {
    return _mana;
  }

  @override
  void serang(Karakter target) {
    if (_mana >= 15) {
      _mana = _mana - 15;
      int damageSihir = getattack + 15;
      print('[$getnama] menembakkan Bola Api! (Sisa Mana: $_mana)');
      target.terimaDamage(damageSihir);
    } else {
      print('[$getnama] kehabisan Mana! Memukul dengan tongkat biasa.');
      target.terimaDamage(10);
    }
  }

  @override
  void gunakanUltimate(Karakter target) {
    if (_mana >= 50) {
      _mana = _mana - 50;
      int damageMeteor = getattack * 3;
      print('[$getnama] memanggil ULTIMATE: BADAI METEOR! (Sisa Mana: $_mana)');
      target.terimaDamage(damageMeteor);
    } else {
      print('[$getnama] Mana tidak cukup untuk Ultimate! (Butuh 50 Mana, tersedia $_mana)');
    }
  }
}

class BosDungeon extends Karakter {
  BosDungeon({required String nama, required int maxHp, required int attack})
      : super(nama: nama, maxHp: maxHp, attack: attack);

  @override
  void serang(Karakter target) {
    int batasRage = getmaxhp ~/ 2;
    if (gethp < batasRage) {
      int damageRage = getattack + 15;
      print('[$getnama] MODE RAGE AKTIF! Mengamuk menyerang ${target.getnama}!');
      target.terimaDamage(damageRage);
    } else {
      print('[$getnama] mencakar ${target.getnama}!');
      target.terimaDamage(getattack);
    }
  }
}
