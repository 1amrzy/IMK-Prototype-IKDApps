# IMK-Prototype-IKDApps

Project Mata Kuliah : Interaksi Manusia Komputer
Year : 2026
Prototype : IKD 
Evaluation : -

Anggota : 
*Rizky Rafif Putra Pratama*
*Fairuz Siba*
*Argya Seno*

## Prototipe Flutter Android

Frontend berbasis Flutter/Dart, tanpa database, akun sungguhan, atau koneksi layanan Dukcapil. Semua perubahan berada di memori dan kembali ke data awal ketika aplikasi ditutup. Identitas, dokumen, QR, cetak, dan biometrik adalah simulasi.

### Menjalankan

Pasang Flutter **3.50.1 atau lebih baru** (Dart 3.14+) dan Android SDK, lalu jalankan dari direktori proyek:

```sh
flutter pub get
flutter run
```

Untuk preview browser: `flutter run -d chrome`. Untuk APK debug: `flutter build apk --debug`. Hasil build berada di `build/app/outputs/flutter-apk/app-debug.apk`.

PIN awal demo adalah **123456**. Onboarding dapat dilewati. Tombol Kunci membuka layar PIN; PIN dapat diganti pada Pengaturan. Lepas Perangkat dan Hapus Akun mereset sesi demo setelah konfirmasi.

### Alur yang tersedia

- Onboarding empat halaman, beranda, buka/tutup tampilan identitas.
- Biodata, data keluarga dan detail anggota.
- Dokumenku dengan dua tab, pratinjau KK/akta dan simulasi cetak.
- KTP contoh, tampilan QR dan simulasi pemindaian.
- Histori aktivitas sesi, informasi kantor, pencarian dari tiga nama contoh.
- Simulasi pelayanan dan pemantauan permohonan.
- Perubahan email/telepon dengan validasi, ubah PIN, toggle simulasi biometrik, reset sesi.

### Referensi dan batas kemiripan

Referensi: [listing resmi Identitas Kependudukan Digital di Google Play](https://play.google.com/store/apps/details?hl=id&id=gov.dukcapil.mobile_id), diakses 26 November 2026. Tema biru, susunan menu beranda, kartu identitas, menu pengaturan, dan navigasi bawah mengikuti screenshot publik listing tersebut. Layar detail yang tidak tampak di referensi dibuat sebagai interpretasi untuk prototipe; kemiripan 100% belum dapat diverifikasi. Ilustrasi dan ikon memakai Material Icons, bukan aset resmi. Label data contoh membedakan prototipe dari identitas yang sah.

Font Poppins dibundel agar tidak memerlukan internet saat runtime; lisensi ada di `assets/fonts/OFL.txt`.

### Pemeriksaan

```sh
flutter analyze
flutter test
```

Pengujian widget mencakup navigasi biodata, penyembunyian identitas, PIN salah/benar, penggantian PIN, perubahan email, layar kecil, dan pencarian data lokal. Preview beranda ada di [test/goldens/home.png](test/goldens/home.png).

Validasi pada 26 November 2026 dengan Flutter 3.50.1: analisis tanpa masalah, 3 pengujian lulus, dan build APK debug berhasil. APK belum diuji pada perangkat Android fisik.
