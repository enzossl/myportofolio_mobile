# MyPortfolio Mobile

MyPortfolio Mobile adalah aplikasi portofolio pribadi berbasis Flutter yang
dikembangkan untuk mata kuliah Pemrograman Berbasis Platform. Aplikasi ini
menampilkan identitas pemilik portofolio, menu aksi, dan informasi singkat
melalui dialog About Me.

## Identitas

- Nama: Enzo Susilo
- NPM: 2506584382
- Kelas: PBP B

## Fitur

### Fitur pada Tugas 7

- Tiga kartu identitas: NPM, Name, dan Class.
- Tiga tombol aksi: Lihat Proyek, Tambah Proyek, dan Logout.
- Warna berbeda pada setiap tombol aksi.
- SnackBar dengan pesan sesuai nama tombol yang ditekan.
- Dialog About Me yang dapat dibuka melalui ikon informasi pada AppBar.
- Pembagian lebar kartu identitas menggunakan Expanded.

Pada tahap Tugas 7, ketiga tombol aksi memberikan umpan balik berupa
SnackBar. Navigasi daftar proyek, formulir tambah proyek, dan autentikasi
belum diimplementasikan.

### Perkembangan Tutorial 09 dan Tugas 8

- Form Tambah Proyek dari Tutorial 09.
- Penambahan kartu Tambah Pengalaman sehingga terdapat empat kartu aksi.
- Form Pengalaman dengan nama, deskripsi, kategori, dan URL gambar opsional.
- Validasi input wajib, batas panjang, kategori, dan format URL gambar.
- Dialog ringkasan setelah seluruh input form Pengalaman valid.
- Pratinjau pengalaman yang mengikuti perubahan input secara langsung.
- Drawer bersama dengan opsi Home, Add Project, dan Add Experience.
- Halaman utama yang dapat digulir dengan susunan kartu dua kolom.

Pada tahap Tugas 8, tombol Simpan pada form Pengalaman menjalankan
validasi dan menampilkan dialog ringkasan. Data belum dikirim ke backend
atau disimpan secara permanen. Lihat Proyek dan Logout masih memberikan
umpan balik berupa SnackBar.

## Kebutuhan Pengembangan

- Flutter SDK dengan Dart yang memenuhi batas versi pada pubspec.yaml:
  `>=3.13.7 <4.0.0`.
- Git.
- Chrome untuk menjalankan aplikasi menggunakan target web.

Proyek juga memiliki konfigurasi platform lainnya. Menjalankan aplikasi
pada platform tersebut memerlukan perangkat dan toolchain yang sesuai.

## Cara Menjalankan

1. Clone repositori dan masuk ke folder proyek:

   ```bash
   git clone https://github.com/enzossl/myportofolio_mobile.git
   cd myportofolio_mobile
   ```

2. Ambil dependency:

   ```bash
   flutter pub get
   ```

3. Jalankan aplikasi di Chrome:

   ```bash
   flutter run -d chrome
   ```

Untuk melihat target perangkat yang tersedia:

```bash
flutter devices
```

Untuk melakukan analisis statis:

```bash
flutter analyze
```

## Struktur Proyek

| Berkas | Tanggung jawab |
|---|---|
| `lib/main.dart` | Titik masuk aplikasi serta konfigurasi MaterialApp dan tema. |
| `lib/screens/menu.dart` | Halaman utama, InfoCard, data ItemHomepage, dan dialog About Me. |
| `lib/screens/project_form.dart` | Form Tambah Proyek dari Tutorial 09. |
| `lib/screens/experience_form.dart` | Form Pengalaman, validasi, dialog ringkasan, dan pratinjau langsung. |
| `lib/widgets/project_card.dart` | Kartu aksi, SnackBar, dan navigasi dari kartu. |
| `lib/widgets/left_drawer.dart` | Komponen drawer bersama untuk navigasi antarhalaman. |
| `test/widget_test.dart` | Uji widget untuk profil, tombol aksi lama, navigasi form Proyek, dan dialog About Me. |
| `pubspec.yaml` | Konfigurasi SDK dan dependency proyek. |
| `analysis_options.yaml` | Konfigurasi analisis statis dan aturan lint. |

## Progres Mingguan

