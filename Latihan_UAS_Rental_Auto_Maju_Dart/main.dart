import 'dart:io';
import 'kendaraan.dart';
import 'mobil.dart';
import 'motor.dart';

// 1. Struktur Data, Auto-Increment ID, dan Kas Pendapatan
List<Kendaraan> armada = [];
int nomor = 1;
double totalPendapatan = 0;

void main() {
  // Perulangan menu utama berjalan terus
  while (true) {
    tampilmenu();
    stdout.write('Pilih menu (1/2/3/4): ');
    String pilihan = stdin.readLineSync()!;

    switch (pilihan) {
      case '1':
        tambaharmada();
        break;
      case '2':
        lihatarmada();
        break;
      case '3':
        transaksisewa();
        break;
      case '4':
        hapusarmada();
        break;
      default:
        print('Pilihan tidak valid, silakan pilih 1, 2, 3, atau 4.');
    }
    print(''); // Baris kosong pemisah
  }
}

// Fungsi menampilkan menu utama
void tampilmenu() {
  print('--Rental Auto Maju--');
  print('(1) Tambah Armada');
  print('(2) Lihat Armada & Laporan');
  print('(3) Transaksi Sewa / Pengembalian');
  print('(4) Hapus Armada');
}

// Fungsi Menu 1: Tambah Armada
void tambaharmada() {
  print('\n--- Tambah Armada ---');
  print('(1) Mobil');
  print('(2) Motor');
  stdout.write('Pilih jenis kendaraan (1/2): ');
  String jenis = stdin.readLineSync()!;

  if (jenis == '1' || jenis == '2') {
    // Input umum untuk semua kendaraan
    stdout.write('Masukkan Plat Nomor: ');
    String plat = stdin.readLineSync()!;

    stdout.write('Masukkan Merk Kendaraan: ');
    String merk = stdin.readLineSync()!;

    stdout.write('Masukkan Harga Sewa per Hari: ');
    double hargaSewa = double.parse(stdin.readLineSync()!);

    if (jenis == '1') {
      // === OPSI 1: MOBIL ===
      stdout.write('Masukkan Kapasitas Penumpang (kursi): ');
      int kapasitas = int.parse(stdin.readLineSync()!);

      stdout.write('Aktifkan paket asuransi harian? (ya/tidak): ');
      String pakaiAsuransi = stdin.readLineSync()!.toLowerCase();

      Mobil mobilBaru = Mobil(
        id: nomor,
        plat: plat,
        merk: merk,
        hargaSewa: hargaSewa,
        kapasitas: kapasitas,
      );

      if (pakaiAsuransi == 'ya') {
        mobilBaru.setbiayaasuransi = 50000.0;
      }

      armada.add(mobilBaru);
      nomor++;
      print('Armada berhasil ditambahkan');
    } else if (jenis == '2') {
      // === OPSI 2: MOTOR ===
      print('Pilih Transmisi: 1. Matic / 2. Manual');
      stdout.write('Masukkan pilihan transmisi (1/2): ');
      String pilihTransmisi = stdin.readLineSync()!;

      String transmisi = 'Matic';
      if (pilihTransmisi == '1') {
        transmisi = 'Matic';
      } else if (pilihTransmisi == '2') {
        transmisi = 'Manual';
      } else {
        transmisi = 'Matic';
      }

      Motor motorBaru = Motor(
        id: nomor,
        plat: plat,
        merk: merk,
        hargaSewa: hargaSewa,
        transmisi: transmisi,
      );

      armada.add(motorBaru);
      nomor++;
      print('Armada berhasil ditambahkan');
    }
  } else {
    print('Jenis kendaraan tidak tersedia.');
  }
}

// Fungsi Menu 2: Lihat Armada & Laporan
void lihatarmada() {
  print('\n--- Daftar Armada Rental Auto Maju ---');
  if (armada.isEmpty) {
    print('Data armada masih kosong');
  } else {
    int jumlahTersedia = 0;
    int jumlahDisewa = 0;

    for (int i = 0; i < armada.length; i++) {
      int noUrut = i + 1;
      Kendaraan item = armada[i];

      // Hitung jumlah status tersedia & disewa
      if (item.getstatus == 'Tersedia') {
        jumlahTersedia++;
      } else if (item.getstatus == 'Disewa') {
        jumlahDisewa++;
      }

      // Tampilkan format sesuai jenis kendaraan
      if (item is Mobil) {
        String statusAsuransi = 'Nonaktif';
        if (item.getbiayaasuransi > 0) {
          statusAsuransi = 'Aktif';
        }
        print('$noUrut. id: ${item.getid} | ${item.getmerk} (${item.getplat}) | Rp ${item.getharga}/hari | ${item.getkapasitas} Kursi | Asuransi: $statusAsuransi | Status: ${item.getstatus}');
      } else if (item is Motor) {
        print('$noUrut. id: ${item.getid} | ${item.getmerk} (${item.getplat}) | Rp ${item.getharga}/hari | ${item.gettransmisi} | Status: ${item.getstatus}');
      }
    }

    // Ringkasan Laporan di bawah daftar kendaraan
    print('--------------------------------------');
    print('Ringkasan: $jumlahTersedia Unit Tersedia | $jumlahDisewa Unit Disewa');
    print('Total Pendapatan Kas: Rp $totalPendapatan');
  }
}

