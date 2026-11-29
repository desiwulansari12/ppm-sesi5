
# NusaEvent Hub – Laporan Praktikum PPM Sesi 5

## Implementasi Aplikasi Mobile Berbasis Flutter

---

## Identitas Mahasiswa

| Keterangan | Data |
|---|---|
| Nama | Desi Wulan Sari |
| NIM | 20240040215 |
| Program Studi | Teknik Informatika |
| Kelas | TI24D |
| Mata Kuliah | Pemrograman Perangkat Mobile |

---

## 1. Pendahuluan

### 1.1 Latar Belakang

Perkembangan teknologi perangkat mobile telah memberikan kemudahan dalam mengakses informasi dan menjalankan berbagai aktivitas secara digital. Pemanfaatan aplikasi mobile dalam penyelenggaraan kegiatan seminar dapat membantu pengguna memperoleh informasi acara, mengetahui lokasi kegiatan, melakukan pendaftaran, serta mengelola tiket secara lebih praktis.

Pada praktikum ini dilakukan pengembangan aplikasi **NusaEvent Hub** menggunakan Flutter. Aplikasi dirancang untuk mengintegrasikan informasi seminar, galeri dan denah lokasi, formulir pendaftaran, serta pengelolaan tiket dalam satu aplikasi mobile. Pengembangan ini juga menjadi sarana untuk menerapkan konsep widget, navigasi, pengelolaan state, validasi input, dan pengujian aplikasi.

### 1.2 Tujuan Praktikum

Praktikum ini bertujuan untuk:

1. Menerapkan konsep dasar pengembangan aplikasi mobile menggunakan Flutter.
2. Membuat antarmuka aplikasi dengan komposisi widget.
3. Mengimplementasikan navigasi antarhalaman dan tab.
4. Menerapkan formulir pendaftaran beserta validasi input.
5. Mengelola data tiket dan proses pembatalan tiket.
6. Memahami struktur widget melalui penggunaan Flutter Inspector.
7. Melakukan pengujian terhadap fitur aplikasi pada perangkat Android.

---

## 2. Deskripsi Aplikasi

### 2.1 Gambaran Umum

NusaEvent Hub merupakan aplikasi mobile yang dikembangkan untuk membantu pengguna dalam melihat informasi seminar, menelusuri galeri dan denah lokasi, melakukan pendaftaran kegiatan, serta melihat dan membatalkan tiket yang telah dibuat.

Aplikasi menggunakan navigasi berbasis tab yang terdiri dari halaman Seminar, Galeri & Denah, dan Tiket Saya. Susunan tersebut dirancang agar pengguna dapat mengakses fitur utama dengan mudah melalui satu antarmuka.

### 2.2 Fitur Aplikasi

Fitur yang terdapat pada aplikasi NusaEvent Hub meliputi:

- **Daftar Seminar:** Menampilkan informasi kegiatan seminar yang tersedia.
- **Filter Kategori:** Memungkinkan pengguna menyaring daftar seminar berdasarkan kategori.
- **Galeri:** Menampilkan gambar atau informasi visual mengenai lokasi kegiatan.
- **Denah Lokasi:** Memberikan gambaran tata letak area kegiatan.
- **Formulir Pendaftaran:** Digunakan untuk memasukkan data peserta yang ingin mendaftar.
- **Validasi Formulir:** Memeriksa kelengkapan data sebelum pendaftaran diproses.
- **Tiket Saya:** Menampilkan tiket yang telah berhasil dibuat.
- **Pembatalan Tiket:** Menyediakan dialog konfirmasi sebelum tiket dibatalkan.

---

## 3. Implementasi dan Penjelasan Kode Program

### 3.1 File `main.dart`

File `main.dart` merupakan titik awal dalam menjalankan aplikasi Flutter. Pada file ini dilakukan penginisialisasian aplikasi serta pengaturan komponen `MaterialApp`, yang meliputi judul aplikasi, tema, pengaturan debug, dan penentuan halaman awal.

