# Berkontribusi

[中文](CONTRIBUTING.md) · [English](CONTRIBUTING.en.md) · [Ringkasan proyek](README.id.md)

## Belum menerima Pull Request eksternal

Saat ini repo ini **tidak menerima Pull Request eksternal apa pun**, baik kode, dokumentasi, konfigurasi, maupun template.

- PR eksternal ditutup otomatis oleh pemeriksaan pintu masuk, lihat `.github/workflows/pr-gate.yml`.
- Untuk usulan fitur, ide perbaikan, atau laporan masalah, [buka Issue](https://github.com/ccch1mneyyy/dsh-Go/issues/new/choose). Jelaskan skenario penggunaan dan perilaku yang diharapkan.
- PR internal dari maintainer dan agen yang bekerja atas nama maintainer tidak terkena pembatasan ini.

Pembatasan ini bersifat sementara. Halaman ini akan diperbarui saat PR eksternal kembali diterima.

## Kontribusi yang diterima

Silakan laporkan masalah lewat Issue, perbaiki dokumentasi dan terjemahan, tambahkan pengujian, atau kembangkan plugin. Untuk perubahan besar yang menyentuh protokol, format data, atau perilaku izin, jelaskan dulu masalah dan pendekatannya agar bisa dikoordinasikan.

## Melaporkan masalah

Gunakan template Bug atau usulan fitur yang tersedia di repo. Sertakan versi App, versi Android, cara host terhubung, dan langkah paling singkat yang bisa diulang. Untuk masalah tampilan, sertakan tangkapan layar atau video pendek. Periksa dan tutup informasi pribadi sebelum mengirim.

Untuk kebocoran kredensial, akses melampaui izin, operasi tanpa otorisasi, atau masalah keamanan lain, laporkan secara privat mengikuti [SECURITY.id.md](SECURITY.id.md).

## Menyiapkan lingkungan pengembangan

Siapkan toolchain dan runtime mengikuti [README](README.md). Pengembangan App biasa tidak memerlukan kunci penandatanganan maintainer, token kanal uji internal, maupun kredensial deploy produksi.

- Flutter/Dart: gunakan versi Flutter yang sesuai dengan repo dan persyaratan Dart SDK dari App.
- Android: JDK 17, ABI runtime yang cocok dengan flavor APK.
- Plugin SDK: Node.js 22.19 atau lebih baru. SDK digunakan di dalam `sdk/plugin-kit/` dan belum dirilis ke npm.
- HarmonyOS: OpenHarmony SDK publik (API 26) dan JDK 17 cukup untuk mengompilasi ArkTS di Linux. Artefak Dart dikompilasi oleh Actions di macOS. Lihat [app/ohos/README.md](app/ohos/README.md).

Lingkungan CI dan lingkungan lokal berbeda. Untuk detailnya, lihat [README](README.md).

## Lingkup perubahan

Satu PR cukup untuk satu masalah yang bisa ditinjau sendiri. Saat memperbaiki bug, jelaskan perilaku awal, pemicunya, dan perilaku setelah perubahan. Jangan menyertakan rename, format ulang, atau perpindahan direktori yang tidak berkaitan.

Berikut ini bukan perubahan kecil dan perlu dibahas lebih dulu lewat Issue:

- menambah atau mengubah izin, endpoints jaringan, atau mekanisme autentikasi;
- mengubah protokol antar klien, bridge, dan engine;
- mengubah format data, skema penyimpanan, atau perilaku enkripsi;
- mengubah cara plumbing pada mode pribadi, remote, atau TURN;
- menambah dependensi yang berjalan pada host pengguna;
- menambah atau mengubah aturan keamanan dan izin;
- menambahkan atau memodifikasi patch runtime engine.

## Alur pengembangan

1. Pastikan cabang Anda sudah sejajar dengan `origin/main` terbaru sebelum memulai. Jika Anda bekerja di fork, sinkronkan dengan upstream terlebih dahulu.
2. Kerjakan satu perubahan per PR.
3. Jalankan pemeriksaan yang sesuai dengan bagian yang disentuh.
4. Buka PR dan uraikan hasil pemeriksaan pada bagian verifikasi.

Repo ini belum menerima PR eksternal. Pastikan Anda termasuk maintainer atau agen yang berwenang sebelum mengirim PR.

## Pemeriksaan yang perlu dijalankan

Pilih pemeriksaan sesuai lingkup perubahan dan tuliskan perintah serta hasilnya di PR atau laporan.

```bash
(cd app && flutter pub get && flutter analyze && flutter test)   # App Flutter
(cd packages/dsh_client && dart pub get && dart analyze && dart test)
(cd packages/dsh_remote && dart pub get && dart analyze && dart test)
(cd sdk/plugin-kit && npm install && npm test)
node --test runtime/tests/*.test.mjs                               # pengujian bridge dan patch engine
python3 app/tool/l10n_merge.py --check                             # untuk perubahan ARB; tambahkan --locale id jika menyentuh terjemahan Indonesia
python3 app/tool/guide_sync.py --check                             # untuk perubahan panduan pengguna
tooling/build-apk.sh --build-name <x.y.z>                          # build APK
tooling/ohos/check-arkts.sh --sdk <OpenHarmony SDK> --hms-stubs    # kompilasi ArkTS ketat HarmonyOS
bash tooling/ohos/run-gates.sh --config <inputs.json> --out <dir>  # seluruh gate HarmonyOS
```

CI (`.github/workflows/ci.yml`) menjalankan pemeriksaan umum dan bagian yang tersentuh pada PR, lalu seluruh pemeriksaan pada `main`. Hasilnya terlihat dari `CI OK`. CI tidak menyentuh perangkat nyata atau akun sungguhan, jadi status hijau belum berarti tidak ada masalah di ponsel.

## Aturan penting

### Tidak ada PR eksternal; gunakan Issue

- Repo ini **tidak menerima Pull Request eksternal apa pun**. Jangan menutup, menggabungkan, atau mengirim PR atas nama pihak luar.
- PR eksternal ditutup oleh `.github/workflows/pr-gate.yml`, dan maintainer mengikuti kebijakan yang sama.
- Jangan mengubah kode orang lain menjadi PR tanpa diminta dalam percakapan yang bersangkutan.

### Sumber, artefak hasil generasi, dan patch runtime

- Jangan sunting artefak hasil generasi: `app/build/`, `.dart_tool/`, hasil l10n yang di-generate, dan sejenisnya. Ubah sumbernya lalu jalankan generator yang sesuai.
- Teks antarmuka ada di `app/lib/l10n/parts/*.arb`. Jaga agar versi 中文, English, dan Bahasa Indonesia sinkron, lalu jalankan `python3 app/tool/l10n_merge.py`; jangan menyunting hasil generate.
  - Karena ini fork dengan dukungan Indonesia, sertakan `--locale id` saat memeriksa atau membangkitkan hasil, misalnya `python3 app/tool/l10n_merge.py --check --locale id`.
  - Hasil yang diharapkan mencakup `app_localizations.dart`, `app_localizations_en.dart`, `app_localizations_zh.dart`, dan `app_localizations_id.dart`.
- Panduan pengguna ada di `docs/guide/`. Setelah mengubahnya, jalankan `python3 app/tool/guide_sync.py`. Versi HarmonyOS ada di `docs/guide/harmony/`; jika fitur berbeda di HarmonyOS, ubah kedua versi.
- Patch engine ada di `runtime/patches/`. File patch dan `pins.json` harus sinkron, dan jangan menyunting artefak yang sedang ditimpa patch. Patch baru wajib didaftarkan di `targetSets` pada `pins.json` (`android`, `ohos`, atau keduanya); jika tidak, rtbuild menolak build.
- Bahan ajar plugin ada di `sdk/plugin-kit/skill/` atau sumber SDK yang bersangkutan, lalu jalankan `node sdk/plugin-kit/scripts/sync-skill.mjs`.

### Perilaku dan kontrak

- Saat mengubah klien, bridge, atau protokol plugin, periksa juga pemanggil di sisi lain dan kompatibilitas mundur.
- Operasi berbahaya (hapus sesi, izin, kredensial) mengikuti jawaban nyata dari host atau engine. Jangan menggantinya dengan tebakan lokal dan jangan menelan kegagalan tanpa kode galat yang stabil.
- Teks antarmuka harus sinkron dalam tiga versi: `app/lib/l10n/parts/*.arb` dan pasangan `.en.arb` serta `_id.arb`.
- Dokumentasi bilingual harus sinkron: README, CONTRIBUTING, SECURITY, dan docs/guide dalam versi 中文 dan English. Versi Indonesia mengikuti struktur yang sama.

### HarmonyOS

- Android dan HarmonyOS diharapkan memiliki fitur yang sama, dengan frontend sebagai prioritas. Fitur yang bisa diimplementasikan memakai UI yang sama. Fitur yang tidak bisa diimplementasikan disembunyikan per fitur melalui `androidSystemFeaturesProvider` / `operatingSystemProvider` (`app/lib/state/android_features.dart`), jangan dibuka atau dimatikan secara global, dan jelaskan alternatifnya di panduan HarmonyOS.
- `androidSystemFeaturesProvider` bernilai false baik di HarmonyOS maupun iOS. Cabang yang khusus HarmonyOS harus memeriksa `operatingSystemProvider == 'ohos'`, bukan memakai nilai false sebagai penanda HarmonyOS.
- Perubahan HarmonyOS tidak boleh mengubah byte dan perilaku runtime Android. Pemeriksaan Android pada gate (`android-targets`, `android-version-tree`) memakai `main` sebagai baseline.
- Tulis ArkTS dalam mode ketat: variabel for-of diberi tipe eksplisit, argumen `Error` dari subclass diberi `as Error`, dan metode statis tidak memakai `this`. Jika mengubah `app/ohos/`, jalankan `check-arkts.sh`.
- Bahan penandatanganan (`.p12`, sertifikat, profile) hanya disimpan di luar repo (`DSH_OHOS_SIGN`), jangan masuk repo, dan jangan ditampilkan kembali.

### Kredensial dan privasi

- Jangan mencatat, menampilkan kembali, atau menyimpan API key, token, cookie, atau status login secara lengkap.
- Paket diagnostik dan log harus diperiksa manual sebelum dikirim. Penyamaran otomatis bukan jaminan.

### Keamanan Git

- **Ratakan baseline sebelum mulai:** `git fetch origin main`, lalu sinkronkan cabang saat ini dengan `origin/main` terbaru (fast-forward dengan `git merge --ff-only` bila memungkinkan). Pemeriksaan, perubahan, dan PR dilakukan di baseline terbaru. Jangan menumpuk tugas di cabang yang tertinggal dari `main`, karena itu berisiko mengerjakan ulang hal yang sudah diperbaiki di `main`.
- Sebelum meratakan, selesaikan perubahan yang belum di-commit: cadangkan perubahan sendiri (patch atau salinan sementara) sebelum fast-forward. Perubahan yang belum di-commit milik pengguna atau tugas lain tidak boleh dibuang, di-reset, di-stash, atau ditimpa. Jika tidak bisa diratakan, berhenti dan tanya.
- Secara default, buat cabang kerja terpisah dari `origin/main` terbaru.
- Setelah pekerjaan di-commit dan digabung, bersihkan worktree dan cabang sementara yang dibuat untuk tugas ini. Sebelum membersihkan, pastikan commit sudah masuk ke target dan tidak ada hasil yang belum disimpan atau belum di-push. Jangan menghapus paksa worktree yang masih berisi perubahan, dan jangan menghapus cabang milik tugas lain.
- Setelah penggabungan dan pembersihan, ambil `main` terbaru lagi dan sinkronkan worktree utama hanya dengan fast-forward. Laporkan commit akhir dan hal yang belum dibersihkan. Jika worktree utama berisi perubahan yang tidak terkait, biarkan dan jelaskan; jangan mengorbankan pekerjaan demi tampilan "bersih".
- Hanya stage path yang ditentukan secara eksplisit. Jangan memakai `git add .` atau `git add -A`.
- Jangan commit, push, tag, atau rilis tanpa diminta.
- Jangan force push `main` atau menulis ulang riwayat bersama kecuali diminta secara eksplisit dalam percakapan yang bersangkutan. Setelah menulis ulang, bangun ulang cabang dan PR yang terdampak.

### Verifikasi di perangkat nyata

- Pengujian widget Flutter memerlukan engine Flutter sesuai arsitektur. Jika yang tersedia hanya desktop x86_64 sementara perangkat arm64, nyatakan secara eksplisit bahwa pengujian "tidak dijalankan" dan sertakan alasannya.
- Perubahan pada kontrol ponsel, PRoot, peluncuran langsung, dan pemasangan pembaruan wajib diverifikasi di perangkat nyata. Hasil di desktop tidak bisa menggantikannya.
- Kemampuan sistem HarmonyOS (HMS, latar belakang, notifikasi, suara, kartu) hanya bisa dibuktikan di perangkat nyata. `--hms-stubs` hanya membuat kode pemanggil lolos kompilasi dengan deklarasi non-resmi; lolos kompilasi belum berarti fitur bisa dipakai.

## Prinsip tinjauan kode

Saat meninjau PR atau perubahan, fokus pada tidak adanya bug baru, perubahan seminimal mungkin, dan kode yang tetap sederhana.

1. **Cegah regresi:** periksa dulu bug baru, race condition, kebocoran resource, penurunan performa, dan masalah kompatibilitas, terutama pada lapisan bersama (`packages/dsh_client`, bridge, patch runtime) yang bisa mengubah cara host terhubung.
2. **Hindari desain berlebih:** laporkan implementasi ganda, abstraksi tanpa kebutuhan, pembungkus yang berlebih, dan defensive programming yang tidak perlu. Lakukan hanya jika ada alternatif yang lebih sederhana dan tetap setara; jangan salah menilai validasi atau penanganan galat yang memang diperlukan.
3. **Kontrol lingkup secara ketat:** perubahan mengikuti tujuan dan issue terkait. Jangan menyisipkan refaktor, format ulang, upgrade dependensi, atau fitur lain di luar topik. Pengujian dan sinkronisasi dokumentasi yang diperlukan boleh menyertai.
4. **Jaga nilai substansial:** perhatikan kode mati, logika ganda, pemisahan tanpa makna, dan pengujian tanpa assertion yang berguna. Jangan menilai dari jumlah baris atau jumlah commit, dan jangan menebak motif kontributor.
5. **Tinjauan harus berbasis bukti:** laporkan hanya masalah nyata yang diperkenalkan oleh perubahan ini, lengkap dengan lokasi, pemicu, dan dampaknya. Utamakan saran perbaikan terkecil.

## Defensive yang berlebih juga cacat

Penilaiannya sama seperti saat menulis kode: apakah kondisi yang dicegah benar-benar bisa terjadi.

- Tambahkan pertahanan hanya untuk kegagalan yang bisa Anda sebut pemicunya. Hapus cabang yang tidak bisa dijelaskan.
- Jika tipe, satu titik masuk, atau urutan pemanggilan yang sudah ada bisa menjamin kondisi tersebut, jangan tambahkan validasi runtime, retry cadangan, atau mesin status berlapis.
- Penanganan galat hanya punya dua jalan: untuk yang bisa dipulihkan, berikan hasil yang bisa ditindaklanjuti; untuk yang tidak bisa dipulihkan, gagal dengan jelas. Jangan menelan galat diam-diam, retry tanpa batas, atau mengunci fitur demi alasan "lebih aman".
- Batas keamanan (izin, penutupan resource, validasi masukan eksternal) boleh ketat, tetapi harus menyisakan jalan pemulihan. Setelah ditolak, pengguna harus bisa kembali, bukan terjebak selamanya.
- Setiap penanda status, gate, atau handshake baru harus menjelaskan siapa yang men-set, siapa yang membersihkan, dan apa yang terjadi jika tidak bisa dibersihkan. Jika tidak bisa dijelaskan, jangan tambahkan.

## Buat dulu versi terpendek yang bisa jalan

- Jangan tambahkan perlindungan yang tidak diminta oleh kebutuhan: retry berlapis, fallback cadangan, validasi berulang, pengecekan null berlapis, atau sakelar fitur.
- Jangan membuat proses sendiri: daftar beku, buku besar tanda tangan, snapshot status, atau laporan penerimaan, kecuali diminta.
- Jangan buat direktori paralel v1/v2/final. Ubah file yang ada; serahkan riwayat ke git.
- Saat ada masalah, baca keluaran nyata untuk menemukan akar penyebab. Jangan menutupnya dengan retry. Setelah mengubah satu tempat, jalankan ulang dan konfirmasi, lalu ulangi beberapa kali untuk memastikan stabil.
- Jika bagian ini bertentangan dengan aturan keras di atas, yang berlaku adalah aturan keras (keamanan Git, kebijakan PR eksternal, verifikasi perangkat nyata, sinkronisasi bilingual).

## Skill dan alur kerja

- PR internal: gunakan `.agents/skills/pr` (alur, template, catatan verifikasi).
- Tinjauan kode: gunakan `.agents/skills/review` (berbasis bukti, laporkan hanya masalah nyata yang diperkenalkan perubahan ini).
- Laporan cacat: `.agents/skills/bug`; audit keamanan: `.agents/skills/vuln-check`; audit lingkup luas: `.agents/skills/audit`.

## Menyunting file ini

`CLAUDE.md` adalah symlink ke `AGENTS.md`; sunting file aslinya. Setiap aturan ditulis mandiri, dan detailnya dihubungkan ke dokumen resmi.