| Tahap | Perubahan |
|---|---|
| Tutorial 08 | Inisialisasi proyek Flutter, pemisahan main.dart dan menu.dart, penggunaan StatelessWidget, serta pembuatan InfoCard dan ItemCard. |
| Tugas 7 | Penambahan atribut warna pada ItemHomepage dan penerapan warna berbeda untuk setiap tombol. |
| Tugas 7 | Perapian format dan komentar kode, pembagian ruang kartu identitas menggunakan Expanded, serta perataan isi kartu. |
| Tugas 7 | Penambahan dialog About Me melalui tombol informasi pada AppBar. |
| Tutorial 09 | Membuat form Proyek, navigasi antarhalaman, serta memisahkan halaman dan komponen ke folder screens dan widgets. |
| Tugas 8 | Membuat form Pengalaman berdasarkan field Experience pada portofolio web, lengkap dengan validasi dan dialog ringkasan. |
| Tugas 8 | Menambahkan kartu Tambah Pengalaman dan opsi Add Experience pada drawer bersama. |
| Tugas 8 | Mengubah halaman utama menjadi dapat digulir dan menyusun empat kartu dalam dua kolom. |
| Tugas 8 | Menambahkan pratinjau pengalaman yang mengikuti perubahan isian secara langsung. |

Commit yang menunjukkan perkembangan tersebut:

Commit perkembangan Tutorial 08 dan Tugas 7:
- `6e880a7`: Tutorial 08: Basic Flutter.
- `ecbbd56`: Membedakan warna setiap tombol aksi portofolio.
- `c24a8bb`: Merapikan format dan dokumentasi komponen portofolio.
- `60a113e`: Menyesuaikan tata letak kartu dan memperjelas komentar kode.
- `c73bbf7`: Menambahkan dialog tentang saya pada halaman utama.

Commit perkembangan Tutorial 09 dan Tugas 8:

- `5e93592`: Menyelesaikan Tutorial 09, termasuk form Proyek,
  navigasi, dan pemisahan struktur folder.
- `6e99516`: Menambahkan form Pengalaman beserta validasi
  dan dialog ringkasan.
- `c4b893f`: Menghubungkan form Pengalaman melalui kartu utama
  dan drawer.
- `381e3a5`: Memusatkan judul halaman form Pengalaman.
- `2789215`: Menambahkan pratinjau pengalaman secara langsung.
- `b72e888`: Merapikan format kode form Proyek.

### Tugas 7

1. **Jelaskan apa yang dimaksud dengan widget tree pada Flutter dan bagaimana hubungan induk-anak (parent-child) bekerja antar-widget!**

   Widget tree adalah susunan hierarkis widget yang membentuk antarmuka
   aplikasi Flutter. Sebuah widget dapat menyusun widget lain sebagai
   anak melalui properti seperti child, children, atau properti khusus
   seperti body.

   Pada proyek ini, MyApp membangun MaterialApp dengan MyHomePage
   sebagai halaman utama. MyHomePage membangun Scaffold yang memiliki
   AppBar dan body. Di dalam body terdapat Row yang menampung tiga
   Expanded, masing-masing berisi InfoCard.

   Hubungan induk–anak memungkinkan antarmuka disusun dari komponen
   kecil. Dalam proses tata letak, induk memberikan batasan ukuran
   kepada anak, kemudian anak menentukan ukurannya sesuai batasan
   tersebut dan induk menempatkannya.