Pemanggilan `MainShell` sebagai halaman awal berfungsi menghubungkan konfigurasi utama aplikasi dengan kerangka navigasi yang telah dibuat. Dengan demikian, ketika aplikasi dijalankan, pengguna akan diarahkan ke struktur halaman utama NusaEvent Hub.

### 3.2 File `main_shell.dart`

`MainShell` berfungsi sebagai kerangka utama yang mengatur navigasi antarhalaman dan pengelolaan tiket selama aplikasi berjalan. Komponen ini menggunakan `StatefulWidget` karena terdapat data yang dapat berubah, seperti tab yang aktif dan jumlah tiket yang dimiliki pengguna.

Pada bagian ini, pengelolaan state digunakan untuk memperbarui tampilan ketika pengguna berpindah tab, membuat tiket baru, maupun melakukan pembatalan tiket.

### 3.3 Penggunaan `BottomNavigationBar`

`BottomNavigationBar` digunakan sebagai navigasi utama aplikasi yang menyediakan tiga pilihan halaman, yaitu Seminar, Galeri & Denah, dan Tiket Saya.

Pengguna dapat berpindah halaman dengan memilih item navigasi yang tersedia. Perubahan indeks navigasi dilakukan melalui pembaruan state sehingga halaman yang dipilih dapat ditampilkan sesuai dengan interaksi pengguna.

### 3.4 Penggunaan `IndexedStack`

`IndexedStack` digunakan untuk menempatkan beberapa halaman dalam satu struktur widget dan menampilkan halaman berdasarkan indeks yang aktif.

Penggunaan komponen ini memungkinkan halaman tetap berada dalam struktur aplikasi ketika pengguna berpindah tab. Pendekatan tersebut membantu mempertahankan keadaan halaman tertentu sehingga navigasi dapat berlangsung lebih konsisten.

### 3.5 Halaman Daftar Seminar dan Filter Kategori

Halaman Seminar menampilkan informasi kegiatan yang tersedia di dalam aplikasi. Informasi tersebut digunakan sebagai referensi bagi pengguna dalam menentukan seminar yang ingin diikuti.

Fitur filter kategori diterapkan untuk membantu pengguna membatasi daftar seminar berdasarkan kategori yang dipilih. Dengan adanya fitur ini, pencarian kegiatan dapat dilakukan secara lebih terarah sesuai dengan minat pengguna.

### 3.6 Halaman Galeri dan Denah

Halaman Galeri & Denah menyediakan informasi visual mengenai lokasi atau venue kegiatan. Galeri digunakan untuk memberikan gambaran visual mengenai tempat acara, sedangkan denah berfungsi membantu pengguna memahami tata letak lokasi kegiatan.

Kedua informasi tersebut ditempatkan dalam satu halaman agar pengguna dapat mengakses informasi venue dengan lebih mudah tanpa harus berpindah ke halaman yang berbeda.

### 3.7 Formulir Pendaftaran dan Validasi

Formulir pendaftaran digunakan untuk memasukkan data peserta yang ingin mengikuti seminar. Data yang dimasukkan akan diperiksa melalui mekanisme validasi sebelum diproses lebih lanjut.

Validasi bertujuan untuk memastikan bahwa input yang diwajibkan telah diisi sesuai ketentuan. Apabila terdapat data yang belum lengkap, aplikasi memberikan pesan validasi agar pengguna dapat memperbaiki input tersebut.

Setelah data memenuhi ketentuan, proses pendaftaran dapat dilanjutkan dan menghasilkan data tiket yang akan ditampilkan pada halaman Tiket Saya.

### 3.8 Pengelolaan dan Pembatalan Tiket

Tiket yang berhasil dibuat melalui formulir pendaftaran akan diteruskan ke kerangka utama aplikasi dan ditambahkan ke daftar tiket. Data tersebut kemudian ditampilkan pada halaman Tiket Saya.

Fitur pembatalan tiket dilengkapi dengan dialog konfirmasi. Dialog ini berfungsi memberikan kesempatan kepada pengguna untuk memastikan tindakan pembatalan sebelum tiket dihapus dari daftar. Apabila pembatalan dikonfirmasi, data tiket diperbarui melalui pengelolaan state aplikasi.

