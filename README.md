# Jelajah Pasar Tradisional

Jelajah Pasar Tradisional adalah aplikasi Flutter untuk menjelajahi informasi
pasar, melihat galeri foto, menyimpan pasar favorit, dan menulis catatan
kunjungan. State dan data akun disimpan lokal menggunakan Provider dan
`SharedPreferences`; kredensial akun dienkripsi dengan AES.

Aplikasi menyediakan data pasar tradisional dari berbagai pulau di Indonesia,
termasuk Maluku dan Papua. Foto galeri dimuat melalui internet.
Akun demo:

- Nama pengguna: `pengunjung`
- Kata sandi: `Pass123!`

Jalankan di Chrome dengan `flutter run -d chrome`. Pemeriksaan:

- `flutter analyze`
- `flutter test`
- `flutter build web`

