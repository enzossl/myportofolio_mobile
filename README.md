[![CI](https://github.com/enzossl/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/enzossl/myportofolio_mobile/actions/workflows/main.yaml)

# MyPortfolio Mobile

MyPortfolio Mobile adalah aplikasi portofolio pribadi berbasis Flutter yang
dikembangkan untuk mata kuliah Pemrograman Berbasis Platform. Aplikasi ini
menampilkan identitas pemilik portofolio serta daftar proyek dan pengalaman
yang terintegrasi dengan backend Django REST Framework.

Aplikasi mendukung akses data publik, autentikasi berbasis token, penambahan
data melalui formulir tervalidasi, serta CI/CD menggunakan GitHub Actions.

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

### Perkembangan Tutorial 10

- Integrasi aplikasi Flutter dengan backend Django REST Framework.
- Model Project menggunakan json_serializable dan code generation.
- Pengambilan data proyek melalui HTTP GET.
- Halaman daftar dan detail proyek berdasarkan data backend.
- Autentikasi berbasis token dengan LoginScreen dan AuthState.
- Penggunaan Provider dan MultiProvider untuk pengelolaan dependency.
- Perlindungan formulir menggunakan ensureLoggedIn().
- Penambahan proyek melalui HTTP POST terautentikasi.
- Logout dengan pencabutan token pada backend.
- CI/CD menggunakan GitHub Actions dan very_good_workflows.
- Build dan pengunggahan artefak APK release secara otomatis.

### Perkembangan Tugas 9

- Model Experience yang sesuai dengan ExperienceSerializer Django.
- Integrasi GET dan POST Experience melalui ApiClient.
- Halaman daftar pengalaman yang dapat diakses tanpa login.
- Halaman detail yang menampilkan seluruh atribut Experience.
- FutureBuilder dengan penanganan loading, error, dan empty state.
- Tombol Retry dan fitur pull-to-refresh.
- Form Pengalaman terintegrasi dengan backend menggunakan token.
- Validasi input dan pratinjau pengalaman dari Tugas 8 tetap dipertahankan.
- Loading indicator dan pencegahan pengiriman formulir berulang.
- Penanganan HTTP 401 dengan penghapusan sesi dan permintaan login ulang.
- Penanganan kegagalan API melalui SnackBar.
- Dialog konfirmasi dan navigasi menuju daftar setelah POST berhasil.
- Penambahan navigasi Lihat Pengalaman melalui kartu utama dan drawer.
- Automated testing untuk model Experience dan ApiClient
  menggunakan MockClient.

Pada tahap Tugas 9, data pengalaman tidak lagi bersifat lokal.
Data diambil dan disimpan melalui Django REST Framework sehingga
perubahan dapat dilihat melalui aplikasi mobile maupun web portofolio.

## Kebutuhan Pengembangan

- Flutter SDK dengan Dart yang memenuhi batas versi pada pubspec.yaml:
  `>=3.13.7 <4.0.0`.
- Git.
- Chrome atau Android Emulator.
- Python dan virtual environment untuk backend Django.
- Backend Django REST Framework yang telah dikonfigurasi.

## Cara Menjalankan

### Backend Django

Repositori backend:
https://github.com/enzossl/myportofolio

1. Clone repositori backend dan masuk ke folder proyek:

   ```bash
   git clone https://github.com/enzossl/myportofolio.git
   cd myportofolio
   ```

2. Buat dan aktifkan virtual environment, kemudian ikuti konfigurasi
   environment pada repositori backend.

3. Instal dependency dan jalankan migrasi:

   ```bash
   pip install -r requirements.txt
   python manage.py migrate
   ```

4. Buat superuser jika belum memiliki akun dengan izin menambahkan data:

   ```bash
   python manage.py createsuperuser
   ```

5. Jalankan server Django:

   ```bash
   python manage.py runserver
   ```

Endpoint backend lokal:

| Method | Endpoint | Akses |
|---|---|---|
| GET | `/api/v1/projects/` | Publik |
| POST | `/api/v1/projects/` | Terautentikasi dan memiliki izin |
| GET | `/api/v1/experience/` | Publik |
| POST | `/api/v1/experience/` | Terautentikasi dan memiliki izin |
| POST | `/api/v1/auth/token/` | Username dan password |
| POST | `/api/v1/auth/logout/` | Token |

### Flutter Mobile

1. Clone repositori dan masuk ke folder proyek:

   ```bash
   git clone https://github.com/enzossl/myportofolio_mobile.git
   cd myportofolio_mobile
   ```

2. Ambil dependency:

   ```bash
   flutter pub get
   ```

3. Generate berkas serialisasi JSON:

   ```bash
   dart run build_runner build
   ```

   Berkas `*.g.dart` dihasilkan secara otomatis dan tidak disimpan
   di Git. Jalankan ulang build_runner setelah mengubah model JSON.

   Opsi `--delete-conflicting-outputs` pada Tutorial 10 sudah tidak
   diperlukan pada versi build_runner yang digunakan.

4. Jalankan aplikasi di Chrome:

   ```bash
   flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
   ```

5. Untuk menjalankan aplikasi pada Android Emulator:

   ```bash
   flutter run
   ```

   Base URL default adalah `http://10.0.2.2:8000`, yaitu alamat
   host komputer yang dapat diakses melalui Android Emulator.

   API_BASE_URL dapat diganti menggunakan --dart-define untuk
   menghubungkan aplikasi dengan backend pada environment lain.

Untuk melihat target perangkat yang tersedia:

```bash
flutter devices
```

### Analisis Statis dan Automated Testing

```bash
dart format --output=none --set-exit-if-changed .
flutter analyze
flutter test
```

Pengujian ApiClient menggunakan MockClient sehingga tidak memerlukan
server Django yang sedang berjalan.

### CI/CD

Workflow GitHub Actions terdapat pada `.github/workflows/main.yaml`.

Job build menggunakan very_good_workflows untuk menjalankan code
generation, pemeriksaan format, analisis statis, dan automated testing.

Job build_apk dijalankan setelah job build berhasil untuk menghasilkan
APK release. Artefak app-release-apk dapat diunduh melalui halaman
GitHub Actions pada workflow yang berhasil.

GitHub Actions:
https://github.com/enzossl/myportofolio_mobile/actions

## Struktur Proyek

| Berkas | Tanggung jawab |
|---|---|
| `lib/main.dart` | Titik masuk aplikasi, konfigurasi tema, dan MultiProvider. |
| `lib/config.dart` | Konfigurasi base URL backend Django. |
| `lib/models/project.dart` | Model JSON Project. |
| `lib/models/experience.dart` | Model JSON Experience. |
| `lib/services/api_client.dart` | HTTP networking, autentikasi token, dan penanganan respons API. |
| `lib/services/auth_state.dart` | Pengelolaan state autentikasi dan token pengguna. |
| `lib/screens/menu.dart` | Halaman utama, kartu identitas, dan dialog About Me. |
| `lib/screens/login_screen.dart` | Form login dan autentikasi pengguna. |
| `lib/screens/project_list_screen.dart` | Daftar proyek dari backend Django. |
| `lib/screens/project_detail_screen.dart` | Detail proyek yang dipilih. |
| `lib/screens/project_form.dart` | Form tambah proyek terautentikasi. |
| `lib/screens/experience_list_screen.dart` | Daftar pengalaman, loading, error, retry, dan refresh. |
| `lib/screens/experience_detail_screen.dart` | Detail seluruh atribut pengalaman. |
| `lib/screens/experience_form.dart` | Form pengalaman, validasi, live preview, dan POST terautentikasi. |
| `lib/widgets/project_card.dart` | Kartu aksi dan navigasi halaman utama. |
| `lib/widgets/left_drawer.dart` | Drawer bersama untuk navigasi antarhalaman. |
| `lib/widgets/auth_guard.dart` | Perlindungan navigasi dan aksi yang membutuhkan login. |
| `test/` | Automated testing aplikasi. |
| `test/experience_api_client_test.dart` | Pengujian serialisasi dan HTTP networking Experience menggunakan MockClient. |
| `pubspec.yaml` | Konfigurasi SDK dan dependency proyek. |
| `analysis_options.yaml` | Konfigurasi analisis statis dan aturan lint. |
| `.github/workflows/main.yaml` | Konfigurasi pipeline CI/CD dan build APK release. |
| `.gitignore` | Pengecualian generated file dan berkas lokal dari Git. |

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
| Tutorial 10 | Mengintegrasikan backend Django, model Project, HTTP networking, autentikasi token, Provider, dan CI/CD. |
| Tugas 9 | Melakukan pemeriksaan kesiapan Tutorial 10 dan kesesuaian serializer Experience. |
| Tugas 9 | Membuat model Experience dan code generation JSON. |
| Tugas 9 | Menambahkan metode GET dan POST Experience pada ApiClient. |
| Tugas 9 | Membuat halaman daftar dan detail pengalaman menggunakan FutureBuilder. |
| Tugas 9 | Menghubungkan form Pengalaman dengan autentikasi token dan backend Django. |
| Tugas 9 | Mengintegrasikan navigasi pengalaman melalui kartu utama dan drawer. |
| Tugas 9 | Menambahkan automated testing menggunakan MockClient untuk model dan API Experience. |
| Tugas 9 | Memperbarui dokumentasi setup, refleksi, dan AI disclosure. |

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

Commit perkembangan Tutorial 10 dan Tugas 9:

- `ed4c602`: Menyelesaikan integrasi Projects dan CI/CD Tutorial 10.
- `af25484`: Menambahkan model JSON Experience.
- `31ee7a2`: Mengintegrasikan GET dan POST Experience pada ApiClient.
- `f6497b5`: Menambahkan halaman daftar dan detail pengalaman.
- `094912f`: Menghubungkan formulir pengalaman dengan autentikasi token.
- `9e4a2b1`: Mengintegrasikan navigasi pengalaman pada kartu dan drawer.
- `a0175ab`: Menambahkan pengujian model dan API pengalaman menggunakan MockClient.
- `271ab37`: Menyesuaikan import material_ui dan pesan antarmuka pengalaman.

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

### Assignment 9

1. **Mengapa kita menggunakan @JsonSerializable(fieldRename: FieldRename.snake) dan @JsonKey(includeToJson: false) alih-alih mengirim objek `Map<String, dynamic>` mentah langsung dari widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.**

   `@JsonSerializable(fieldRename: FieldRename.snake)` digunakan untuk mengonversi objek Dart menjadi JSON dan sebaliknya secara konsisten. Atribut Dart menggunakan konvensi camelCase, sedangkan Django REST Framework menggunakan snake_case. Penggunaan code generation mengurangi risiko kesalahan penulisan nama field dan konversi tipe data dibandingkan membuat Map secara manual di dalam widget.

   `@JsonKey(includeToJson: false)` digunakan pada atribut yang bersifat read-only, seperti `id`, `startedAt`, dan `endedAt`, sehingga atribut tersebut dapat dibaca dari respons API tetapi tidak dikirim melalui POST.

   Contoh bug yang dapat dicegah pada model Experience adalah kesalahan membaca `category_display` sebagai `categoryDisplay` dari JSON. Selain itu, penggunaan `@JsonKey(defaultValue: '')` pada thumbnail mencegah kegagalan deserialisasi ketika backend mengembalikan nilai null untuk URL gambar opsional.

2. **Mengapa Future yang diteruskan ke FutureBuilder harus diinisialisasi di dalam initState() alih-alih langsung di dalam build(), dan mengapa ApiClient sebaiknya melempar ApiException daripada mengembalikan null pada respons HTTP non-2xx?**

   Future diinisialisasi pada `initState()` karena method tersebut hanya dijalankan sekali selama objek State masih hidup. Sebaliknya, `build()` dapat dijalankan berkali-kali akibat perubahan state atau rebuild widget.

   Jika `getExperiences()` dipanggil langsung di dalam `build()`, setiap rebuild berpotensi menghasilkan request HTTP baru yang tidak diperlukan. Dengan menyimpan objek Future, FutureBuilder dapat menggunakan operasi asynchronous yang sama. Request baru hanya dibuat ketika pengguna melakukan refresh atau retry.

   ApiClient melempar `ApiException` agar kegagalan request dapat dibedakan dari respons yang berhasil tetapi tidak memiliki data. Exception juga menyimpan status HTTP sehingga aplikasi dapat memberikan penanganan khusus, misalnya menghapus sesi dan meminta login ulang pada status 401, serta menampilkan pesan bahwa pengguna tidak memiliki izin pada status 403.

3. **Bandingkan SessionAuthentication milik Django (dari Tutorial 04/07) dengan TokenAuthentication milik DRF (dari Tutorial 10). Mengapa myportfolio_mobile menggunakan TokenAuthentication sementara SessionAuthentication tetap diaktifkan pada backend Django?**

   SessionAuthentication menggunakan session ID yang umumnya disimpan pada cookie browser. Django menggunakan session tersebut untuk mengidentifikasi pengguna. Pada operasi tulis yang menggunakan SessionAuthentication, perlindungan CSRF diperlukan.

   TokenAuthentication menggunakan token yang dikirim melalui header `Authorization: Token <key>`. Ketika pengguna login melalui Flutter, backend memverifikasi username dan password, kemudian mengembalikan token yang disimpan dalam memori AuthState.

   Flutter menggunakan token karena lebih praktis untuk komunikasi REST API pada aplikasi mobile tanpa bergantung pada pengelolaan cookie browser. SessionAuthentication tetap diaktifkan agar aplikasi web Django yang sudah ada tetap dapat menggunakan autentikasi berbasis sesi.

   Token harus dijaga kerahasiaannya karena pihak yang memiliki token valid dapat menggunakannya untuk melakukan request atas nama pengguna. Oleh karena itu, HTTPS penting pada lingkungan produksi dan token perlu dicabut ketika logout berhasil.

4. **Jelaskan peran job build (very_good_workflows) dan build_apk dalam pipeline .github/workflows/main.yaml milikmu (termasuk pemeriksaan apa saja yang dijalankan very_good_workflows di balik layar). Mengapa berkas *.g.dart dimasukkan ke .gitignore meskipun CI membutuhkannya untuk menganalisis dan membangun aplikasi?**

   Job `build` menggunakan `very_good_workflows` untuk menjalankan proses pemeriksaan kualitas kode secara otomatis, termasuk code generation, pemeriksaan format Dart, static analysis, automated testing, dan pemeriksaan coverage.

   Job `build_apk` bergantung pada keberhasilan job `build` melalui konfigurasi `needs: build`. Job tersebut melakukan instalasi dependency, code generation, build APK release, kemudian mengunggah APK sebagai artifact GitHub Actions.

   Berkas `*.g.dart` dimasukkan ke `.gitignore` karena merupakan hasil code generation yang dapat dibuat ulang berdasarkan source code model. Menyimpan generated file pada Git dapat menimbulkan perubahan yang tidak diperlukan atau ketidaksesuaian dengan model terbaru.

   CI menjalankan build_runner sebelum analisis, testing, dan build agar generated file tersedia tanpa perlu menyimpannya dalam repository.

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

### Pemeriksaan Tugas 9

| Pemeriksaan | Hasil yang diharapkan |
|---|---|
| Lihat Pengalaman tanpa login | Daftar pengalaman dari backend dapat ditampilkan. |
| Item pengalaman ditekan | Halaman detail menampilkan atribut pengalaman yang dipilih. |
| Loading | CircularProgressIndicator tampil saat menunggu respons API. |
| Data kosong | Pesan Belum ada pengalaman ditampilkan. |
| Backend tidak dapat diakses | Pesan error dan tombol Retry ditampilkan. |
| Tombol Retry | Aplikasi mencoba mengambil data kembali. |
| Pull-to-refresh | Daftar pengalaman diperbarui dari backend. |
| Tambah Pengalaman tanpa login | Pengguna diarahkan ke halaman login. |
| Login valid | Pengguna dapat melanjutkan ke formulir. |
| Input tidak valid | Pesan validasi muncul sebelum request dikirim. |
| Input valid | POST dikirim menggunakan token pengguna. |
| Pengiriman berlangsung | Input dan tombol Simpan dinonaktifkan sementara. |
| POST berhasil | Dialog konfirmasi tampil dan daftar pengalaman diperbarui. |
| Web Django disegarkan | Pengalaman yang ditambahkan melalui Flutter muncul pada web. |
| Token dicabut dari backend | HTTP 401 ditangani dengan menghapus sesi dan meminta login ulang. |
| Pengguna tidak memiliki izin | HTTP 403 ditangani melalui SnackBar. |
| Logout | Token lokal dibersihkan dan akses formulir kembali membutuhkan login. |
| Automated testing | Pengujian model dan ApiClient menggunakan MockClient lulus. |
| Analisis statis | flutter analyze tidak menemukan isu. |
| CI/CD | Job build dan build_apk berhasil serta artefak APK tersedia. |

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

Pada Tugas 9, saya juga menggunakan ChatGPT (GPT-6.2) sebagai
pendamping belajar dan implementasi. Saya memberikan dokumen Tutorial 10
dan Tugas 9, meminta pemeriksaan kesiapan proyek, serta membagi
pengerjaan berdasarkan checklist dan rubrik nilai 4.

Saya meminta penjelasan mengenai setiap bagian kode, menerapkan
perubahan secara manual, menjalankan pemeriksaan, dan melakukan
commit secara bertahap menggunakan conventional commits.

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

Tugas 9 :
- Analisis checklist dan rubrik penilaian.
- Pemeriksaan struktur Tutorial 10 dan kesesuaian serializer Experience.
- Contoh model Experience menggunakan json_serializable.
- Implementasi GET dan POST Experience melalui ApiClient.
- Pembuatan halaman daftar dan detail menggunakan FutureBuilder.
- Integrasi formulir, autentikasi token, dan penanganan HTTP 401.
- Integrasi navigasi melalui kartu utama dan drawer.
- Penjelasan Future, async, await, initState(), build(), dan mounted.
- Penjelasan perbedaan SessionAuthentication dan TokenAuthentication,
  termasuk risiko keamanan token.
- Penyusunan automated testing menggunakan MockClient.
- Penyusunan dokumentasi, pertanyaan reflektif, dan pesan commit.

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

Tugas 9 :
Pada Tugas 9, saya menggunakan AI untuk membantu memahami pola
integrasi backend dari Tutorial 10 dan menerapkannya pada Experience.

Salah satu keterbatasan AI adalah ketidaksesuaian contoh kode dengan
dependency proyek. AI awalnya menggunakan import flutter/material.dart,
sedangkan proyek saya menggunakan package material_ui. Saya meminta
pemeriksaan ulang dan mempertahankan penggunaan material_ui agar
konsisten dengan konfigurasi proyek.

Saat menerapkan status submitting, saya sempat menempatkan parameter
enabled di dalam const InputDecoration. Hal tersebut menyebabkan
Invalid constant value karena _isSubmitting dapat berubah ketika
aplikasi berjalan. Saya memperbaikinya dengan memindahkan parameter
enabled ke TextFormField.

Saya juga menemukan bahwa opsi --delete-conflicting-outputs pada
perintah build_runner sudah tidak digunakan pada versi dependency
yang terpasang. Saya menyesuaikan perintah code generation dengan
versi yang digunakan tanpa mengubah dependency secara tidak perlu.

Saya mempertanyakan penggunaan atribut started_at dan ended_at
karena atribut tersebut tidak digunakan sebagai input pada form.
Setelah mempertimbangkan skema serializer dan checklist tugas,
atribut read-only tetap dipertahankan pada model dan halaman detail,
tetapi tidak dikirim melalui POST.

Saya juga menyesuaikan teks status pengalaman pada halaman detail
agar konsisten dengan aplikasi web Django.

Pengujian integrasi dilakukan dengan menambahkan pengalaman melalui
Flutter dan memeriksa kemunculan data tersebut setelah halaman web
Django disegarkan. Pemeriksaan ini diperlukan karena analisis statis
dan MockClient tidak membuktikan bahwa integrasi dengan backend
sungguhan telah berhasil.

Pengalaman tersebut menunjukkan bahwa kode dari AI perlu diperiksa
terhadap dependency, skema backend, kebutuhan pengguna, dan perilaku
aplikasi yang sebenarnya.

### Link Log Prompting
- Tugas 7 : https://chatgpt.com/s/cx_6afae6a0abec8191af94d98ace5025b1
- Tugas 8 : https://chatgpt.com/s/cx_6b04497c51a481919912cf18f60bd718
- Tugas 9 : https://chatgpt.com/share/6b0d9318-2560-83ec-88a5-0af0f3ab7709

## Referensi

- [MaterialApp](https://api.flutter.dev/flutter/material/MaterialApp-class.html)
- [StatelessWidget](https://api.flutter.dev/flutter/widgets/StatelessWidget-class.html)
- [StatefulWidget](https://api.flutter.dev/flutter/widgets/StatefulWidget-class.html)
- [BuildContext](https://api.flutter.dev/flutter/widgets/BuildContext-class.html)
- [Hot reload dan restart](https://docs.flutter.dev/tools/hot-reload)
- [Flutter JSON Serialization](https://docs.flutter.dev/data-and-backend/serialization/json)
- [FutureBuilder](https://api.flutter.dev/flutter/widgets/FutureBuilder-class.html)
- [RefreshIndicator](https://api.flutter.dev/flutter/material/RefreshIndicator-class.html)
- [Provider](https://pub.dev/packages/provider)
- [MockClient](https://pub.dev/documentation/http/latest/testing/MockClient-class.html)
- [Django REST Framework Authentication](https://www.django-rest-framework.org/api-guide/authentication/)
- [Very Good Workflows](https://github.com/VeryGoodOpenSource/very_good_workflows)
- [GitHub Actions](https://docs.github.com/en/actions)