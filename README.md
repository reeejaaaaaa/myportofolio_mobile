# MyPortfolio Mobile

Aplikasi portofolio pribadi berbasis Flutter.

## Identitas

- **Nama:** Rheza Abdilla
- **NPM:** 2506612184
- **Kelas:** PBP F

## Setup Instructions

### Install Dependencies

```bash
flutter pub get
```

### JSON Code Generation

```bash
dart run build_runner build --delete-conflicting-outputs
```

Pada versi build_runner terbaru, perintah berikut juga dapat digunakan:

```bash
dart run build_runner build
```

### Menjalankan Aplikasi dengan Backend Lokal

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

### Menjalankan Aplikasi dengan Backend PWS

```bash
flutter run -d chrome --dart-define=API_BASE_URL=https://rheza-abdilla-myportofolio.pws.cs.ui.ac.id
```

### Testing

```bash
dart format lib test
flutter analyze lib test
flutter test
```

## Backend Repository

- [Django Repository](https://github.com/reeejaaaaaa/myportofolio)
- [Django Deployment (PWS)](https://rheza-abdilla-myportofolio.pws.cs.ui.ac.id)
- [Education REST API](https://rheza-abdilla-myportofolio.pws.cs.ui.ac.id/api/v1/educations/)

## API Endpoints

| Method | Endpoint | Authentication |
|--------|----------|----------------|
| GET | `/api/v1/educations/` | Public |
| GET | `/api/v1/educations/{id}/` | Public |
| POST | `/api/v1/educations/` | Token (Portfolio Owner) |
| POST | `/api/v1/auth/token/` | Username and Password |
| POST | `/api/v1/auth/logout/` | Token |

## Struktur Kode

```text
myportofolio_mobile/
├── .github/
│   └── workflows/
│       └── main.yaml
├── lib/
│   ├── main.dart
│   ├── config.dart
│   ├── models/
│   │   ├── project.dart
│   │   ├── project.g.dart
│   │   ├── education.dart
│   │   └── education.g.dart
│   ├── screens/
│   │   ├── menu.dart
│   │   ├── login_screen.dart
│   │   ├── project_form.dart
│   │   ├── project_list_screen.dart
│   │   ├── project_detail_screen.dart
│   │   ├── education_form.dart
│   │   ├── education_list_screen.dart
│   │   └── education_detail_screen.dart
│   ├── services/
│   │   ├── api_client.dart
│   │   └── auth_state.dart
│   └── widgets/
│       ├── auth_guard.dart
│       ├── left_drawer.dart
│       └── project_card.dart
├── test/
│   ├── api_client_test.dart
│   └── education_api_test.dart
├── .gitignore
├── analysis_options.yaml
├── pubspec.yaml
└── README.md
```

## Tugas 8

1. `Navigator.push()` digunakan untuk menambahkan halaman baru ke navigation stack tanpa menghapus halaman sebelumnya. Karena itu, pengguna masih dapat kembali ke halaman sebelumnya menggunakan tombol back. Pada aplikasi ini, `Navigator.push()` digunakan ketika membuka halaman Tambah Edukasi dari kartu aksi maupun drawer.

   `Navigator.pushReplacement()` digunakan untuk mengganti halaman yang sedang aktif dengan halaman baru. Halaman sebelumnya akan dihapus dari navigation stack sehingga tidak menjadi tujuan ketika tombol back ditekan. Pada aplikasi ini, opsi Home pada drawer menggunakan `Navigator.pushReplacement()` untuk membawa pengguna kembali ke halaman utama.

   `Navigator.pop()` digunakan untuk menutup halaman atau route yang sedang aktif dan kembali ke route sebelumnya. Selain itu, `Navigator.pop()` juga digunakan untuk menutup drawer sebelum melakukan navigasi, serta menutup `AlertDialog` ketika tombol OK ditekan.

2. `Scaffold`, `AppBar`, dan `Drawer` membantu menjaga struktur setiap halaman tetap konsisten. `Scaffold` menjadi kerangka utama halaman, `AppBar` menyediakan bagian header di atas, sedangkan `Drawer` menyediakan menu navigasi yang dapat digunakan kembali di beberapa halaman.

   Pada aplikasi ini, halaman utama, halaman Add Project, dan halaman Tambah Edukasi sama-sama menggunakan `Scaffold`. Komponen `LeftDrawer` juga digunakan kembali sehingga isi menu navigasi tidak perlu ditulis ulang pada setiap halaman.

   Salah satu contoh konsistensi warna tema adalah penggunaan `Theme.of(context).colorScheme.primary` pada `AppBar` halaman utama dan `AppBar` halaman Tambah Edukasi. Dengan mengambil warna dari tema aplikasi, tampilan antarhalaman menjadi lebih seragam dan perubahan warna tema dapat diterapkan dengan lebih mudah.

3. Tata letak formulir dibuat secara vertikal menggunakan `Column` karena setiap input lebih mudah dibaca dan diisi jika disusun dari atas ke bawah. `Padding` digunakan untuk memberi ruang di tepi halaman agar form tidak menempel pada sisi layar, sedangkan `SizedBox` digunakan untuk memberi jarak antarinput agar tampilannya lebih rapi dan mudah digunakan.

   Form juga dibungkus dengan `SingleChildScrollView` agar seluruh input dan tombol Simpan tetap dapat dijangkau saat ruang layar terbatas, misalnya ketika aplikasi dibuka pada layar ponsel atau ketika keyboard sedang tampil. Dengan demikian, pengguna masih dapat menggulir halaman ke bagian bawah tanpa ada field atau tombol yang terpotong.

4. `GlobalKey<FormState>` digunakan untuk mengakses state dari widget `Form`. Melalui key tersebut, aplikasi dapat memanggil `validate()` ketika tombol Simpan ditekan. `validate()` kemudian menjalankan seluruh fungsi `validator` pada setiap field di dalam form. Jika semua validator mengembalikan `null`, data dianggap valid dan dialog ringkasan akan ditampilkan.

   Pada aplikasi ini, salah satu contoh input yang ditolak adalah nama institusi yang kosong atau hanya berisi spasi. Hal tersebut diperiksa menggunakan `value.trim().isEmpty`. Selain itu, tanggal selesai juga ditolak jika lebih awal daripada tanggal mulai.

   Pemilihan jenis input atau keyboard yang sesuai hanya membantu pengguna memasukkan data dengan lebih nyaman, tetapi tidak menjamin data tersebut benar. Karena itu, validasi tetap diperlukan untuk memastikan isi form sesuai aturan sebelum diproses.

## AI Disclosure 

Saya menggunakan ChatGPT sebagai alat bantu untuk memahami instruksi Tugas 8, merencanakan struktur halaman formulir baru, memahami navigasi Flutter, serta melakukan pengecekan terhadap implementasi yang saya kerjakan.

### Bantuan AI mencakup:

- Penjelasan checklist Tugas 8 dan fitur yang perlu ditambahkan.
- Saran untuk membuat halaman formulir Edukasi sebagai halaman baru.
- Panduan pembuatan form menggunakan `StatefulWidget`, `Form`, dan `GlobalKey<FormState>`.
- Penjelasan penggunaan `TextFormField`, `showDatePicker()`, dan validasi input.
- Panduan penggunaan `Navigator.push()`, `Navigator.pushReplacement()`, dan `Navigator.pop()`.
- Panduan penambahan kartu Tambah Edukasi pada halaman utama dan opsi Add Education pada drawer.

Saya tetap melakukan perubahan kode secara manual satu per satu pada proyek, menjalankan aplikasi di Chrome, dan menguji langsung setiap fitur yang telah ditambahkan.

### Ringkasan Proses Prompting

1. Memberikan spesifikasi lengkap Tugas 8 dan meminta bantuan untuk menentukan bagian kode yang perlu ditambahkan.
2. Meminta panduan secara bertahap agar setiap perubahan kode dapat saya tulis dan pahami sendiri.
3. Meminta bantuan membuat halaman form Edukasi beserta input institusi, jurusan, tanggal mulai, tanggal selesai, dan deskripsi.
4. Meminta penjelasan cara menghubungkan halaman tersebut dengan kartu pada halaman utama dan drawer.

### Evaluasi dan Keterbatasan

Kode dan saran dari AI tetap perlu diperiksa dan disesuaikan dengan kondisi proyek. Saya tidak langsung menyalin seluruh implementasi sekaligus, tetapi menerapkannya secara bertahap agar dapat memahami fungsi setiap bagian kode.

Pengujian akhir tetap dilakukan secara manual dengan menjalankan aplikasi di Chrome. Saya menguji navigasi dari kartu dan drawer, validasi input kosong, validasi urutan tanggal, dialog ringkasan, serta tombol kembali. Saya juga menjalankan `flutter analyze` untuk memastikan tidak terdapat masalah pada kode sebelum melakukan commit dan push ke GitHub.


### Assignment 9

### Assignment 9

1. `@JsonSerializable(fieldRename: FieldRename.snake)` digunakan untuk mengubah penamaan atribut Dart dari camelCase menjadi snake_case secara otomatis agar sesuai dengan JSON pada Django REST Framework. Sementara itu, `@JsonKey(includeToJson: false)` digunakan agar ID tidak ikut dikirim karena ID dibuat secara otomatis oleh backend.

   Contoh bug yang dapat dicegah pada model Education adalah kesalahan pengiriman key `entryYear` yang seharusnya `entry_year`. Penggunaan JSON Serialization mengurangi kesalahan penulisan dan membuat kode lebih terstruktur dibandingkan membuat Map secara manual pada widget.

2. `Future` diinisialisasi di dalam `initState()` agar request API tidak dijalankan berulang kali setiap widget mengalami rebuild. Pada `EducationListScreen`, Future disimpan dalam `_educationFuture` dan diperbarui ketika pengguna melakukan refresh atau menekan tombol Retry.

   `ApiException` digunakan agar aplikasi dapat mengetahui status code dan pesan error dari backend. Jika hanya mengembalikan `null`, aplikasi akan kesulitan membedakan antara data kosong dan request yang gagal. Contohnya, HTTP 401 dapat ditangani dengan menghapus token dan meminta pengguna login kembali.

3. `SessionAuthentication` menggunakan session dan cookie untuk mengenali pengguna, sedangkan `TokenAuthentication` menggunakan token yang dikirim melalui header `Authorization: Token <key>`.

   Aplikasi Flutter menggunakan `TokenAuthentication` karena tidak perlu bergantung pada session cookie browser. Token disimpan pada `AuthState` dan digunakan ketika melakukan POST request. Sementara itu, `SessionAuthentication` tetap diaktifkan agar autentikasi berbasis session pada aplikasi web Django tetap dapat digunakan.

4. Job `build` menggunakan `very_good_workflows` untuk melakukan instalasi dependencies, code generation, pemeriksaan format kode, static analysis, unit testing, dan pemeriksaan test coverage.

   Job `build_apk` dijalankan setelah job `build` berhasil untuk menghasilkan APK release yang kemudian diunggah sebagai artifact `app-release-apk`.

   File `*.g.dart` dimasukkan ke dalam `.gitignore` karena merupakan file hasil code generation yang dapat dibuat kembali secara otomatis. CI tetap dapat menggunakannya karena `build_runner` dijalankan sebelum proses analysis, testing, dan build APK.

   ## AI Disclosure - Assignment 9

Saya menggunakan ChatGPT sebagai alat bantu untuk memahami instruksi Tugas 9, merencanakan integrasi antara aplikasi Flutter dengan Django REST Framework, membantu pembuatan kode, serta melakukan pengecekan terhadap implementasi yang saya kerjakan.

### Bantuan AI mencakup:

- Penjelasan checklist Tugas 9 dan fitur yang perlu ditambahkan.
- Saran untuk mengembangkan bagian Education sebagai fitur yang diintegrasikan dengan backend Django.
- Analisis struktur kode pada repository Django dan Flutter.
- Panduan dan pembuatan kode `EducationSerializer`, API View, dan endpoint Education pada Django.
- Panduan pembuatan model Education menggunakan `JsonSerializable` dan `build_runner`.
- Bantuan pembuatan method GET dan POST pada `ApiClient`.
- Panduan pembuatan halaman daftar dan detail edukasi menggunakan `FutureBuilder` dan `RefreshIndicator`.
- Bantuan melakukan refactor pada formulir edukasi agar dapat mengirimkan data ke backend.
- Penjelasan penggunaan `TokenAuthentication`, `AuthState`, dan `ensureLoggedIn()`.
- Panduan penanganan HTTP 401 dan pengujian token autentikasi.
- Panduan integrasi halaman Education dengan kartu pada halaman utama dan drawer.
- Bantuan mengidentifikasi penyebab kegagalan GitHub Actions.
- Bantuan pembuatan unit test menggunakan `MockClient`.

Saya tetap melakukan perubahan kode secara manual satu per satu pada proyek, menjalankan backend Django dan aplikasi Flutter di Chrome, serta melakukan pengujian langsung terhadap fitur yang telah ditambahkan.

### Ringkasan Proses Prompting

1. Memberikan spesifikasi lengkap Tugas 9 serta tautan repository Django dan Flutter untuk menentukan bagian portofolio yang dapat dikembangkan.
2. Meminta saran untuk mengintegrasikan bagian Education.
3. Meminta panduan secara bertahap, dimulai dari pembuatan endpoint Django, model Education, API Client, halaman daftar, halaman detail, hingga formulir edukasi.
4. Memberikan hasil terminal dan screenshot ketika mengalami kendala pada proses code generation, menjalankan server Django, dan GitHub Actions.
5. Meminta bantuan membuat unit test menggunakan `MockClient` untuk menguji integrasi API tanpa harus menjalankan backend Django.

### Evaluasi dan Keterbatasan

Kode dan saran dari AI tetap perlu diperiksa dan disesuaikan dengan kondisi proyek. Saya tidak langsung menyalin seluruh implementasi sekaligus, tetapi menerapkannya secara bertahap agar dapat memahami fungsi setiap bagian kode.

Salah satu hal yang perlu disesuaikan adalah struktur formulir Education dari Tugas 8. Formulir sebelumnya menggunakan jurusan, deskripsi, tanggal mulai, dan tanggal selesai, sedangkan model Education pada Django menggunakan jenjang pendidikan, tahun masuk, tahun lulus, GPA, dan beberapa atribut lainnya. Oleh karena itu, formulir perlu disesuaikan dengan model backend agar data dapat dikirim dengan benar.

Selain itu, GitHub Actions sebelumnya mengalami kegagalan karena folder `test` tidak tersedia, sedangkan workflow melakukan static analysis terhadap folder `lib` dan `test`. Permasalahan tersebut ditangani dengan membuat folder pengujian dan menambahkan unit test yang menguji perilaku `ApiClient`.

Saya juga melakukan pengujian secara langsung terhadap penanganan HTTP 401 dengan menghapus token pengguna melalui Django Shell ketika aplikasi Flutter masih berjalan. Backend berhasil menolak POST request dengan status 401 dan aplikasi meminta pengguna untuk melakukan login kembali.

Penggunaan AI membantu mempercepat proses pengembangan dan debugging, tetapi penerapan perubahan, pemeriksaan hasil, pengujian aplikasi, serta proses commit dan push tetap dilakukan oleh saya.