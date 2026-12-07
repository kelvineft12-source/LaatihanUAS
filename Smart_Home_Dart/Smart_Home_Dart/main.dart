import 'lampu_pintar.dart';
import 'kunci_pintu_pintar.dart';

void main() {
  // === SKENARIO 1: LAMPU PINTAR ===
  print('--- PENGUJIAN LAMPU PINTAR ---');
  LampuPintar lampuTamu = LampuPintar('Lampu Ruang Tamu');
  lampuTamu.sambungWifi('WiFi_Rumah');
  lampuTamu.jalankanFungsiUtama();

  print(''); // Mencetak baris kosong sebagai pemisah

  // === SKENARIO 2: KUNCI PINTU PINTAR ===
  print('--- PENGUJIAN KUNCI PINTU PINTAR ---');
  KunciPintuPintar kunciDepan = KunciPintuPintar('Kunci Pintu Depan', '1234');
  kunciDepan.cekBaterai();
  kunciDepan.jalankanFungsiUtama();

  // Percobaan 1: Memasukkan PIN yang salah
  kunciDepan.bukaPintu('0000');

  // Percobaan 2: Memasukkan PIN yang benar
  kunciDepan.bukaPintu('1234');
}