2. **Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya masing-masing!**

   Berikut widget yang ditulis secara langsung dalam kode aplikasi:

   | Widget | Fungsi |
   |---|---|
   | MyApp | Widget akar buatan sendiri yang membangun konfigurasi aplikasi. |
   | MyHomePage | Menyusun halaman utama portofolio. |
   | InfoCard | Komponen kartu untuk menampilkan judul dan isi identitas. |
   | ItemCard | Komponen tombol aksi berdasarkan data ItemHomepage. |
   | MaterialApp | Mengatur aplikasi Material, tema, dan halaman utama. |
   | Scaffold | Menyediakan struktur dasar halaman berupa AppBar dan body. |
   | AppBar | Menampilkan judul aplikasi dan tombol informasi. |
   | Text | Menampilkan tulisan. |
   | Padding | Memberikan ruang di sekeliling widget anak. |
   | Column | Menyusun widget anak secara vertikal. |
   | Row | Menyusun widget anak secara horizontal. |
   | Expanded | Membagi ruang yang tersedia pada Row untuk kartu identitas. |
   | SizedBox | Memberikan jarak antarbagian antarmuka. |
   | Center | Menempatkan widget anak di tengah ruang yang tersedia. |
   | GridView.count | Menyusun tombol aksi dalam kisi dengan jumlah kolom tertentu. |
   | Card | Menampilkan permukaan kartu identitas dengan elevasi. |
   | Container | Membungkus konten dan memberikan padding. |
   | Material | Menyediakan permukaan berwarna dan mendukung efek tinta tombol. |
   | InkWell | Menangani ketukan pengguna dan memberikan efek tinta. |
   | Icon | Menampilkan ikon tombol. |
   | SnackBar | Menampilkan pesan sementara setelah tombol aksi ditekan. |
   | IconButton | Menampilkan tombol ikon untuk membuka dialog About Me. |
   | AlertDialog | Menampilkan informasi About Me dalam dialog. |
   | TextButton | Menyediakan tombol Tutup pada dialog. |

   ItemHomepage merupakan model data, bukan widget. ThemeData,
   ColorScheme, dan TextStyle merupakan objek konfigurasi.
   showDialog adalah fungsi untuk membuka dialog.

3. **Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini umumnya digunakan sebagai root widget pada aplikasi Flutter!**

   MaterialApp menyediakan konfigurasi umum untuk aplikasi berbasis
   Material Design, termasuk tema, halaman awal, dan navigasi.
   Menempatkannya dekat akar membuat konfigurasi tersebut tersedia
   bagi widget turunannya.

   Pada proyek ini, title mengatur judul aplikasi, theme mengatur
   tema warna, dan home menentukan MyHomePage sebagai halaman utama.
   Secara struktur, widget akar buatan saya adalah MyApp, yang
   mengembalikan MaterialApp dari metode build.

4. **Jelaskan perbedaan antara StatelessWidget dan StatefulWidget! Kapan kita sebaiknya memilih StatelessWidget dan kapan harus menggunakan StatefulWidget?**

   StatelessWidget tidak memiliki objek State untuk mengelola
   perubahan keadaan internal. Tampilan ditentukan oleh konfigurasi
   widget dan konteksnya. Widget ini cocok untuk komponen seperti
   kartu identitas dan tombol yang tidak mengelola state sendiri.

   StatelessWidget tetap dapat dibangun ulang ketika konfigurasi
   dari induknya atau dependensi yang digunakannya berubah.

   StatefulWidget memiliki objek State terpisah untuk mengelola
   keadaan yang dapat berubah selama widget digunakan. Contohnya
   penghitung atau formulir dengan pilihan yang berubah.
   Pemanggilan setState memberi tahu Flutter bahwa perubahan
   tersebut perlu ditampilkan melalui proses build berikutnya.

   MyHomePage menggunakan StatelessWidget karena halaman ini tidak
   mengelola perubahan state internal. SnackBar dan dialog dapat
   ditampilkan tanpa mengubah MyHomePage menjadi StatefulWidget.

5. **Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di dalam metode build?**

   BuildContext mewakili lokasi sebuah widget dalam widget tree.
   Konteks memungkinkan kode menemukan konfigurasi atau layanan
   dari ancestor yang sesuai.

   Parameter context pada build digunakan, misalnya, oleh
   Theme.of(context) untuk mengambil tema dan
   ScaffoldMessenger.of(context) untuk menampilkan SnackBar.

   Pada fitur About Me, showDialog menerima context untuk membuka
   dialog. Builder dialog menyediakan dialogContext, yang digunakan
   oleh Navigator.of(dialogContext).pop() untuk menutup rute dialog.

   Pemilihan konteks penting karena pencarian ancestor bergantung
   pada lokasi widget tersebut dalam hierarki.

