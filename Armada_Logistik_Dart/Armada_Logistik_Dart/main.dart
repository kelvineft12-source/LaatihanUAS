import 'truk_box.dart';
import 'truk_pendingin.dart';

void main() {
  // === SKENARIO 1: PENGUJIAN TRUK BOX ===
  print('--- PENGUJIAN TRUK BOX ---');
  TrukBox trukBox = TrukBox('TB-001');
  trukBox.nyalakanMesin();
  trukBox.updateLokasi('Gudang Jakarta');
  trukBox.hitungEstimasiBiaya(50);

  print(''); // Baris kosong sebagai pemisah

  // === SKENARIO 2: PENGUJIAN TRUK PENDINGIN ===
  print('--- PENGUJIAN TRUK PENDINGIN ---');
  TrukPendingin trukPendingin = TrukPendingin('TP-999');
  trukPendingin.nyalakanMesin();
  trukPendingin.aturSuhu(-18);
  trukPendingin.updateLokasi('Pabrik Daging Bandung');
  trukPendingin.hitungEstimasiBiaya(150);
}
