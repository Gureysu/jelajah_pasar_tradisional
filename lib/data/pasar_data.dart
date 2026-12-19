import '../models/pasar.dart';

const List<Pasar> daftarPasar = [
  Pasar(
    id: 'pasar-beringharjo',
    nama: 'Pasar Beringharjo',
    lokasi: 'Yogyakarta',
    deskripsi:
        'Pasar tradisional di pusat Yogyakarta yang terkenal dengan batik, '
        'rempah, jajanan, dan suasana khas kota.',
    sejarah: 'Beringharjo telah menjadi bagian penting dari kawasan Malioboro '
        'sejak masa awal berdirinya Yogyakarta dan terus berkembang sebagai '
        'ruang perdagangan serta budaya.',
    imageUrl:
        'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=900',
      'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=900',
      'https://images.unsplash.com/photo-1531058020387-3be344556be6?w=900',
      'https://images.unsplash.com/photo-1533900298318-6b8da08a523e?w=900',
    ],
    wilayah: 'Jawa',
    kategori: 'Batik & Kerajinan',
    jamOperasional: 'Setiap hari, sekitar 08.00–17.00 WIB',
    komoditas: ['Batik', 'Rempah', 'Jajanan tradisional'],
    aktivitas: 'Jual beli batik, bahan pangan, dan jajanan di kios-kios pasar.',
    keunikan:
        'Berada di kawasan Malioboro dan menjadi ruang perdagangan sekaligus '
        'budaya Yogyakarta.',
  ),
  Pasar(
    id: 'pasar-apung',
    nama: 'Pasar Terapung Lok Baintan',
    lokasi: 'Banjar, Kalimantan Selatan',
    deskripsi: 'Pasar di atas sungai yang mempertemukan pedagang dan pembeli '
        'menggunakan jukung, perahu tradisional Banjar.',
    sejarah: 'Tradisi jual beli di sungai telah berlangsung turun-temurun dan '
        'menjadi salah satu identitas budaya masyarakat Banjar.',
    imageUrl:
        'https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=900',
      'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=900',
      'https://images.unsplash.com/photo-1473116763249-2faaef81ccda?w=900',
      'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=900',
    ],
    wilayah: 'Kalimantan',
    kategori: 'Hasil Bumi',
    jamOperasional: 'Pagi hari, sekitar 06.00–09.00 WITA',
    komoditas: ['Buah-buahan', 'Sayuran', 'Hasil kebun'],
    aktivitas:
        'Pedagang dan pembeli bertransaksi dari jukung yang berpapasan di sungai.',
    keunikan: 'Pasar berlangsung di atas Sungai Martapura menggunakan perahu '
        'tradisional Banjar.',
  ),
  Pasar(
    id: 'pasar-gedhe',
    nama: 'Pasar Gede Harjonagoro',
    lokasi: 'Surakarta, Jawa Tengah',
    deskripsi:
        'Pasar bersejarah dengan beragam bahan pangan, jajanan tradisional, '
        'dan arsitektur yang menjadi ikon Kota Solo.',
    sejarah: 'Dibangun pada awal abad ke-20, Pasar Gede menjadi pusat kegiatan '
        'ekonomi dan pertemuan budaya di Surakarta.',
    imageUrl: 'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=900',
      'https://images.unsplash.com/photo-1533900298318-6b8da08a523e?w=900',
      'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=900',
      'https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=900',
    ],
    wilayah: 'Jawa',
    kategori: 'Pangan & Jajanan',
    jamOperasional: 'Setiap hari, sekitar 06.00–17.00 WIB',
    komoditas: ['Sayuran', 'Buah-buahan', 'Jajanan tradisional'],
    aktivitas:
        'Perdagangan bahan pangan dan kuliner tradisional di pusat Kota Solo.',
    keunikan: 'Bangunan pasar bersejarah dengan arsitektur yang menjadi ikon '
        'Surakarta.',
  ),
  Pasar(
    id: 'pasar-badung',
    nama: 'Pasar Badung',
    lokasi: 'Denpasar, Bali',
    deskripsi: 'Pasar terbesar di Denpasar yang menyediakan kebutuhan harian, '
        'hasil bumi, kerajinan, serta berbagai bumbu Bali.',
    sejarah: 'Pasar Badung tumbuh menjadi pusat perdagangan utama Denpasar dan '
        'menjadi bagian dari kehidupan masyarakat setempat.',
    imageUrl:
        'https://images.unsplash.com/photo-1533900298318-6b8da08a523e?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1533900298318-6b8da08a523e?w=900',
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=900',
      'https://images.unsplash.com/photo-1543168256-418811576931?w=900',
    ],
    wilayah: 'Bali & Nusa Tenggara',
    kategori: 'Bumbu & Hasil Bumi',
    jamOperasional: 'Setiap hari, sekitar 05.00–17.00 WITA',
    komoditas: ['Bumbu Bali', 'Buah-buahan', 'Kerajinan'],
    aktivitas:
        'Perdagangan kebutuhan harian, hasil bumi, bumbu, dan kerajinan lokal.',
    keunikan: 'Pasar terbesar di Denpasar dan pusat aktivitas perdagangan '
        'masyarakat setempat.',
  ),
  Pasar(
    id: 'pasar-bersehati',
    nama: 'Pasar Bersehati',
    lokasi: 'Manado, Sulawesi Utara',
    deskripsi: 'Pasar rakyat di tepi laut yang ramai dengan hasil laut segar, '
        'sayur-mayur, dan bahan pangan khas Manado.',
    sejarah: 'Sebagai salah satu pasar utama Manado, Bersehati menjadi tempat '
        'bertemunya hasil bumi dan hasil laut dari berbagai daerah sekitar.',
    imageUrl: 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1550989460-0adf9ea622e2?w=900',
      'https://images.unsplash.com/photo-1560493676-04071c5f467b?w=900',
      'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=900',
    ],
    wilayah: 'Sulawesi',
    kategori: 'Hasil Laut',
    jamOperasional: 'Setiap hari, terutama pagi hingga siang WITA',
    komoditas: ['Ikan segar', 'Hasil laut', 'Sayuran'],
    aktivitas:
        'Jual beli hasil laut segar dan bahan pangan dari daerah sekitar.',
    keunikan:
        'Pasar rakyat di tepi laut yang mempertemukan hasil bumi dan hasil '
        'laut dari berbagai daerah sekitar Manado.',
  ),
];