6. **Jelaskan konsep hot reload di Flutter dan apa perbedaannya dengan hot restart! Kapan kita tidak bisa hanya mengandalkan hot reload dan harus melakukan hot restart atau full restart?**

   Hot reload menerapkan perubahan kode dan membangun ulang widget
   tree sambil mempertahankan state aplikasi. Proses ini tidak
   menjalankan ulang main atau initState. Hot reload cocok untuk
   mencoba perubahan teks, warna, dan tata letak.

   Hot restart memulai ulang aplikasi Flutter dan menghapus state
   yang sedang berjalan. Proses ini diperlukan ketika perubahan
   memerlukan inisialisasi ulang, misalnya perubahan pada kode
   inisialisasi yang tidak dijalankan kembali oleh hot reload.

   Full restart dilakukan dengan menghentikan lalu menjalankan
   kembali aplikasi. Proses ini juga membangun ulang kode native.
   Perubahan pada Kotlin, Java, Swift, atau Objective-C memerlukan
   full restart.

   Beberapa perubahan struktur kode, seperti perubahan jumlah
   parameter tipe generik, juga tidak dapat diterapkan hanya
   melalui hot reload.

### Tugas 8

1. **Jelaskan perbedaan antara Navigator.push(), Navigator.pushReplacement(), dan Navigator.pop(). Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi Home di drawer membawa pengguna kembali ke halaman utama.**

   Navigator.push() menambahkan halaman baru ke atas tumpukan navigasi,
   sehingga halaman sebelumnya tetap tersedia.

   Navigator.pushReplacement() mengganti halaman aktif dengan halaman
   baru. Opsi Home pada drawer menggunakannya untuk menampilkan
   MyHomePage sebagai pengganti halaman aktif. Metode ini tidak
   menghapus seluruh riwayat navigasi.

   Navigator.pop() menutup rute teratas. Pada tombol Tutup di dialog,
   metode ini menutup dialog dan memperlihatkan formulir kembali.
   Pada opsi Add Experience di drawer, pop() menutup drawer terlebih
   dahulu sebelum navigasi penggantian halaman dilakukan.

   Metode yang saya gunakan untuk membuka formulir dari kartu aksi adalah
   Navigator.push(). Ketika kartu Tambah Pengalaman ditekan, callback
   onTap pada InkWell dijalankan. Di dalamnya, Navigator.push() membuka
   ExperienceFormPage melalui MaterialPageRoute.

   Halaman utama tetap berada di bawah halaman formulir dalam tumpukan
   navigasi, sehingga pengguna dapat kembali menggunakan tombol kembali
   bawaan perangkat jika tersedia.

2. **Bagaimana susunan Scaffold, AppBar, dan Drawer membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.**

   Scaffold menyediakan struktur halaman, termasuk tempat untuk
   AppBar, drawer, dan body. AppBar menampilkan identitas halaman,
   sedangkan Drawer menyediakan pilihan navigasi dengan susunan
   yang konsisten.

   Halaman utama dan formulir menggunakan komponen LeftDrawer yang
   sama. Karena itu, perubahan opsi drawer berlaku pada seluruh
   halaman yang menggunakannya.

   Contoh penggunaan tema bersama adalah warna AppBar halaman utama
   dan form Pengalaman yang mengambil
   Theme.of(context).colorScheme.primary. Form Pengalaman juga
   menggunakan colorScheme.onPrimary untuk warna konten AppBar.

3. **Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.**

   Form Pengalaman menggunakan Column untuk menyusun input secara
   vertikal sesuai urutan pengisian. Susunan ini memudahkan pengguna
   membaca label, mengisi data, melihat pratinjau, dan menekan Simpan.

   Padding memberikan jarak dari tepi halaman. SizedBox memberikan
   jarak antarinput dan antarbagian agar tampilannya tidak rapat.

   SingleChildScrollView memungkinkan seluruh isi form digulir ketika
   layar pendek atau ruang mengecil karena keyboard tampil. Dialog
   ringkasan juga menggunakan SingleChildScrollView agar teks panjang
   tetap dapat dibaca.

   Pada halaman utama, grid menggunakan shrinkWrap agar tingginya
   mengikuti konten. NeverScrollableScrollPhysics menonaktifkan
   guliran mandiri grid sehingga guliran ditangani oleh
   SingleChildScrollView yang membungkus halaman.

