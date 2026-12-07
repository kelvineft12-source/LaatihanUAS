import 'dart:io';
import 'karakter.dart';
import 'kemampuan_ultimate.dart';
import 'mixin_pertarungan.dart';
import 'pahlawan.dart';

void main() {
  // 1. Inisialisasi Objek & Log Pertarungan
  List<Karakter> timPahlawan = [
    Ksatria(nama: 'Arthur', maxHp: 150, attack: 25),
    Penyihir(nama: 'Merlin', maxHp: 100, attack: 30),
  ];

  BosDungeon boss = BosDungeon(nama: 'Naga Kegelapan', maxHp: 250, attack: 30);

  int ronde = 1;
  List<String> logPertarungan = [];

  print('=== SIMULASI PERTARUNGAN ARENA DIMULAI ===');

  // 2. Perulangan Ronde
  while (boss.masihHidup == true && cekAdaPahlawanHidup(timPahlawan) == true) {
    print('\n========================================');
    print('RONDE $ronde');
    print('========================================');

    // Tampilkan status Bos
    print('MUSUH : ${boss.getnama} | HP: ${boss.gethp}/${boss.getmaxhp}');
    print('----------------------------------------');

    // Tampilkan status setiap pahlawan dengan pengecekan tipe (is)
    for (int i = 0; i < timPahlawan.length; i++) {
      Karakter p = timPahlawan[i];
      String infoTambahan = '';

      if (p is Penyihir) {
        infoTambahan = infoTambahan + ' | Mana: ${p.getmana}';
      }
      if (p is Pemulihan) {
        Pemulihan pemulih = p as Pemulihan;
        infoTambahan = infoTambahan + ' | Ramuan: ${pemulih.getramuan}';
      }
      if (p is Pelindung) {
        Pelindung pelindung = p as Pelindung;
        String statusPerisai = pelindung.isPerisaiAktif ? 'AKTIF' : 'Nonaktif';
        infoTambahan = infoTambahan + ' | Perisai: $statusPerisai';
      }

      String statusHidup = p.masihHidup ? 'HP: ${p.gethp}/${p.getmaxhp}' : 'GUGUR';
      print('PAHLAWAN : ${p.getnama} | $statusHidup$infoTambahan');
    }

    // Giliran Tim Pahlawan
    for (int i = 0; i < timPahlawan.length; i++) {
      Karakter hero = timPahlawan[i];

      // Lewati pahlawan yang sudah gugur
      if (hero.masihHidup == false) {
        continue;
      }

      print('\n--- Giliran ${hero.getnama} ---');
      print('(1) Serang Biasa');
      print('(2) Gunakan Ultimate');
      print('(3) Skill Mixin (Perisai / Ramuan)');
      stdout.write('Pilih aksi (1/2/3): ');
      String aksi = stdin.readLineSync()!;

      if (aksi == '1') {
        hero.serang(boss);
        logPertarungan.add('Ronde $ronde: ${hero.getnama} menyerang ${boss.getnama}.');
      } else if (aksi == '2') {
        if (hero is KemampuanUltimate) {
          KemampuanUltimate userUlti = hero as KemampuanUltimate;
          userUlti.gunakanUltimate(boss);
          logPertarungan.add('Ronde $ronde: ${hero.getnama} menggunakan Ultimate ke ${boss.getnama}.');
        }
      } else if (aksi == '3') {
        if (hero is Pelindung) {
          Pelindung userPerisai = hero as Pelindung;
          userPerisai.aktifkanPerisai();
          logPertarungan.add('Ronde $ronde: ${hero.getnama} mengaktifkan Perisai.');
        } else if (hero is Pemulihan) {
          Pemulihan userRamuan = hero as Pemulihan;
          userRamuan.gunakanRamuan(hero);
          logPertarungan.add('Ronde $ronde: ${hero.getnama} menggunakan Ramuan Pemulih.');
        }
      } else {
        print('Pilihan tidak valid, giliran ${hero.getnama} terlewati!');
        logPertarungan.add('Ronde $ronde: ${hero.getnama} salah memilih aksi.');
      }

      // Hentikan giliran jika Bos sudah kalah di tengah ronde
      if (boss.masihHidup == false) {
        break;
      }
    }

    // Giliran Bos (Otomatis menyerang pahlawan pertama yang masih hidup)
    if (boss.masihHidup == true && cekAdaPahlawanHidup(timPahlawan) == true) {
      print('\n--- Giliran Musuh: ${boss.getnama} ---');
      for (int i = 0; i < timPahlawan.length; i++) {
        if (timPahlawan[i].masihHidup == true) {
          Karakter targetPahlawan = timPahlawan[i];
          boss.serang(targetPahlawan);
          logPertarungan.add('Ronde $ronde: ${boss.getnama} menyerang ${targetPahlawan.getnama}.');
          break;
        }
      }
    }

    ronde++;
  }

  // 3. Laporan Akhir Pertarungan
  print('\n========================================');
  if (boss.masihHidup == false) {
    print('KEMENANGAN! Bos berhasil dikalahkan.');
  } else {
    print('KEKALAHAN! Seluruh pahlawan telah gugur.');
  }
  print('========================================');

  print('\n--- RIWAYAT LOG PERTARUNGAN ---');
  for (int i = 0; i < logPertarungan.length; i++) {
    print('${i + 1}. ${logPertarungan[i]}');
  }
}

// Fungsi pembantu untuk mengecek apakah masih ada minimal 1 pahlawan yang hidup
bool cekAdaPahlawanHidup(List<Karakter> tim) {
  for (int i = 0; i < tim.length; i++) {
    if (tim[i].masihHidup == true) {
      return true;
    }
  }
  return false;
}
