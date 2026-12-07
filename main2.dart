

import 'dart:io';

import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main() {
  // List<Produk> katalog = [];

  // var produkbaru = Produksususteril(id: 1, harga: 5000.0, kemasan: "kaca", nama: "Susu Beruang");
  // katalog.add(produkbaru);

  // for (var element in katalog) {
  //   if (element is Produksususteril) {
  //     print(element.getnama);
  //   }
  // }

  var jalan = true;
  List<Produk> Katalog = [];
  var id = 1;

  while (jalan) {
    print("========================");
    print("==Supermaket==");
    print("========================");
    print("1. Tambah Produk");
    print("2. Lihat Produk");
    print("3. Hapus Produk");
    print("========================");

    stdout.write("Pilih Menu (1/2/3) : ");
    var menu = stdin.readLineSync();

    if (menu == '1') {
    print("========================");
    print("==Tambah Produk==");
    print("========================");
    print("1. Produk Susu Steril");
    print("2. Produk Susu UHT");
    print("========================");
      
    stdout.write("Pilih Produk (1/2) : ");
    var pilSusu = stdin.readLineSync();

    stdout.write("Nama Produk Susu Steril : ");
    var nama = stdin.readLineSync();

    stdout.write("Harga Produk Susu Steril : ");
    var hargaSusu = stdin.readLineSync()!;

    if (pilSusu == "1") {
        var kemasan;
        var perDiskon;

        stdout.write("Kemasan Produk Susu Steril (1. Kaca / 2. kaleng): ");
        var pilKemasan = stdin.readLineSync();

        if (pilKemasan == '1') {
          kemasan = "Kaca";
        }

        if (pilKemasan == '2') {
          kemasan = "kaleng";
        }

        stdout.write("Apakah Ada Diskon (ya/tidak): ");
        var pilDiskon = stdin.readLineSync();

        if (pilDiskon == "ya") {
        stdout.write("Berapa Persen Diskon (Tanpa %) : ");
        perDiskon = stdin.readLineSync();
        } else {
          perDiskon = "0";
        }

        var produk = Produksususteril(id: id, nama: nama, harga: double.parse(hargaSusu), kemasan: kemasan);

        if (int.parse(perDiskon) > 0) {
          var totalDiskon = produk.hargaDiskon(int.parse(perDiskon), produk.getharga);
          produk.sethargadiskon = totalDiskon;
        }

        Katalog.add(produk);
        id++;
        print("Produk Ditambahkan");
        
    } else if (pilSusu == "2") {

      stdout.write("Rasa Produk Susu UHt : ");
      var rasa = stdin.readLineSync();

      var produk = Produksusuuht(id: id, nama: nama, harga: double.parse(hargaSusu), rasa: rasa);
      Katalog.add(produk);
      id++;
      print("Produk Ditambahkan");
    }

    } else if (menu == "2") {

        for (var e in Katalog) {

        if (e is Produksususteril) {
        print(e.getid);
        print(e.getnama);
        print(e.getharga);
        print(e.getkemasan);
        print(e.gethargadiskon > 0 ? e.gethargadiskon : "Tidak Ada Diskon");
        } else if (e is Produksusuuht) {
        print(e.getid);
        print(e.getnama);
        print(e.getharga);
        print(e.getrasa);
        } 
      } 
    } else if (menu == "3") {
      if (Katalog.length > 0) {
        var posisi;
        
      }
    }

  

  }
}

