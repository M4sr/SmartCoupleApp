# 💖 Smart Couple — Aplikasi Interaktif & Romantis untuk Pasangan Modern

[![Flutter Version](https://img.shields.io/badge/Flutter-%E2%89%A53.19.0-02569B?logo=flutter&style=flat-square)](https://flutter.dev)
[![Riverpod](https://img.shields.io/badge/State--Management-Riverpod-8A2BE2?style=flat-square)](https://riverpod.dev)
[![Firebase](https://img.shields.io/badge/Backend-Firebase-FFCA28?logo=firebase&style=flat-square)](https://firebase.google.com)
[![Platform Support](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-informational?style=flat-square)](#)
[![License](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](LICENSE)

**Smart Couple** adalah aplikasi mobile premium dan interaktif berbasis Flutter yang dirancang khusus untuk mempererat hubungan, menyelaraskan aktivitas harian, serta mendokumentasikan momen-momen indah bersama pasangan Anda. Dengan desain antarmuka yang modern, dinamis, *cute*, dan dilengkapi berbagai mikro-animasi interaktif, aplikasi ini memberikan pengalaman yang menyenangkan dan premium bagi pasangan kekasih.

---

## 📸 Tampilan Utama Aplikasi
Aplikasi ini memiliki desain premium dengan sentuhan dekoratif modern:
- **Tema Terkurasi:** Mode HSL pastel dan transisi warna yang lembut.
- **Mikro-Animasi:** Animasi tombol memantul (bouncy effect), pemuatan data yang interaktif, dan efek transisi dinamis berbasis Lottie.
- **Representasi Visual Gender:** Pemilihan peran maskulin (👦 **Cowo**) & feminin (👧 **Cewe**) dengan UI khusus yang disesuaikan.

---

## ✨ Fitur-Fitur Utama (Features)

### 1. 🔐 Onboarding & Autentikasi Cerdas
* **Role Selection Interaktif:** Alur visual yang lucu untuk memilih peran antara pasangan 1 (👦 Cowo) dan pasangan 2 (👧 Cewe) dengan transisi mulus.
* **Google Sign-In Terintegrasi:** Tombol login Google yang responsif lengkap dengan state loading eksklusif dan penanganan pembatalan interaktif (*silent error handling*).
* **Pairing Code System:** Menghubungkan akun Anda dengan akun pasangan menggunakan kode unik instan.

### 2. 📊 Dashboard Utama & Navigasi PageView
Menggunakan navigasi swipe horizontal modern untuk berpindah antar halaman utama:
* **Ide Kencan (Swipeable Cards):** Rekomendasi aktivitas kencan romantis yang bisa digeser dan ditandai sebagai favorit.
* **Tugas Bersama (Shared Tasks):** Daftar tugas bersama dengan progress bar dinamis untuk melihat persentase penyelesaian misi harian.
* **Kalender Cinta (Love Calendar):** Kalender kustom untuk mencatat hari jadian, janji temu, dan pengingat hari ulang tahun pasangan.
* **Kuis Harian (Daily Quizzes):** Kuis seru harian untuk menguji seberapa jauh Anda mengenal pasangan Anda.

### 3. 📍 Pelacak Lokasi Real-Time (Location Sharing)
* Pemantauan lokasi presisi secara berkala menggunakan Google Maps API.
* Dilengkapi dengan status baterai pasangan, kecepatan berjalan, dan status online/offline terkini.

### 4. 📸 Album Memori & Jurnal Foto (Moments Vault)
* Simpan dokumentasi foto kenangan bersama dalam galeri awan (cloud storage).
* Tulis deskripsi jurnal kecil untuk mengingat kembali momen romantis tersebut kapan saja.

### 5. 💬 Obrolan Privat & Kustomisasi
* Ruang obrolan aman, cepat, dan terenkripsi khusus hanya untuk Anda dan pasangan.
* Kirim stiker lucu, foto, serta pesan kilat dengan notifikasi instan.

---

## 🛠️ Tech Stack & Arsitektur Kode

Aplikasi ini dibangun menggunakan arsitektur modern berstandar industri demi performa, keamanan, dan skalabilitas terbaik:

* **Framework:** [Flutter](https://flutter.dev) (Dart)
* **State Management:** [Riverpod Architecture](https://riverpod.dev) (menggunakan *Riverpod Generator* untuk optimasi *dependency injection* dan *state tracking*).
* **Database & Auth:** [Firebase Suite](https://firebase.google.com) (Authentication, Firestore Database, Cloud Storage).
* **Routing:** [GoRouter](https://pub.dev/packages/go_router) (Declarative routing dengan integrasi deep-link).
* **Animasi:** [Lottie](https://pub.dev/packages/lottie) & Custom implicit animations.
* **Storage Lokal:** [Shared Preferences / Secure Storage](https://pub.dev/packages/flutter_secure_storage) untuk menyimpan preferensi sesi & tema.

### Struktur Folder (Feature-First Directory Structure)

Proyek ini menggunakan struktur folder modular berdasarkan fitur untuk mempermudah pengembangan dan pemeliharaan:

```text
lib/
├── core/
│   ├── theme/          # Palet warna aplikasi, tipografi, dan gaya tombol kustom
│   ├── routes/         # Konfigurasi deklaratif rute halaman (GoRouter)
│   └── constants/      # Gambar, teks statis, dan konfigurasi API
├── features/
│   ├── auth/           # Fitur login, register, role selection, dan pairing
│   │   ├── screens/
│   │   └── providers/
│   ├── home/           # Halaman utama (Dashboard, Quick Actions, PageView controller)
│   ├── chat/           # Sistem perpesanan real-time
│   ├── location/       # Google Maps tracker & geolocation services
│   ├── memories/       # Galeri foto kenangan bersama
│   └── profile/        # Pengaturan tema, tanggal jadian, dan pemutusan akun
├── shared/
│   ├── widgets/        # Komponen UI global (tombol bouncy, loader kustom, appbar)
│   └── providers/      # Provider Riverpod global (auth state, user info)
└── main.dart           # Titik masuk aplikasi & inisialisasi Firebase
```

---

## 🚀 Panduan Instalasi (Getting Started)

Ikuti langkah-langkah di bawah ini untuk menjalankan proyek ini di lingkungan lokal Anda:

### 1. Prasyarat
Pastikan Anda sudah menginstal perangkat lunak berikut:
* **Flutter SDK** (versi `>=3.19.0`)
* **Dart SDK** (versi `>=3.3.0`)
* **Android Studio** atau **VS Code** dengan ekstensi Flutter & Dart terpasang
* **Java Development Kit (JDK)** versi 17

### 2. Kloning Repositori
```bash
git clone https://github.com/M4sr/SmartCoupleApp.git
cd SmartCoupleApp
```

### 3. Konfigurasi Dependensi
Jalankan perintah berikut untuk mengunduh semua package yang diperlukan:
```bash
flutter pub get
```

### 4. Konfigurasi Firebase
Aplikasi ini membutuhkan konfigurasi Firebase. Hubungkan proyek Anda dengan Firebase:
* Buat proyek baru di [Firebase Console](https://console.firebase.google.com/).
* Unduh file `google-services.json` dan letakkan di direktori `android/app/`.
* Unduh file `GoogleService-Info.plist` dan letakkan di direktori `ios/Runner/`.
* Aktifkan layanan **Authentication (Google & Email/Password)**, **Cloud Firestore**, dan **Firebase Storage**.

### 5. Generate Aset & Kode Otomatis
Jalankan build runner untuk men-generate provider Riverpod dan aset ikon peluncur:
```bash
# Men-generate state providers
flutter pub run build_runner build --delete-conflicting-outputs

# Mengupdate icon aplikasi (launcher icons)
flutter pub run flutter_launcher_icons
```

### 6. Jalankan Aplikasi
Hubungkan perangkat fisik Android/iOS atau jalankan emulator, kemudian eksekusi perintah:
```bash
flutter run
```

---

## 🎨 Kustomisasi Tema & Visual

Anda dapat mengubah warna dasar tema aplikasi secara global melalui file konfigurasi core:
* Buka file [app_theme.dart](file:///d:/JOKITA.ID/smart_couple/lib/core/theme/app_theme.dart).
* Sesuaikan nilai HSL, gradasi warna, dan sudut kelengkungan tombol (*border radius*) untuk mengubah identitas visual aplikasi secara instan.

---

## 📄 Kontribusi
Kontribusi selalu terbuka untuk pengembangan fitur yang lebih menarik! 
1. *Fork* repositori ini.
2. Buat *feature branch* baru (`git checkout -b feature/FiturKeren`).
3. Lakukan *commit* terhadap perubahan Anda (`git commit -m 'Menambahkan Fitur Keren'`).
4. *Push* ke branch tersebut (`git push origin feature/FiturKeren`).
5. Buat *Pull Request* baru di GitHub.

---

## 📝 Lisensi
Proyek ini dilisensikan di bawah **Lisensi MIT** - lihat file [LICENSE](LICENSE) untuk detail lebih lanjut.

---

<p align="center">
  Dibuat dengan 💖 oleh <a href="https://github.com/username">Tim Pengembang Smart Couple</a>
</p>
