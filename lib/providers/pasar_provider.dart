import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  List<CatatanKunjungan> _catatanList = [];
  String _loadedScope = 'guest';
  int _loadVersion = 0;

  List<CatatanKunjungan> get catatanList => List.unmodifiable(_catatanList);

  Future<void> loadData([String scope = 'guest']) async {
    final version = ++_loadVersion;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_catatanStorageKey(scope));
    final notes = raw == null
        ? <CatatanKunjungan>[]
        : (jsonDecode(raw) as List<dynamic>)
            .map(
              (value) => CatatanKunjungan.fromJson(
                Map<String, dynamic>.from(value as Map),
              ),
            )
            .toList();
    if (version != _loadVersion) return;
    _catatanList = notes;
    _loadedScope = scope;
    notifyListeners();
  }

  List<CatatanKunjungan> getCatatanByPasar(String pasarId) => List.unmodifiable(
        _catatanList.where((catatan) => catatan.pasarId == pasarId),
      );

  Future<void> tambahCatatan(CatatanKunjungan catatan) async {
    _catatanList = [..._catatanList, catatan];
    await _saveCatatan();
  }

  Future<void> ubahCatatan(CatatanKunjungan catatan) async {
    final index = _catatanList.indexWhere((item) => item.id == catatan.id);
    if (index < 0) return;
    final updated = List<CatatanKunjungan>.of(_catatanList);
    updated[index] = catatan;
    _catatanList = updated;
    await _saveCatatan();
  }

  Future<void> hapusCatatan(String catatanId) async {
    final updated =
        _catatanList.where((catatan) => catatan.id != catatanId).toList();
    if (updated.length == _catatanList.length) return;
    _catatanList = updated;
    await _saveCatatan();
  }

  Future<void> _saveCatatan() async {
    final scope = _loadedScope;
    final notes = List<CatatanKunjungan>.of(_catatanList);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _catatanStorageKey(scope),
      jsonEncode(notes.map((catatan) => catatan.toJson()).toList()),
    );
    if (_loadedScope == scope) notifyListeners();
  }

  String _catatanStorageKey(String scope) => 'catatan_kunjungan_$scope';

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

class CatatanKunjungan {
  const CatatanKunjungan({
    required this.id,
    required this.pasarId,
    required this.judul,
    required this.isi,
    required this.tanggal,
    required this.rating,
    required this.penulis,
  });

  final String id;
  final String pasarId;
  final String judul;
  final String isi;
  final DateTime tanggal;
  final int rating;
  final String penulis;

  Map<String, dynamic> toJson() => {
        'id': id,
        'pasarId': pasarId,
        'judul': judul,
        'isi': isi,
        'tanggal': tanggal.toIso8601String(),
        'rating': rating,
        'penulis': penulis,
      };

  factory CatatanKunjungan.fromJson(Map<String, dynamic> json) =>
      CatatanKunjungan(
        id: json['id'] as String,
        pasarId: json['pasarId'] as String,
        judul: json['judul'] as String,
        isi: json['isi'] as String,
        tanggal: DateTime.parse(json['tanggal'] as String),
        rating: json['rating'] as int,
        penulis: json['penulis'] as String,
      );
}
