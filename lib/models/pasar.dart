class Pasar {
  const Pasar({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.deskripsi,
    required this.sejarah,
    required this.imageUrl,
    required this.galleryUrls,
  });

  final String id;
  final String nama;
  final String lokasi;
  final String deskripsi;
  final String sejarah;
  final String imageUrl;
  final List<String> galleryUrls;

  List<String> get galeri => galleryUrls;
}
