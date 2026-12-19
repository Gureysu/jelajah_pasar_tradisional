class Pasar {
  const Pasar({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.deskripsi,
    required this.sejarah,
    required this.imageUrl,
    required this.galleryUrls,
    required this.wilayah,
    required this.kategori,
    required this.jamOperasional,
    required this.komoditas,
    required this.aktivitas,
    required this.keunikan,
  });

  final String id;
  final String nama;
  final String lokasi;
  final String deskripsi;
  final String sejarah;
  final String imageUrl;
  final List<String> galleryUrls;
  final String wilayah;
  final String kategori;
  final String jamOperasional;
  final List<String> komoditas;
  final String aktivitas;
  final String keunikan;

  List<String> get galeri => galleryUrls;
}