---

## 4. Analisis Layout dan Interaksi

### 4.1 Penggunaan `Scaffold`

`Scaffold` digunakan sebagai struktur dasar halaman dalam aplikasi Flutter. Komponen ini membantu mengatur susunan antarmuka, termasuk area konten utama dan navigasi bawah.

Penggunaan Scaffold membuat struktur halaman lebih terorganisasi dan mendukung penerapan komponen Material Design dalam aplikasi.

### 4.2 Komposisi Widget

Flutter menggunakan widget sebagai elemen utama dalam membangun antarmuka. Berbagai widget dapat dikombinasikan untuk membentuk tampilan yang lebih kompleks sesuai kebutuhan aplikasi.

Pemisahan komponen tampilan ke dalam widget dan file yang terorganisasi membantu meningkatkan keterbacaan kode, memudahkan pemeliharaan, serta mendukung pengembangan fitur selanjutnya.

### 4.3 Pengelolaan State

Pengelolaan state diterapkan pada komponen yang membutuhkan perubahan data atau tampilan, seperti indeks tab aktif dan daftar tiket.

Penggunaan `StatefulWidget` memungkinkan aplikasi mengelola perubahan tersebut. Ketika data diperbarui melalui `setState`, Flutter akan membangun ulang bagian UI yang berkaitan dengan perubahan state sehingga tampilan menyesuaikan kondisi terbaru.

### 4.4 Alur Interaksi Pengguna

Alur interaksi pada NusaEvent Hub dimulai ketika pengguna menelusuri daftar seminar dan memilih kategori kegiatan. Setelah menemukan seminar yang sesuai, pengguna dapat membuka formulir pendaftaran dan memasukkan data yang diperlukan.

Data yang telah memenuhi validasi kemudian diproses sehingga menghasilkan tiket. Tiket dapat dilihat melalui halaman Tiket Saya. Apabila pengguna ingin membatalkan pendaftaran, aplikasi menampilkan dialog konfirmasi sebelum proses pembatalan dilakukan.

Alur tersebut menunjukkan keterkaitan antara antarmuka, navigasi, input data, validasi, dan pengelolaan state dalam aplikasi mobile.

---

## 5. Pengujian Aplikasi

Pengujian dilakukan melalui penggunaan langsung aplikasi pada perangkat Android. Setiap fitur diperiksa berdasarkan skenario penggunaan untuk mengetahui apakah fungsi yang tersedia berjalan sesuai dengan tujuan pengembangannya.

### 5.1 Tabel Pengujian Fungsional

| No. | Fitur | Skenario Pengujian | Hasil Pengujian |
|---|---|---|---|
| 1 | Daftar Seminar | Membuka halaman Seminar dan memeriksa daftar kegiatan | Sesuaikan dengan hasil aktual |
| 2 | Filter Kategori | Memilih kategori dan memeriksa hasil penyaringan | Sesuaikan dengan hasil aktual |
| 3 | Galeri | Membuka halaman Galeri & Denah dan memeriksa galeri | Sesuaikan dengan hasil aktual |
| 4 | Denah | Menampilkan bagian denah lokasi kegiatan | Sesuaikan dengan hasil aktual |
| 5 | Validasi Formulir | Mengirim formulir tanpa melengkapi input wajib | Sesuaikan dengan hasil aktual |
| 6 | Pendaftaran | Mengisi formulir dan mengirim pendaftaran | Sesuaikan dengan hasil aktual |
| 7 | Tiket Saya | Memeriksa tiket yang berhasil dibuat | Sesuaikan dengan hasil aktual |
| 8 | Dialog Pembatalan | Menekan tombol pembatalan dan memeriksa dialog | Sesuaikan dengan hasil aktual |
| 9 | Pembatalan Tiket | Mengonfirmasi pembatalan dan memeriksa daftar tiket | Sesuaikan dengan hasil aktual |
| 10 | Flutter Inspector | Memeriksa widget tree aplikasi pada sesi debug | Sesuaikan dengan hasil aktual |

