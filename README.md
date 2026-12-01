# 🎸 Gitaran — Asisten Latihan Gitar & Eksplorasi Ide Musik

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Gemini AI](https://img.shields.io/badge/Gemini_AI-3.8_Flash-8E75B2?logo=googlegemini&logoColor=white)

Aplikasi mobile berbasis Flutter yang dirancang untuk membantu gitaris mencari referensi posisi jari (*chord* dan *scale*) secara visual serta meracik ide progresi lagu berbasis kecerdasan buatan.

---

## 👨‍💻 Identitas Mahasiswa

| Keterangan | Detail |
| :--- | :--- |
| **Nama Lengkap** | Muhammad Rhamdani |
| **NIM** | 24552011055 |
| **Kelas** | TIF RM 24A |
| **Program Studi** | Teknik Informatika |
| **Perguruan Tinggi** | Universitas Teknologi Bandung (UTB) |
| **Mata Kuliah** | Pemrograman Mobile 2 |

---

## 🎯 Latar Belakang & Tujuan

Pemain gitar pemula hingga menengah sering mengalami kebuntuan saat mencari ide progresi *chord* baru maupun memvisualisasikan posisi jari pada papan *fretboard*. **Gitaran** hadir menggabungkan katalog diagram gitar presisi dengan asisten *songwriting* berbasis **Google Gemini AI** dalam satu antarmuka yang ringan dan responsif.

---

## ✨ Fitur Utama & Implementasi Teknis

1. **Autentikasi & Manajemen Sesi Lokal (`shared_preferences`)**
   * Alur *Splash Screen*, *Login*, dan *Register* dengan penyimpanan status sesi lokal sehingga pengguna tidak perlu masuk berulang kali.
2. **Jamming AI Real-Time (`google_generative_ai`)**
   * Menghasilkan rekomendasi progresi *chord*, pola *strumming*, tangga nada (*scale*) improvisasi, serta 4 baris pemantik lirik berdasarkan pilihan *mood* dan catatan tema pengguna.
   * Menggunakan pemrosesan *stream* (`StreamController`) agar teks jawaban muncul bertahap secara *real-time*.
   * Dilengkapi mekanisme *hard timeout* 5 detik dan pengalihan otomatis ke rekomendasi lokal terkurasi (`guitar_data.dart`) apabila server mengalami lonjakan permintaan (*high demand* / HTTP 503).
3. **Katalog Chord & Scale + Diagram Fretboard (`CustomPainter`)**
   * Pencarian dan penyaringan kategori antara **Chord** dan **Scale** beserta tingkat kesulitannya.
   * Diagram *fretboard* digambar secara terprogram menggunakan `CustomPainter` dengan 6 garis senar vertikal lurus, proporsi ketebalan senar bertingkat, *nut*, *inlay dot*, nomor fret, serta indikator *open string* (`O`) dan senar mati (`X`).
4. **Navigasi Persisten (`IndexedStack`)**
   * Mempertahankan *state* dan riwayat hasil racikan AI pada tab **Jamming AI** ketika pengguna berpindah ke tab **Beranda**, **Katalog**, atau **About**.

---

## 📂 Struktur Direktori Proyek

```text
lib/
├── main.dart                          # Entry point & konfigurasi tema utama aplikasi
├── models/
│   └── guitar_data.dart               # Model data katalog chord/scale & fallback Jamming AI
├── screens/
│   ├── splash_screen.dart             # Layar pembuka & pengecekan sesi login
│   ├── login_screen.dart              # Halaman masuk pengguna
│   ├── register_screen.dart           # Halaman pendaftaran akun baru
│   ├── main_navigation.dart           # Navigasi bawah berbasis IndexedStack
│   ├── home_screen.dart               # Beranda, ringkasan fitur & tips latihan
│   ├── jamming_ai_screen.dart         # Antarmuka generator ide musik berbasis Gemini AI
│   ├── catalog_screen.dart            # Daftar & filter katalog chord dan scale
│   ├── detail_diagram_screen.dart     # Visualisasi diagram fretboard dengan CustomPainter
│   └── about_screen.dart              # Informasi aplikasi & profil pengembang
├── services/
│   └── gemini_service.dart            # Komunikasi API Gemini, streaming & timeout handler
└── theme/
    └── app_theme.dart                 # Palet warna & tipografi terpusat
```

---

## 🎨 Sistem Warna Antarmuka

| Nama Token | Kode Hex | Peran Visual |
| :--- | :--- | :--- |
| `Fretboard Dark` | `#1E293B` | *AppBar*, tombol utama, dan kartu diagram |
| `Fretboard Inner` | `#0F172A` | Latar papan kayu *fretboard* |
| `Amber Accent` | `#F59E0B` | Aksen aktif, titik posisi jari, dan *highlight* |
| `Teal Accent` | `#0D9488` | Aksen sekunder dan indikator aksi salin |
| `Background Light` | `#F8FAFC` | Latar belakang utama layar |

---

## 📸 Dokumentasi Tampilan Aplikasi

| Splash Screen | Halaman Login |
| :---: | :---: |
| ![Splash Screen](screenshots/SplashScreen.jpeg) | ![Login](screenshots/Login.jpeg) |

| Halaman Register | Home Screen |
| :---: | :---: |
| ![Register](screenshots/Register.jpeg) | ![Home](screenshots/HomeScreen.jpeg) |

| Library Gemini | Jamming AI |
| :---: | :---: |
| ![Library](screenshots/JammingAI.jpeg) | ![Library](screenshots/JammingAI2.jpeg) |

| Halaman About | Detail Diagram |
| :---: | :---: |
| ![About](screenshots/About.jpeg) | ![Diagram](screenshots/Diagram.jpeg) |

---

## 🚀 Cara Menjalankan Proyek

1. **Clone repositori ini**
   ```bash
   git clone [https://github.com/USERNAME_GITHUB_KAMU/gitaran_app.git](https://github.com/USERNAME_GITHUB_KAMU/gitaran_app.git)
   cd gitaran_app
   ```

2. **Unduh seluruh dependensi Flutter**
   ```bash
   flutter pub get
   ```

3. **Konfigurasi API Key Gemini**
   * Dapatkan API Key gratis melalui [Google AI Studio](https://aistudio.google.com/).
   * Buka `lib/services/gemini_service.dart` dan masukkan kunci tersebut pada konstanta `_apiKey`.

4. **Jalankan aplikasi**
   ```bash
   flutter run -d chrome
   ```