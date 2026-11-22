# MyPortfolio Mobile

Aplikasi portofolio pribadi berbasis Flutter. Pada Tugas 7, aplikasi menampilkan identitas pemilik dan menu aksi untuk bagian Experience.

## Identitas

- **Nama:** Rheza Abdilla
- **NPM:** 2506612184
- **Kelas:** PBP F

## Struktur Kode

```text
lib/
├── main.dart
├── screens/
│   ├── menu.dart
│   ├── project_form.dart
│   └── education_form.dart
└── widgets/
    ├── left_drawer.dart
    └── project_card.dart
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