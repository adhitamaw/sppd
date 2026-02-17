# SPPD Mobile Application

![Flutter](https://img.shields.io/badge/Flutter-3.2.3-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![PHP](https://img.shields.io/badge/PHP-Backend-777BB4?logo=php)
![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql)

Aplikasi mobile untuk manajemen **Surat Perintah Perjalanan Dinas (SPPD)** yang memudahkan proses pembuatan, pengelolaan, dan pelacakan perjalanan dinas pegawai secara digital.

## 📋 Deskripsi

SPPD Mobile Application adalah sistem manajemen perjalanan dinas berbasis Flutter yang terintegrasi dengan backend PHP dan MySQL. Aplikasi ini dirancang untuk mempermudah proses administrasi perjalanan dinas, mulai dari pembuatan SPPD, pengelolaan pengikut, hingga perhitungan biaya perjalanan.

### Fitur Utama

- ✈️ **Manajemen SPPD**
  - Pembuatan SPPD baru dengan form lengkap
  - Detail informasi perjalanan (tanggal, tujuan, maksud)
  - Status tracking perjalanan dinas
  - Pemilihan transportasi (Pesawat, Domestik)
  
- 👥 **Manajemen Pengikut**
  - Tambah/Edit/Hapus data pengikut perjalanan
  - Informasi pegawai (Nama, Golongan, Jabatan)
  - Tracking jumlah pengikut per SPPD

- 💰 **Manajemen Biaya**
  - Perhitungan otomatis biaya perjalanan
  - Detail breakdown biaya per kategori
  - Total biaya keseluruhan SPPD

- 🔍 **Fitur Pencarian & Filter**
  - Pencarian SPPD berdasarkan nomor/tujuan
  - Filter berdasarkan status dan tanggal
  - Sorting data SPPD

## 🛠️ Tech Stack

### Frontend (Mobile)
- **Framework**: Flutter 3.2.3+
- **Language**: Dart 3.0+
- **State Management**: StatefulWidget with TickerProvider
- **HTTP Client**: http ^0.13.4
- **Date Formatting**: intl ^0.17.0

### Backend
- **Language**: PHP 7.4+
- **Database**: MySQL 8.0
- **Server**: Laragon (localhost:3307)
- **API Architecture**: RESTful API

### Platform Support
- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 📁 Struktur Proyek

```
SPPD/
├── lib/
│   ├── main.dart                      # Entry point aplikasi
│   ├── Backend/
│   │   └── AlterFunction.dart         # Helper functions & constants
│   ├── Database/
│   │   ├── Employee.dart              # Model data pegawai
│   │   ├── Harga.dart                 # Model data harga/biaya
│   │   ├── Pengikut.dart              # Model data pengikut
│   │   ├── Pesawat.dart               # Model data pesawat
│   │   ├── PostSppd.dart              # Model data SPPD
│   │   └── Provinsi.dart              # Model data provinsi/kota
│   └── FrontEnd/
│       ├── Cost/
│       │   ├── Cost.dart              # Dialog input biaya
│       │   └── CostDetail.dart        # Detail biaya SPPD
│       ├── Pengikut/
│       │   ├── PengikutMain.dart      # List pengikut
│       │   ├── PengikutCreate.dart    # Form tambah pengikut
│       │   └── pengikutDetail.dart    # Detail pengikut
│       ├── SppdMaster/
│       │   ├── sppd.dart              # List SPPD utama
│       │   ├── sppdMasterCreate.dart  # Form pembuatan SPPD
│       │   └── sppdDetail.dart        # Detail SPPD
│       └── TickerProvider/
│           ├── SPPD.dart              # Adapter untuk animasi SPPD
│           └── PengikutAdapter.dart   # Adapter untuk animasi Pengikut
├── api develop and sql/
│   ├── config.php                     # Konfigurasi database
│   ├── get_sppd.php                   # API fetch SPPD
│   ├── add_sppd.php                   # API create SPPD
│   ├── del_sppd.php                   # API delete SPPD
│   ├── get_employee.php               # API fetch pegawai
│   ├── get_pengikut.php               # API fetch pengikut
│   ├── add_pengikut.php               # API create pengikut
│   ├── get_kota.php                   # API fetch kota/provinsi
│   ├── get_pesawat.php                # API fetch data pesawat
│   ├── get_harga.php                  # API fetch harga
│   ├── add_harga.php                  # API create harga
│   ├── test_connection.php            # Test koneksi database
│   └── sppd import sql.sql            # Database schema
├── assets/
│   └── images/
│       ├── logo.jpg                   # Logo aplikasi
│       └── line.png                   # Asset dekorasi
├── android/                           # Konfigurasi Android
├── ios/                               # Konfigurasi iOS
├── web/                               # Konfigurasi Web
├── windows/                           # Konfigurasi Windows
├── macos/                             # Konfigurasi macOS
├── linux/                             # Konfigurasi Linux
├── pubspec.yaml                       # Dependencies Flutter
└── analysis_options.yaml              # Linter rules

```

## 🚀 Instalasi & Setup

### Prasyarat

- Flutter SDK 3.2.3 atau lebih baru
- Dart SDK 3.0 atau lebih baru
- PHP 7.4+ (Laragon atau XAMPP)
- MySQL 8.0+
- Android Studio / VS Code dengan Flutter extension

### Langkah Instalasi

#### 1. Clone Repository

```bash
git clone <repository-url>
cd SPPD
```

#### 2. Install Dependencies Flutter

```bash
flutter pub get
```

#### 3. Setup Database

1. Import database schema:
```bash
# Buka phpMyAdmin atau MySQL client
# Import file: api develop and sql/sppd import sql.sql
```

2. Konfigurasi database di `api develop and sql/config.php`:
```php
define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '');
define('DB_NAME', 'sppd');
define('DB_PORT', 3307);
```

#### 4. Setup Backend API

1. Copy folder `api develop and sql` ke direktori web server:
   - Laragon: `C:\laragon\www\API SPPD MOBILE\`
   - XAMPP: `C:\xampp\htdocs\API SPPD MOBILE\`

2. Update API endpoint di `lib/Backend/AlterFunction.dart`:
```dart
const String api = "localhost/API SPPD MOBILE"; // atau IP server Anda
```

#### 5. Run Aplikasi

```bash
# Check available devices
flutter devices

# Run on specific device
flutter run -d <device-id>

# Run on Chrome (web)
flutter run -d chrome

# Build APK for Android
flutter build apk --release
```

## 📡 API Endpoints

### SPPD Management

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET | `/get_sppd.php` | Mengambil semua data SPPD |
| POST | `/add_sppd.php` | Membuat SPPD baru |
| DELETE | `/del_sppd.php` | Menghapus SPPD |

### Pengikut Management

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET | `/get_pengikut.php?nosppd={id}` | Mengambil data pengikut |
| POST | `/add_pengikut.php` | Menambah pengikut baru |

### Master Data

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET | `/get_employee.php` | Mengambil data pegawai |
| GET | `/get_kota.php` | Mengambil data kota/provinsi |
| GET | `/get_pesawat.php` | Mengambil data pesawat |
| GET | `/get_harga.php` | Mengambil data harga |
| POST | `/add_harga.php` | Menambah data harga |

### Testing

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| GET | `/test_connection.php` | Test koneksi database |

## 💾 Database Schema

### Tabel Utama

- **sppd_master** - Data utama SPPD
- **sppd_pengikut** - Data pengikut perjalanan
- **sppd_biaya** - Data biaya perjalanan
- **master_employee** - Data pegawai
- **master_kota** - Data kota/provinsi
- **master_pesawat** - Data transportasi pesawat
- **master_harga** - Master data harga

## 🎨 UI/UX Features

- Material Design 3 implementation
- Custom animations dengan AnimationController
- Responsive layout untuk berbagai ukuran layar
- Custom painted widgets untuk visual elements
- Intuitive navigation dengan TickerProvider
- Form validation dan error handling
- Date picker untuk input tanggal
- Dropdown selection untuk master data

## 📱 Screenshots

### Halaman Utama SPPD
<img src="documantation picture/halaman utama.png" alt="Halaman Utama" width="300"/>

*Halaman utama menampilkan daftar semua SPPD dengan informasi ringkas*

### Detail Card SPPD
<img src="documantation picture/detail card sppd.png" alt="Detail Card SPPD" width="300"/>

*Detail lengkap informasi SPPD termasuk tanggal, tujuan, dan status*

### Halaman Data Pengikut SPPD
<img src="documantation picture/halaman data pengikut sppd.png" alt="Halaman Data Pengikut" width="300"/>

*Daftar pengikut perjalanan dinas dalam satu SPPD*

### Detail Data Pengikut SPPD
<img src="documantation picture/detail data pengikut sppd.png" alt="Detail Data Pengikut" width="300"/>

*Informasi lengkap pengikut termasuk nama, golongan, dan jabatan*

## 🔧 Konfigurasi

### Kode Transportasi

```dart
'Pesawat'  → 'C8001'
'Domestik' → 'D0001'
```

### Kode Organisasi

```dart
'SPPD Pegawai OB Tupoksi' → 'SPPD1'
'Otorita Batam' → 'JP1'
'Dalam Kota' → 'DKM11'
'Pusat Data dan Sistem Informasi' → 'PDSI'
```

### Status SPPD

```dart
'Complete'  → '0001'
'Menunggu'  → '0000'
```

## 🔐 Security Features

- Database connection dengan error handling
- Input sanitization pada backend
- Form validation pada frontend
- Prepared statements untuk SQL queries (recommended untuk implementasi production)

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2
  http: ^0.13.4              # HTTP client untuk API calls
  intl: ^0.17.0              # Internationalization & date formatting

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0      # Linting rules
```

## 🚧 Future Enhancements

- [ ] Implementasi authentication & authorization
- [ ] Push notification untuk status SPPD
- [ ] Export PDF untuk laporan SPPD
- [ ] Offline mode dengan local database
- [ ] Dark mode theme
- [ ] Multi-language support
- [ ] Dashboard analytics
- [ ] Approval workflow
- [ ] Digital signature
- [ ] Integration dengan sistem kepegawaian

## 🤝 Contributing

Kontribusi selalu diterima! Jika Anda ingin berkontribusi:

1. Fork repository ini
2. Buat branch fitur baru (`git checkout -b feature/AmazingFeature`)
3. Commit perubahan (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

## 📄 License

Project ini dibuat untuk keperluan pembelajaran dan portfolio.

## 👨‍💻 Developer

Dikembangkan menggunakan Flutter

---

## 📞 Contact & Support

Untuk pertanyaan atau dukungan terkait project ini, silakan buat issue di repository.

---

**Note**: Pastikan untuk mengupdate konfigurasi database dan API endpoint sesuai dengan environment Anda sebelum menjalankan aplikasi.

