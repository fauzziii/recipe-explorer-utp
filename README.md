# Recipe Explorer - UTP Mobile Programming

**Nama:** Ahmad Fauzi  
**NPM:** 065124154  
**Kelas:** GAB C

Aplikasi katalog resep masakan berbasis Flutter yang mengambil data dari TheMealDB API. Aplikasi ini menggunakan kombinasi **Public API (HTTP)** dan **Local Storage (SharedPreferences)** untuk menyimpan resep favorit.

## Fitur Utama

- Mencari resep dari API TheMealDB.
- Melihat detail resep (gambar, kategori, asal daerah).
- Menyimpan resep ke daftar Favorit (Local Storage).
- Menghapus resep dari daftar Favorit.

## Cara Menjalankan

1. Clone repo ini.
2. Jalankan `flutter pub get` untuk menginstall dependensi.
3. Jalankan di emulator/HP: `flutter run`
4. (Khusus Flutter Web/Chrome): Gunakan perintah ini untuk menghindari error CORS API:
   `flutter run -d chrome --web-browser-flag "--disable-web-security"`

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