// Fungsi Menu 3: Transaksi Sewa / Pengembalian
void transaksisewa() {
  lihatarmada();

  if (armada.isNotEmpty) {
    stdout.write('\nMasukkan ID Kendaraan: ');
    int idCari = int.parse(stdin.readLineSync()!);

    // Cari index kendaraan berdasarkan getid
    int indexDitemukan = -1;
    for (int i = 0; i < armada.length; i++) {
      if (armada[i].getid == idCari) {
        indexDitemukan = i;
        break;
      }
    }

    if (indexDitemukan == -1) {
      print('Kendaraan tidak ditemukan');
    } else {
      Kendaraan item = armada[indexDitemukan];

      if (item.getstatus == 'Tersedia') {
        // === KONDISI A: PROSES PENYEWAAN ===
        stdout.write('Lama sewa (hari): ');
        int hari = int.parse(stdin.readLineSync()!);

        double totalBayar = item.getharga * hari;

        // Tambah biaya asuransi jika Mobil mengaktifkan asuransi
        if (item is Mobil) {
          if (item.getbiayaasuransi > 0) {
            double biayaAsuransi = item.hitungAsuransi(hari);
            totalBayar = totalBayar + biayaAsuransi;
          }
        }

        // Potongan member 10% jika kendaraan adalah Motor
        if (item is Motor) {
          stdout.write('Apakah penyewa memiliki kartu member? (ya/tidak): ');
          String punyaMember = stdin.readLineSync()!.toLowerCase();

          if (punyaMember == 'ya') {
            double diskon = item.hitungPotongan(totalBayar);
            item.setpotongan = diskon;
            totalBayar = totalBayar - diskon;
          }
        }

        item.setstatus = 'Disewa';
        totalPendapatan = totalPendapatan + totalBayar;
        print('Sewa berhasil! Total yang harus dibayar: Rp $totalBayar');
      } else if (item.getstatus == 'Disewa') {
        // === KONDISI B: PROSES PENGEMBALIAN ===
        stdout.write('Kendaraan ${item.getmerk} (${item.getplat}) sedang disewa. Proses pengembalian? (ya/tidak): ');
        String konfirmasi = stdin.readLineSync()!.toLowerCase();

        if (konfirmasi == 'ya') {
          item.setstatus = 'Tersedia';
          if (item is Motor) {
            item.setpotongan = 0.0;
          }
          print('Kendaraan berhasil dikembalikan');
        } else {
          print('Pengembalian dibatalkan');
        }
      }
    }
  }
}

// Fungsi Menu 4: Hapus Armada
void hapusarmada() {
  lihatarmada();

  if (armada.isNotEmpty) {
    stdout.write('\nMasukkan ID Kendaraan yang ingin dihapus: ');
    int idCari = int.parse(stdin.readLineSync()!);

    // Cari index kendaraan berdasarkan getid
    int indexDitemukan = -1;
    for (int i = 0; i < armada.length; i++) {
      if (armada[i].getid == idCari) {
        indexDitemukan = i;
        break;
      }
    }

    if (indexDitemukan == -1) {
      print('Kendaraan tidak ada dalam list');
    } else {
      Kendaraan item = armada[indexDitemukan];

      // Validasi keamanan status: blokir jika masih disewa
      if (item.getstatus == 'Disewa') {
        print('Gagal hapus! Kendaraan sedang dalam masa sewa.');
      } else {
        stdout.write('Apakah Anda yakin hapus ${item.getmerk} (${item.getplat})? (ya/tidak): ');
        String konfirmasi = stdin.readLineSync()!.toLowerCase();

        if (konfirmasi == 'ya') {
          armada.removeAt(indexDitemukan);
          print('Armada berhasil dihapus');
        } else {
          print('Armada tidak jadi dihapus');
        }
      }
    }
  }
}
