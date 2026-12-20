import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_pasar_tradisional/data/pasar_data.dart';
import 'package:jelajah_pasar_tradisional/providers/auth_provider.dart';
import 'package:jelajah_pasar_tradisional/providers/favorite_provider.dart';
import 'package:jelajah_pasar_tradisional/providers/kunjungan_provider.dart';
import 'package:jelajah_pasar_tradisional/providers/pasar_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('akun demo dapat masuk dan sesi dipulihkan', () async {
    final auth = AuthProvider();
    await auth.loadSession();

    expect(
      await auth.signIn(username: 'pengunjung', password: 'Pass123!'),
      isTrue,
    );
    expect(auth.fullName, 'Pengunjung Pasar');
    expect(auth.email, 'pengunjung@pasar.id');

    final restoredAuth = AuthProvider();
    await restoredAuth.loadSession();
    expect(restoredAuth.isSignedIn, isTrue);
    expect(restoredAuth.username, 'pengunjung');
  });

  test('akun baru disimpan dan dapat masuk kembali', () async {
    final auth = AuthProvider();
    await auth.loadSession();

    expect(
      await auth.signUp(
        fullName: 'Pengguna Baru',
        username: 'pengguna',
        email: 'pengguna@pasar.id',
        password: 'Sandi123',
      ),
      isTrue,
    );
    expect(
      await auth.signIn(username: 'pengguna', password: 'Sandi123'),
      isTrue,
    );
    expect(auth.fullName, 'Pengguna Baru');
  });

  test('tersedia minimal 15 pasar nyata dengan data galeri lengkap', () {
    expect(daftarPasar.length, greaterThanOrEqualTo(15));
    expect(
      daftarPasar.map((pasar) => pasar.id).toSet(),
      hasLength(daftarPasar.length),
    );
    expect(
      daftarPasar.map((pasar) => pasar.nama),
      containsAll([
        'Pasar Beringharjo',
        'Pasar Tanah Abang',
        'Pasar Klewer',
        'Pasar Bawah',
        'Pasar Beriman Tomohon',
      ]),
    );

    for (final pasar in daftarPasar) {
      expect(pasar.nama, isNotEmpty);
      expect(pasar.lokasi, isNotEmpty);
      expect(pasar.galleryUrls, hasLength(4), reason: pasar.nama);
    }
  });

  test('filter pasar membatasi hasil berdasarkan wilayah', () {
    final provider = PasarProvider();

    final results = provider.filterPasar(wilayah: 'Jawa');
    expect(results, isNotEmpty);
    expect(results.every((pasar) => pasar.wilayah == 'Jawa'), isTrue);
    expect(results.map((pasar) => pasar.nama), contains('Pasar Tanah Abang'));

    final maluku = provider.filterPasar(wilayah: 'Maluku');
    expect(maluku, isNotEmpty);
    expect(maluku.every((pasar) => pasar.wilayah == 'Maluku'), isTrue);
    expect(maluku.map((pasar) => pasar.nama), contains('Pasar Mardika'));

    final papua = provider.filterPasar(wilayah: 'Papua');
    expect(papua, isNotEmpty);
    expect(papua.every((pasar) => pasar.wilayah == 'Papua'), isTrue);
    expect(papua.map((pasar) => pasar.nama), contains('Pasar Pharaa Sentani'));
  });

  test('filter pasar membatasi hasil berdasarkan kategori', () {
    final provider = PasarProvider();

    final results = provider.filterPasar(kategori: {'Hasil Laut'});
    expect(results, isNotEmpty);
    expect(results.every((pasar) => pasar.kategori == 'Hasil Laut'), isTrue);
    expect(results.map((pasar) => pasar.nama), contains('Pasar Bersehati'));
  });

  test('pencarian pasar cocok dengan nama atau lokasi tanpa peka kapital', () {
    final provider = PasarProvider();

    expect(
      provider.filterPasar(query: '  TANAH ABANG  ').single.nama,
      'Pasar Tanah Abang',
    );
    provider.resetFilter();
    expect(provider.filterPasar(query: 'pekanbaru').single.nama, 'Pasar Bawah');
  });

  test('filter wilayah, kategori, dan kata kunci dapat digabung', () {
    final provider = PasarProvider();

    final results = provider.filterPasar(
      wilayah: 'Jawa',
      kategori: {'Batik & Kerajinan'},
      query: 'klewer',
    );

    expect(results.map((pasar) => pasar.nama), ['Pasar Klewer']);
  });

  test('favorit dan catatan tersimpan terpisah untuk setiap akun', () async {
    final favorites = FavoriteProvider();
    await favorites.loadFavorites('akun-satu');
    await favorites.toggleFavorite('akun-satu', 'pasar-beringharjo');
    await favorites.loadFavorites('akun-dua');
    expect(favorites.favoriteIds, isEmpty);
    await favorites.loadFavorites('akun-satu');
    expect(favorites.favoriteIds, contains('pasar-beringharjo'));

    final visits = KunjunganProvider();
    await visits.addNote(
      'akun-satu',
      'pasar-beringharjo',
      'Catatan akun satu',
    );
    await visits.loadNotes('akun-dua', 'pasar-beringharjo');
    expect(visits.notesFor('pasar-beringharjo'), isEmpty);
    await visits.loadNotes('akun-satu', 'pasar-beringharjo');
    expect(visits.notesFor('pasar-beringharjo'), ['Catatan akun satu']);
  });
}
