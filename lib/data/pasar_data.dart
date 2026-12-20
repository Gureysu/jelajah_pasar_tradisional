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
  Pasar(
    id: 'pasar-tanah-abang',
    nama: 'Pasar Tanah Abang',
    lokasi: 'Jakarta Pusat, DKI Jakarta',
    deskripsi: 'Pusat perdagangan tekstil dan busana yang telah lama menjadi '
        'tujuan pedagang dan pembeli dari berbagai daerah.',
    sejarah: 'Kawasan perdagangan Tanah Abang berkembang sejak abad ke-18 '
        'dan kini dikenal sebagai salah satu pusat grosir tekstil terbesar.',
    imageUrl: 'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=900',
      'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=900',
      'https://images.unsplash.com/photo-1533900298318-6b8da08a523e?w=900',
      'https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=900',
    ],
    wilayah: 'Jawa',
    kategori: 'Batik & Kerajinan',
    jamOperasional: 'Umumnya siang hingga sore; jadwal berbeda tiap blok',
    komoditas: ['Tekstil', 'Pakaian', 'Batik'],
    aktivitas: 'Perdagangan grosir dan eceran tekstil serta pakaian.',
    keunikan: 'Kawasan pasar grosir tekstil yang ramai dikunjungi pembeli '
        'dari berbagai daerah.',
  ),
  Pasar(
    id: 'pasar-johar',
    nama: 'Pasar Johar',
    lokasi: 'Semarang, Jawa Tengah',
    deskripsi: 'Pasar bersejarah di pusat Semarang yang menyediakan bahan '
        'pangan, kebutuhan harian, dan produk lokal.',
    sejarah: 'Pasar Johar telah lama menjadi pusat perdagangan masyarakat '
        'Semarang dan dikenal dengan bangunan pasarnya yang bersejarah.',
    imageUrl: 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1560493676-04071c5f467b?w=900',
      'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=900',
      'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=900',
    ],
    wilayah: 'Jawa',
    kategori: 'Pangan & Jajanan',
    jamOperasional: 'Setiap hari, umumnya pagi hingga sore WIB',
    komoditas: ['Bahan pangan', 'Kebutuhan harian', 'Jajanan'],
    aktivitas: 'Jual beli bahan pangan dan kebutuhan harian di pusat kota.',
    keunikan: 'Salah satu pasar bersejarah yang menjadi bagian dari kawasan '
        'perdagangan Kota Semarang.',
  ),
  Pasar(
    id: 'pasar-klewer',
    nama: 'Pasar Klewer',
    lokasi: 'Surakarta, Jawa Tengah',
    deskripsi: 'Pasar tekstil dan batik yang menjadi salah satu tujuan '
        'belanja terkenal di Kota Surakarta.',
    sejarah: 'Pasar Klewer berkembang sebagai pusat perdagangan batik dan '
        'tekstil di Surakarta sejak masa setelah kemerdekaan.',
    imageUrl: 'https://images.unsplash.com/photo-1543168256-418811576931?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1543168256-418811576931?w=900',
      'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=900',
      'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=900',
      'https://images.unsplash.com/photo-1533900298318-6b8da08a523e?w=900',
    ],
    wilayah: 'Jawa',
    kategori: 'Batik & Kerajinan',
    jamOperasional: 'Setiap hari, umumnya pagi hingga sore WIB',
    komoditas: ['Batik', 'Kain', 'Pakaian'],
    aktivitas: 'Perdagangan batik dan tekstil secara grosir maupun eceran.',
    keunikan: 'Dikenal luas sebagai tujuan belanja batik di Kota Surakarta.',
  ),
  Pasar(
    id: 'pasar-cihapit',
    nama: 'Pasar Cihapit',
    lokasi: 'Bandung, Jawa Barat',
    deskripsi: 'Pasar lingkungan di Bandung yang menawarkan bahan pangan '
        'segar, makanan, dan berbagai kebutuhan sehari-hari.',
    sejarah: 'Pasar Cihapit telah melayani warga Bandung selama puluhan tahun '
        'dan berkembang bersama lingkungan sekitarnya.',
    imageUrl: 'https://images.unsplash.com/photo-1560493676-04071c5f467b?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1560493676-04071c5f467b?w=900',
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=900',
      'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=900',
    ],
    wilayah: 'Jawa',
    kategori: 'Pangan & Jajanan',
    jamOperasional: 'Setiap hari, terutama pagi hingga siang WIB',
    komoditas: ['Sayuran', 'Buah-buahan', 'Makanan'],
    aktivitas: 'Belanja bahan pangan segar dan makanan di pasar lingkungan.',
    keunikan: 'Pasar tradisional di kawasan Cihapit yang dikenal warga dan '
        'pengunjung kuliner Bandung.',
  ),
  Pasar(
    id: 'pasar-bawah',
    nama: 'Pasar Bawah',
    lokasi: 'Pekanbaru, Riau',
    deskripsi: 'Pasar di tepi Sungai Siak yang menjual bahan pangan, produk '
        'lokal, dan barang khas Melayu.',
    sejarah: 'Pasar Bawah tumbuh sebagai kawasan perdagangan lama Pekanbaru '
        'yang berdekatan dengan Sungai Siak.',
    imageUrl:
        'https://images.unsplash.com/photo-1533900298318-6b8da08a523e?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1533900298318-6b8da08a523e?w=900',
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1550989460-0adf9ea622e2?w=900',
      'https://images.unsplash.com/photo-1514933651103-005eec06c04b?w=900',
    ],
    wilayah: 'Sumatra',
    kategori: 'Hasil Bumi',
    jamOperasional: 'Setiap hari, umumnya pagi hingga sore WIB',
    komoditas: ['Bahan pangan', 'Produk lokal', 'Barang khas Melayu'],
    aktivitas: 'Perdagangan kebutuhan harian dan produk lokal di kawasan '
        'tepi Sungai Siak.',
    keunikan: 'Berada di kawasan perdagangan lama Pekanbaru dekat Sungai Siak.',
  ),
  Pasar(
    id: 'pasar-16-ilir',
    nama: 'Pasar 16 Ilir',
    lokasi: 'Palembang, Sumatera Selatan',
    deskripsi: 'Pasar pusat kota yang menjual kebutuhan harian, hasil bumi, '
        'dan produk perdagangan lainnya.',
    sejarah: 'Kawasan 16 Ilir telah lama menjadi pusat kegiatan perdagangan '
        'Palembang di tepi Sungai Musi.',
    imageUrl:
        'https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=900',
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=900',
      'https://images.unsplash.com/photo-1550989460-0adf9ea622e2?w=900',
    ],
    wilayah: 'Sumatra',
    kategori: 'Hasil Bumi',
    jamOperasional: 'Setiap hari, umumnya pagi hingga sore WIB',
    komoditas: ['Hasil bumi', 'Bahan pangan', 'Kebutuhan harian'],
    aktivitas: 'Jual beli kebutuhan masyarakat di kawasan perdagangan '
        'pusat Kota Palembang.',
    keunikan: 'Terletak di kawasan perdagangan lama yang dekat dengan Sungai '
        'Musi dan Jembatan Ampera.',
  ),
  Pasar(
    id: 'pasar-ateh',
    nama: 'Pasar Ateh',
    lokasi: 'Bukittinggi, Sumatera Barat',
    deskripsi: 'Pasar di pusat Bukittinggi yang menawarkan kebutuhan harian, '
        'kuliner, dan produk khas Minangkabau.',
    sejarah: 'Pasar Ateh telah menjadi bagian dari pusat perdagangan dan '
        'aktivitas masyarakat Bukittinggi.',
    imageUrl:
        'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=900',
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1550989460-0adf9ea622e2?w=900',
      'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=900',
    ],
    wilayah: 'Sumatra',
    kategori: 'Pangan & Jajanan',
    jamOperasional: 'Setiap hari, umumnya pagi hingga sore WIB',
    komoditas: ['Kuliner Minang', 'Bahan pangan', 'Produk lokal'],
    aktivitas: 'Belanja kebutuhan harian dan kuliner di pusat Bukittinggi.',
    keunikan: 'Berada di kawasan pusat kota yang ramai dikunjungi wisatawan.',
  ),
  Pasar(
    id: 'pasar-siring',
    nama: 'Pasar Terapung Siring Piere Tendean',
    lokasi: 'Banjarmasin, Kalimantan Selatan',
    deskripsi: 'Pasar terapung di kawasan Siring Piere Tendean yang '
        'menghadirkan pedagang dengan perahu tradisional.',
    sejarah: 'Pasar terapung ini menampilkan tradisi perdagangan sungai '
        'masyarakat Banjar di kawasan perkotaan Banjarmasin.',
    imageUrl:
        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=900',
      'https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=900',
      'https://images.unsplash.com/photo-1473116763249-2faaef81ccda?w=900',
      'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=900',
    ],
    wilayah: 'Kalimantan',
    kategori: 'Hasil Bumi',
    jamOperasional: 'Pagi hari, terutama akhir pekan WITA',
    komoditas: ['Buah-buahan', 'Hasil kebun', 'Makanan lokal'],
    aktivitas: 'Jual beli hasil kebun dan makanan lokal menggunakan perahu.',
    keunikan: 'Kegiatan pasar berlangsung di sungai di kawasan Siring '
        'Piere Tendean.',
  ),
  Pasar(
    id: 'pasar-tomohon',
    nama: 'Pasar Beriman Tomohon',
    lokasi: 'Tomohon, Sulawesi Utara',
    deskripsi: 'Pasar rakyat di Tomohon yang memperdagangkan hasil bumi, '
        'sayuran, dan komoditas lokal.',
    sejarah: 'Pasar Beriman menjadi salah satu pusat perdagangan dan '
        'penyediaan bahan pangan bagi masyarakat Tomohon.',
    imageUrl: 'https://images.unsplash.com/photo-1560493676-04071c5f467b?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1560493676-04071c5f467b?w=900',
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1550989460-0adf9ea622e2?w=900',
      'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=900',
    ],
    wilayah: 'Sulawesi',
    kategori: 'Hasil Bumi',
    jamOperasional: 'Setiap hari, umumnya pagi hingga sore WITA',
    komoditas: ['Sayuran', 'Hasil bumi', 'Bahan pangan'],
    aktivitas: 'Perdagangan hasil pertanian dan kebutuhan pangan masyarakat.',
    keunikan: 'Berada di kota dataran tinggi Tomohon yang dikenal dengan '
        'hasil pertaniannya.',
  ),
  Pasar(
    id: 'pasar-kumbasari',
    nama: 'Pasar Kumbasari',
    lokasi: 'Denpasar, Bali',
    deskripsi: 'Pasar di pusat Denpasar yang menjual kebutuhan harian, '
        'pakaian, dan kerajinan khas Bali.',
    sejarah: 'Pasar Kumbasari berkembang sebagai pusat perdagangan '
        'masyarakat Denpasar di kawasan tepi Tukad Badung.',
    imageUrl: 'https://images.unsplash.com/photo-1543168256-418811576931?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1543168256-418811576931?w=900',
      'https://images.unsplash.com/photo-1533900298318-6b8da08a523e?w=900',
      'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=900',
      'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=900',
    ],
    wilayah: 'Bali & Nusa Tenggara',
    kategori: 'Batik & Kerajinan',
    jamOperasional: 'Setiap hari, umumnya pagi hingga sore WITA',
    komoditas: ['Kerajinan Bali', 'Pakaian', 'Kebutuhan harian'],
    aktivitas: 'Perdagangan kebutuhan harian dan kerajinan untuk warga serta '
        'pengunjung.',
    keunikan: 'Pasar bertingkat di pusat Denpasar yang dikenal dengan '
        'perdagangan kerajinan dan produk lokal.',
  ),
  Pasar(
    id: 'pasar-mardika',
    nama: 'Pasar Mardika',
    lokasi: 'Ambon, Maluku',
    deskripsi:
        'Pasar tradisional utama di Kota Ambon yang menjual bahan pangan, '
        'hasil laut, rempah, dan kebutuhan masyarakat Maluku.',
    sejarah: 'Pasar Mardika telah lama menjadi pusat perdagangan dan pertemuan '
        'masyarakat Ambon dalam memenuhi kebutuhan sehari-hari.',
    imageUrl: 'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1550989460-0adf9ea622e2?w=900',
      'https://images.unsplash.com/photo-1560493676-04071c5f467b?w=900',
      'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=900',
    ],
    wilayah: 'Maluku',
    kategori: 'Hasil Laut',
    jamOperasional: 'Setiap hari, umumnya pagi hingga sore WIT',
    komoditas: ['Ikan segar', 'Rempah', 'Bahan pangan'],
    aktivitas:
        'Jual beli hasil laut, sayur, buah, rempah, dan kebutuhan harian '
        'masyarakat Ambon.',
    keunikan:
        'Pusat belanja kebutuhan harian di Ambon yang kaya dengan cita rasa '
        'dan komoditas khas kepulauan Maluku.',
  ),
  Pasar(
    id: 'pasar-batu-merah',
    nama: 'Pasar Batu Merah',
    lokasi: 'Ambon, Maluku',
    deskripsi:
        'Pasar rakyat di Ambon yang ramai dengan penjualan ikan, sayuran, '
        'buah, bumbu, serta jajanan tradisional Maluku.',
    sejarah: 'Pasar Batu Merah tumbuh sebagai pusat perdagangan lingkungan '
        'yang melayani warga Ambon dan pedagang dari kawasan sekitarnya.',
    imageUrl: 'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?w=900',
      'https://images.unsplash.com/photo-1533900298318-6b8da08a523e?w=900',
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1550989460-0adf9ea622e2?w=900',
    ],
    wilayah: 'Maluku',
    kategori: 'Pangan & Jajanan',
    jamOperasional: 'Setiap hari, terutama pagi hingga siang WIT',
    komoditas: ['Ikan', 'Sayuran', 'Buah-buahan', 'Jajanan tradisional'],
    aktivitas: 'Perdagangan bahan pangan segar dan makanan tradisional untuk '
        'warga kawasan Batu Merah.',
    keunikan: 'Pasar lingkungan yang menawarkan produk segar dengan suasana '
        'jual beli khas masyarakat Ambon.',
  ),
  Pasar(
    id: 'pasar-youtefa',
    nama: 'Pasar Youtefa',
    lokasi: 'Jayapura, Papua',
    deskripsi:
        'Pasar tradisional di Jayapura yang menjual hasil laut, sayur, buah, '
        'dan bahan pangan khas Tanah Papua.',
    sejarah:
        'Pasar Youtefa berada di kawasan Teluk Youtefa dan telah lama menjadi '
        'lokasi transaksi kebutuhan masyarakat Kota Jayapura.',
    imageUrl:
        'https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1500375592092-40eb2168fd21?w=900',
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1560493676-04071c5f467b?w=900',
      'https://images.unsplash.com/photo-1550989460-0adf9ea622e2?w=900',
    ],
    wilayah: 'Papua',
    kategori: 'Hasil Laut',
    jamOperasional: 'Setiap hari, umumnya pagi hingga sore WIT',
    komoditas: ['Ikan laut', 'Hasil laut', 'Sayuran', 'Buah-buahan'],
    aktivitas:
        'Jual beli bahan pangan, hasil laut, dan produk lokal di sekitar '
        'Teluk Youtefa.',
    keunikan:
        'Pasar kota di tepi Teluk Youtefa yang menghubungkan pedagang laut '
        'dan pembeli dengan komoditas khas Papua.',
  ),
  Pasar(
    id: 'pasar-pharaa',
    nama: 'Pasar Pharaa Sentani',
    lokasi: 'Sentani, Kabupaten Jayapura, Papua',
    deskripsi:
        'Pasar tradisional di Sentani yang mempertemukan produk pertanian, '
        'hasil laut Danau Sentani, dan kerajinan masyarakat setempat.',
    sejarah:
        'Pasar Pharaa tumbuh sebagai pusat transaksi ekonomi bagi masyarakat '
        'Sentani dan kawasan Danau Sentani.',
    imageUrl:
        'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=900',
    galleryUrls: [
      'https://images.unsplash.com/photo-1567306226416-28f0efdc88ce?w=900',
      'https://images.unsplash.com/photo-1560493676-04071c5f467b?w=900',
      'https://images.unsplash.com/photo-1542838132-92c53300491e?w=900',
      'https://images.unsplash.com/photo-1578916171728-46686eac8d58?w=900',
    ],
    wilayah: 'Papua',
    kategori: 'Hasil Bumi',
    jamOperasional: 'Setiap hari, umumnya pagi hingga sore WIT',
    komoditas: ['Hasil pertanian', 'Ikan Danau Sentani', 'Kerajinan'],
    aktivitas: 'Perdagangan hasil kebun, ikan danau, kebutuhan harian, serta '
        'kerajinan masyarakat Sentani.',
    keunikan: 'Pasar yang dekat kawasan Danau Sentani dan menampilkan beragam '
        'produk pangan serta budaya lokal.',
  ),
];