4. **Apa peran `GlobalKey<FormState>`, validator, dan validate() saat tombol Simpan ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.**

   `GlobalKey<FormState>` memberikan akses ke state Form. Setiap
   validator memeriksa nilai field dan mengembalikan pesan kesalahan
   jika tidak valid, atau null jika valid.

   Saat Simpan ditekan, `_showSummary()` memanggil
   `_formKey.currentState!.validate()`. Semua field yang memiliki
   validator diperiksa. Jika ada yang tidak valid, fungsi berhenti
   sebelum membuka dialog.

   Contoh input yang ditolak adalah nama pengalaman berisi tiga spasi.
   Setelah `trim()`, nilainya kosong sehingga tidak memenuhi aturan
   field wajib. Nama juga dibatasi maksimal 255 berdasarkan
   pemeriksaan panjang pada kode.

   URL gambar bersifat opsional. Nilai kosong diterima, sedangkan
   nilai yang diisi diperiksa panjang dan formatnya.

   `TextInputType.url` hanya membantu menyediakan keyboard yang sesuai.
   Pengguna tetap dapat mengetik atau menempelkan teks yang salah,
   sehingga pemeriksaan melalui validator tetap diperlukan.

## Panduan Pemeriksaan

Jalankan `flutter analyze`, kemudian uji aplikasi dengan
`flutter run -d chrome`.

### Pemeriksaan Tugas 7

| Pemeriksaan | Hasil yang diharapkan |
|---|---|
| Halaman utama | Identitas, judul, dan ketiga tombol tampil. |
| Lihat Proyek | SnackBar menampilkan “Kamu telah menekan tombol Lihat Proyek!”. |
| Tambah Proyek | SnackBar menampilkan “Kamu telah menekan tombol Tambah Proyek!”. |
| Logout | SnackBar menampilkan “Kamu telah menekan tombol Logout!”. |
| Tombol ditekan berulang | Pesan sebelumnya diganti tanpa menumpuk antrean SnackBar. |
| Ikon informasi | Dialog About Me terbuka dan menampilkan identitas. |
| Tombol Tutup | Dialog tertutup dan halaman utama dapat digunakan kembali. |
| Ukuran jendela diperkecil | Periksa kartu identitas dan teks agar tidak mengalami overflow. |
| Analisis statis | Tidak ditemukan isu pada kode. |

### Pemeriksaan Tugas 8

| Pemeriksaan | Hasil yang diharapkan |
|---|---|
| Halaman utama | Identitas dan empat kartu aksi tampil. |
| Kartu Tambah Pengalaman | SnackBar muncul dan form Pengalaman terbuka. |
| Drawer Add Experience | Form Pengalaman terbuka. |
| Drawer Home dari form | Halaman utama tampil kembali. |
| Input wajib kosong atau hanya spasi | Pesan kesalahan muncul dan dialog tidak terbuka. |
| Nama melebihi 255 karakter | Input ditolak dengan pesan kesalahan. |
| URL gambar kosong | Diterima karena opsional. |
| URL salah atau melebihi 200 karakter | Input ditolak dengan pesan kesalahan. |
| Input valid | Dialog menampilkan seluruh isian terbaru. |
| Tombol Tutup pada dialog | Dialog tertutup dan isian form tetap tersedia. |
| Pratinjau pengalaman | Mengikuti perubahan nama, deskripsi, kategori, dan URL. |
| Layar sempit atau keyboard tampil | Input dan tombol Simpan tetap dapat dijangkau dengan menggulir. |
| Analisis statis | flutter analyze tidak menemukan isu. |

Analisis statis membantu menemukan masalah kode, tetapi pemeriksaan
tampilan dan interaksi tetap dilakukan dengan menjalankan aplikasi.

## Penggunaan AI (AI DISCLOSURE)

### Tools dan Strategi Prompting

Saya menggunakan Codex dari OpenAI sebagai pendamping belajar.

Strategi prompting saya adalah meminta AI membaca ketentuan tugas,
memeriksa proyek terlebih dahulu, memberikan penjelasan dan contoh
kode, serta mengingatkan tahapan commit berbahasa Indonesia.
Saya meminta AI tidak mengubah kode secara langsung agar saya dapat
mempelajari dan menerapkan perubahan sendiri.

### Bagian yang Dibantu AI

Tugas 7 :
- Pemeriksaan kesesuaian proyek dengan checklist dan rubrik.
- Penjelasan pemodelan warna pada ItemHomepage.
- Contoh penggunaan Expanded untuk membagi ruang kartu identitas.
- Penjelasan dan contoh dialog About Me.
- Perapian komentar kode dan penyusunan pesan commit.
- Penyusunan draf README dan jawaban pertanyaan reflektif.
- Penjelasan perbedaan final, const, dan static const.
- Pemeriksaan interaksi dan tata letak melalui uji widget sementara,
  termasuk identifikasi overflow pada kartu tombol.