### 5.2 Pemeriksaan Statis

Pemeriksaan kode dilakukan menggunakan perintah `flutter analyze` pada terminal. Berdasarkan hasil pemeriksaan terakhir yang dilaporkan, analyzer menunjukkan **No issues found**.

Hasil tersebut menunjukkan bahwa pada saat pemeriksaan dilakukan, tidak ditemukan issue statis oleh Flutter Analyzer. Pemeriksaan statis ini menjadi salah satu langkah untuk memastikan kode telah diperiksa, tetapi tidak menggantikan pengujian fungsi aplikasi secara langsung.

---

## 6. Penggunaan Flutter Inspector

Flutter Inspector merupakan perangkat bantu pengembangan yang digunakan untuk memeriksa struktur widget dan informasi layout pada aplikasi Flutter yang berjalan dalam mode debug.

Inspector dapat digunakan untuk menelusuri hierarki widget, mengamati komponen penyusun antarmuka, serta membantu proses analisis apabila terdapat masalah pada tampilan aplikasi.

Dalam praktikum ini, penggunaan Flutter Inspector membantu memahami hubungan antarwidget yang membentuk antarmuka NusaEvent Hub. Pemeriksaan widget tree juga dapat digunakan sebagai pendukung proses debugging dan evaluasi layout.

---

## 7. Kesimpulan

Praktikum pengembangan NusaEvent Hub memberikan pengalaman dalam menerapkan konsep pengembangan aplikasi mobile menggunakan Flutter. Implementasi dilakukan melalui penyusunan widget, navigasi antarhalaman, pengelolaan state, formulir dan validasi input, serta pengelolaan tiket.

Aplikasi dirancang untuk mengintegrasikan fitur daftar seminar, filter kategori, galeri dan denah, pendaftaran, serta pengelolaan tiket dalam satu antarmuka. Penggunaan `Scaffold`, `BottomNavigationBar`, `IndexedStack`, dan `StatefulWidget` mendukung penyusunan layout serta interaksi pengguna.

Pemeriksaan menggunakan `flutter analyze` pada tahap terakhir yang dilaporkan tidak menemukan issue statis. Dokumentasi hasil pengujian pada perangkat Android dan penggunaan Flutter Inspector selanjutnya menjadi bukti pendukung untuk mengevaluasi implementasi fitur dan struktur antarmuka aplikasi.

---

## 8. Dokumentasi Screenshot Aplikasi


### 8.1 Daftar Seminar

![Daftar Seminar](screenshots/1-daftarseminar.jpg)

### 8.2 Filter Kategori

![Filter Kategori](screenshots/2-kategori.jpg)

### 8.3 Galeri

![Galeri](screenshots/3-galeri.jpg)

### 8.4 Denah Lokasi

![Denah](screenshots/4-denah.jpg)

### 8.5 Validasi Formulir

![Validasi Formulir](screenshots/5-validasiform.jpg)

### 8.6 Pendaftaran Berhasil dan Tiket

![Tiket Berhasil](screenshots/7-pendaftaranberhasil.jpg)

### 8.7 Dialog Konfirmasi Pembatalan Tiket

![Dialog Pembatalan](screenshots/9-pembatalantiket.jpg)

### 8.8 Flutter Inspector


---

## 9. Struktur Dokumentasi Project

```text
tugas_sesi_5/
├── lib/
├── screenshots/
│   ├── 01_daftar_seminar.png
│   ├── 02_filter_kategori.png
│   ├── 03_galeri.png
│   ├── 04_denah.png
│   ├── 05_validasi_form.png
│   ├── 06_tiket_berhasil.png
│   ├── 07_dialog_batal_tiket.png
│   └── 08_flutter_inspector.png
├── README.md
├── pubspec.yaml
└── ...
```

Struktur tersebut merupakan susunan dokumentasi yang disarankan. Penempatannya dapat disesuaikan dengan struktur repository project yang digunakan.
