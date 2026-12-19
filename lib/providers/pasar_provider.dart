import 'package:flutter/foundation.dart';

import '../data/pasar_data.dart';
import '../models/pasar.dart';

const String semuaWilayah = 'Semua Pulau';
const List<String> daftarPulau = [
  semuaWilayah,
  'Sumatra',
  'Jawa',
  'Kalimantan',
  'Sulawesi',
  'Bali & Nusa Tenggara',
  'Maluku',
  'Papua',
];

const List<String> daftarKategori = [
  'Batik & Kerajinan',
  'Hasil Bumi',
  'Pangan & Jajanan',
  'Bumbu & Hasil Bumi',
  'Hasil Laut',
];

class PasarProvider extends ChangeNotifier {
  String wilayahTerpilih = semuaWilayah;
  final Set<String> kategoriTerpilih = {};

  List<Pasar> filterPasar({
    String? wilayah,
    Set<String>? kategori,
    String? query,
  }) {
    if (wilayah != null) wilayahTerpilih = wilayah;
    if (kategori != null) {
      kategoriTerpilih
        ..clear()
        ..addAll(kategori);
    }

    final normalizedQuery = (query ?? '').trim().toLowerCase();
    return daftarPasar.where((pasar) {
      final matchesWilayah =
          wilayahTerpilih == semuaWilayah || pasar.wilayah == wilayahTerpilih;
      final matchesKategori =
          kategoriTerpilih.isEmpty || kategoriTerpilih.contains(pasar.kategori);
      final matchesQuery = normalizedQuery.isEmpty ||
          pasar.nama.toLowerCase().contains(normalizedQuery) ||
          pasar.lokasi.toLowerCase().contains(normalizedQuery);
      return matchesWilayah && matchesKategori && matchesQuery;
    }).toList();
  }

  void resetFilter() {
    wilayahTerpilih = semuaWilayah;
    kategoriTerpilih.clear();
    notifyListeners();
  }

  void selectWilayah(String wilayah) {
    if (!daftarPulau.contains(wilayah)) return;
    wilayahTerpilih = wilayah;
    notifyListeners();
  }

  void toggleKategori(String kategori, bool selected) {
    if (!daftarKategori.contains(kategori)) return;
    if (selected) {
      kategoriTerpilih.add(kategori);
    } else {
      kategoriTerpilih.remove(kategori);
    }
    notifyListeners();
  }
}