Tugas 8 :
- Panduan bertahap Tugas 8 berdasarkan kode Flutter dan model Experience
  pada proyek web.
- Contoh form Pengalaman, validasi, navigasi kartu dan drawer,
  serta pratinjau langsung.
- Penjelasan parameter widget, pengguliran, ListTile, Uri.tryParse(),
  dan perbedaan hot reload dengan hot restart.
- Diagnosis peringatan unused_element ketika tombol Simpan tidak
  terpasang.
- Draf jawaban reflektif dan pembaruan dokumentasi Tugas 8.

### Evaluasi Kritis dan Penyesuaian Manual

Tugas 7 :
AI tidak otomatis mengetahui preferensi bahasa, desain, dan informasi
pribadi yang ingin saya tampilkan. Sebagai contoh, AI menyarankan
judul “Tentang Saya”, sedangkan saya memilih “About Me” dan
menggunakan label Name serta Class.

AI juga mengusulkan warna biru, hijau, dan merah. Saya meninjau
usulan tersebut dan menerima pilihan warnanya. Penerimaan saran
warna merupakan keputusan desain saya, bukan perbaikan terhadap
kesalahan AI.

Saya menerapkan perubahan kode secara manual, termasuk penggunaan
Expanded, penghapusan pengaturan lebar kartu sebelumnya, perataan
isi kartu, perapian komentar, dan penambahan dialog.

Analisis statis belum menjamin tampilan aman pada seluruh ukuran
layar. Contohnya, penggunaan Expanded memperbaiki pembagian ruang
kartu identitas, tetapi pemeriksaan widget berikutnya masih
menemukan overflow pada kartu tombol di layar kecil.

Saya menerapkan penyesuaian tinggi kartu melalui mainAxisExtent
dan memeriksa kembali tampilannya. Temuan ini menunjukkan bahwa
saran AI perlu diverifikasi terhadap keseluruhan antarmuka,
bukan hanya bagian yang sedang diperbaiki.

Tugas  8 :
Pada Tugas 8, saya menerapkan perubahan kode secara manual dan meminta
penjelasan ketika saran menggunakan konsep yang belum saya pahami.
Contohnya, AI menyarankan runes.length, lalu saya memilih memakai
.length untuk menyederhanakan kode. Saya memahami bahwa perhitungan
keduanya dapat berbeda untuk karakter Unicode tertentu.

Contoh awal AI juga membuat kartu Pengalaman melewati SnackBar karena
return dijalankan sebelum pemanggilan showSnackBar(). Setelah
membandingkannya dengan perilaku kartu Proyek, saya menyesuaikan urutan
kode agar kedua kartu menampilkan notifikasi sebelum membuka form.

Saat menerapkan kartu pratinjau, tombol Simpan sempat ikut terhapus.
Analisis statis kemudian melaporkan bahwa _showSummary tidak digunakan.
Saya mengembalikan tombol dan menghubungkan onPressed ke _showSummary.

Pengalaman ini menunjukkan bahwa contoh AI perlu dipahami alurnya dan
diperiksa setelah diterapkan. Analisis statis membantu menemukan kode
yang tidak digunakan, sedangkan perilaku navigasi dan tampilan perlu
diperiksa melalui aplikasi yang berjalan.

### Link Log Prompting
- Tugas 7 : https://chatgpt.com/s/cx_6afae6a0abec8191af94d98ace5025b1
- Tugas 8 : https://chatgpt.com/s/cx_6b04497c51a481919912cf18f60bd718


## Referensi

- [MaterialApp](https://api.flutter.dev/flutter/material/MaterialApp-class.html)
- [StatelessWidget](https://api.flutter.dev/flutter/widgets/StatelessWidget-class.html)
- [StatefulWidget](https://api.flutter.dev/flutter/widgets/StatefulWidget-class.html)
- [BuildContext](https://api.flutter.dev/flutter/widgets/BuildContext-class.html)
- [Hot reload dan restart](https://docs.flutter.dev/tools/hot-reload)