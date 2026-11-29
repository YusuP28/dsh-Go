<p align="center">
  <a href="README.md">简体中文</a> · <a href="README.en.md">English</a> · <b>Bahasa Indonesia</b>
</p>

Dokumen ini menerjemahkan tiga bagian dari README: Berkontribusi, Keamanan, dan Lisensi. Bagian lain masih tersedia dalam [简体中文](README.md) dan [English](README.en.md).

## Berkontribusi

Laporkan bug dan usulkan perbaikan lewat [Issues](https://github.com/ccch1mneyyy/dsh-go/issues). Untuk perubahan kode, dokumentasi, dan terjemahan, mulai dari [CONTRIBUTING.id.md](CONTRIBUTING.id.md). Pembuat plugin bisa memakai [panduan plugin](docs/plugins/en/README.md) dan [SDK](sdk/plugin-kit/README.en.md).

Laporkan masalah keamanan lewat [SECURITY.id.md](SECURITY.id.md). Jangan cantumkan detail kerentanan atau kredensial di Issue publik.

Repo ini untuk sementara tidak menerima Pull Request eksternal; lihat [CONTRIBUTING.id.md](CONTRIBUTING.id.md).

## Keamanan

DSH Go adalah proyek komunitas non-resmi dan tidak berafiliasi dengan DeepSeek. Alat ini bisa menjalankan perintah, mengubah file, dan mengendalikan ponsel, sehingga kesalahan atau instruksi berbahaya bisa berdampak nyata. Jaga perlindungan bawaan, berikan hanya izin yang diperlukan, dan jangan membiarkan AI berjalan tanpa pengawasan pada tugas yang tidak bisa dibatalkan. Baca [risiko dan penafian](README.en.md#risks-and-disclaimer) serta [panduan kontrol ponsel](docs/guide/en/04-phone-control.md).

Jangan kirim detail eksploitasi, kunci, kredensial, data pengguna nyata, atau paket diagnostik lengkap ke Issue, komentar, atau PR publik. Gunakan [Security Advisories](https://github.com/ccch1mneyyy/dsh-go/security/advisories) untuk laporan privat. Cara dan isi laporan ada di [SECURITY.id.md](SECURITY.id.md).

## Lisensi

### Cakupan lisensi dan redistribusi

Kode ini dirilis sebagai open source di bawah [AGPL-3.0](LICENSE). Fork untuk belajar, pakai sendiri, atau dikembangkan lebih lanjut diperbolehkan. Hormati penulis asli dan sumber proyek:

- **Hubungi penulis sebelum melakukan modifikasi.** Jika Anda berencana mengubah proyek ini, mengembangkannya lebih lanjut, atau merilis produk turunan, hubungi penulis asli ccch1mneyyy lewat [Issues](https://github.com/ccch1mneyyy/dsh-go/issues) atau [komunitas](README.en.md#community) terlebih dahulu dan jelaskan tujuan serta rencana Anda.
- **Cantumkan repo upstream dan penulis di fork.** Saat merilis versi modifikasi, cantumkan dengan jelas <https://github.com/ccch1mneyyy/dsh-go> dan penulis asli [ccch1mneyyy](https://github.com/ccch1mneyyy) di README repo, halaman About di aplikasi, dan halaman rilis. Pertahankan pemberitahuan hak cipta, lisensi, dan perubahan sesuai lisensi yang berlaku.
- **Dilarang menjual produk ganti kulit tanpa izin.** Jangan memakai brand, Deepy, Whale girl, atau aset lain yang dilindungi dari proyek ini untuk produk ganti kulit yang dijual, distribusi berbayar, atau produk komersial lain tanpa izin. Jangan melanggar lisensi dengan menghapus pemberitahuan hak cipta dan lisensi yang wajib dipertahankan, mendistribusikan kode turunan tanpa sumber yang diwajibkan, atau mengaku sebagai penulis asli maupun versi resmi.
- **Nama dan aset punya aturan tersendiri.** Nama dan logo DSH Go serta maskot Deepy dan Whale girl tidak tercakup AGPL-3.0. Rilis build modifikasi dengan nama dan aset Anda sendiri; lihat [ASSETS.md](ASSETS.md).

**Penjelasan lisensi:** AGPL-3.0 mengizinkan modifikasi, redistribusi, dan penggunaan komersial sesuai ketentuannya. Permintaan untuk menghubungi penulis dan mencantumkan atribusi di atas adalah permintaan kolaborasi dari penulis, bukan pembatasan tambahan pada lisensi kode. Penggunaan brand dan aset tetap mengikuti ketentuan masing-masing; pemberitahuan ini tidak mengubah lisensi `sdk/`, `examples/`, maupun konten pihak ketiga.

### Lisensi dan penghargaan

Proyek ini memakai [AGPL-3.0](LICENSE). `sdk/` dan `examples/` tetap **MIT**. Kode dan aset pihak ketiga mengikuti pernyataan lisensi masing-masing.

- [DeepSeek Harness](https://github.com/deepseek-ai/deepseek-harness): agent yang dijalankan dan dihubungkan DSH Go.
- [DSH-TUI](https://github.com/ccch1mneyyy/dsh-TUI): sumber maskot Deepy dan Whale girl.

Kode yang berasal dari Phase dipakai di bawah lisensi MIT dengan izin penulis. DeepSeek Harness, PiPilot, DS Bot, DSH Remote, dan komponen serta aset pihak ketiga lain tetap mempertahankan lisensi dan atribusi masing-masing. Sumber dan ketentuannya ada di [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

Nama, logo, Deepy, dan Whale girl tidak tercakup AGPL; ketentuannya ada di [ASSETS.md](ASSETS.md).

<sub>Koneksi remote mengikuti protokol [ds-harness-remote](https://github.com/liguobao/ds-harness-remote) (MIT); sumber dan ketentuannya ada di [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).</sub>

<p align="center"><sub>DSH Go adalah klien non-resmi buatan komunitas. Tidak berafiliasi dengan atau didukung oleh DeepSeek. Nama dan merek DeepSeek menjadi milik pemiliknya.</sub></p>
