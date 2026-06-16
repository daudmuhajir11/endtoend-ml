# 📱 ML Demo Mobile App - Client Flutter

Aplikasi mobile berbasis Flutter yang berfungsi sebagai frontend client untuk sistem Machine Learning prediksi harga rumah dan segmentasi pelanggan. Aplikasi ini berinteraksi langsung dengan backend server Flask melalui RESTful API.

---

## 📋 Deskripsi Project

Aplikasi Flutter ini menyediakan antarmuka pengguna (UI) modern berkinerja tinggi untuk mengakses dua model machine learning dari backend:
1. **California House Price Prediction**: Estimasi nilai median harga rumah berdasarkan 8 indikator demografis dan geografis.
2. **Customer Segmentation**: Pengelompokkan perilaku belanja pelanggan ke dalam 4 tipe segmen berbeda menggunakan KMeans clustering.

### ✨ Fitur Utama
- **Aesthetics Premium**: Desain premium dengan efek gradasi warna modern (*glassmorphism*), tombol gradasi interaktif, dan kartu premium.
- **Dua Tema**: Mendukung perpindahan instan antara **Mode Terang (Light Mode)** dan **Mode Gelap (Dark Mode)**.
- **Preset Sampel Data**: Pengisian formulir secara instan menggunakan data sampel langsung dari web (Default/Cluster 0, Cluster 1, Cluster 2, dan Cluster 3) untuk memudahkan demo dan uji coba.
- **Konfigurasi API Dinamis**: Kemudahan dalam mengubah alamat IP/URL Server Backend Flask langsung dari dalam aplikasi melalui pengaturan di Bottom Sheet (dilengkapi shortcut untuk emulator Android dan localhost/web).

---

## 📁 Struktur File Project

Berikut adalah struktur file penting di dalam folder `lib/`:

```text
lib/
├── main.dart             # Entry point utama aplikasi, dashboard tab, toggle tema, & konfigurasi API URL
├── api_service.dart      # Modul HTTP client untuk berkomunikasi dengan endpoint /api/predict/ dan /api/cluster/
├── regression_page.dart  # Form input & visualisasi hasil untuk prediksi harga rumah (California Housing)
├── clustering_page.dart  # Form input, preset, & informasi taktik pemasaran hasil kluster segmentasi pelanggan
├── theme.dart            # Pengaturan warna dasar, tipografi, gradasi, serta konfigurasi Light & Dark Theme
└── widgets.dart          # Komponen UI kustom (PremiumCard, CustomTextField, GradientButton, PresetChip)
```

---

## 🛠️ Cara Instalasi

### Prasyarat
- **Flutter SDK** versi 3.0.0 atau yang terbaru.
- **Dart SDK** yang terintegrasi dengan instalasi Flutter Anda.
- **Android Studio / VS Code** lengkap dengan ekstensi Flutter & Dart.
- **Emulator** (Android/iOS) atau device fisik yang terhubung untuk pengujian.

### Langkah-Langkah Instalasi
1. Masuk ke direktori project mobile:
   ```bash
   cd endtoend_ml_mobile
   ```

2. Jalankan perintah untuk mengunduh semua paket dependensi pubspec:
   ```bash
   flutter pub get
   ```

3. Hubungkan perangkat pengujian (emulator atau HP fisik). Pastikan terdeteksi dengan menjalankan:
   ```bash
   flutter devices
   ```

---

## 🚀 Cara Pemakaian

### 1. Sinkronisasi dengan Backend Flask
Sebelum menjalankan aplikasi mobile, **pastikan server Flask Anda sudah aktif**. 
- Secara default, aplikasi mendeteksi jika dijalankan di emulator Android dan akan mengarahkan API ke `http://10.0.2.2:5000` (alamat loopback khusus emulator ke localhost komputer).
- Jika dijalankan di Web atau iOS, alamat default-nya adalah `http://127.0.0.1:5000`.

### 2. Menjalankan Aplikasi Mobile
Jalankan aplikasi dari terminal menggunakan perintah:
```bash
flutter run
```
Atau tekan **F5** jika Anda menggunakan editor VS Code dengan ekstensi Flutter terinstal.

### 3. Mengatur API URL di Aplikasi (Jika Perlu)
Jika server Flask Anda berjalan di alamat IP yang berbeda (misalnya saat menggunakan HP fisik di jaringan Wi-Fi lokal):
1. Ketuk ikon **Gear/Settings** di pojok kanan atas AppBar.
2. Di lembar konfigurasi yang muncul, masukkan base URL Flask Anda (contoh: `http://192.168.1.10:5000`).
3. Tekan tombol **Simpan Konfigurasi**.

### 4. Menguji Model Prediksi & Clustering
- **Navigasi**: Gunakan tab di bagian bawah layar untuk beralih antara tab **Regresi (Harga)** dan **Kluster (Pelanggan)**.
- **Preset Sampel**: Ketuk tombol chip preset (seperti `Default`, `Cluster 1 - Target (VIP)`, dll.) untuk mengisi formulir secara instan dengan nilai persis seperti yang digunakan di halaman web.
- **Kirim Formulir**: Ketuk tombol kirim di bawah formulir untuk memicu pemanggilan API dan melihat hasil visualisasi model secara real-time.
