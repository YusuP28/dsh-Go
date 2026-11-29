# Pelaporan masalah keamanan

[中文](SECURITY.md) · [English](SECURITY.en.md) · [Ringkasan proyek](README.id.md)

Jangan kirim detail eksploitasi, kunci API, kunci privat, data pengguna nyata, atau paket diagnostik lengkap ke Issue, komentar, maupun Pull Request publik.

## Cara melapor secara privat

Buka halaman [Security Advisories](https://github.com/ccch1mneyyy/dsh-go/security/advisories) milik repo:

- Jika tersedia **Report a vulnerability**, gunakan tautan itu untuk mengirim laporan privat.
- Jika tidak ada, buka Issue yang hanya menanyakan "bagaimana cara menghubungi maintainer secara privat" dan tunggu informasi kontak privat. Jangan jelaskan detail kerentanan, sertakan data reproduksi, atau umumkan alamat deployment yang terdampak di Issue tersebut.

File `SECURITY.md` sendiri tidak mengaktifkan pelaporan kerentanan privat di GitHub. Sebelum melapor, pastikan Anda membuka formulir pelaporan privat.

## Isi laporan

- Versi App, nomor build, versi engine atau plugin yang terkait. Untuk masalah pada kode sumber, sertakan commit yang bersangkutan.
- Versi Android, ABI, dan cara host terhubung: lokal, SSH, atau DSH Remote.
- Dampak masalah, pemicunya, dan langkah reproduksi paling singkat.
- Bahan reproduksi memakai data fiktif, akun uji, atau fixture sintetis, serta log yang sudah disamarkan bila perlu.
- Cakupan yang sudah dan belum diverifikasi. Jika Anda sudah memeriksa versi lain, tuliskan hasilnya.

Anda tidak perlu memberikan API key asli, kunci privat SSH, token login, atau tautan berbagi yang bisa mengakses percakapan pribadi. Jika kredensial Anda sendiri sudah bocor, cabut atau ganti lewat layanan terkait terlebih dahulu.

## Lingkup dan batas pengujian

Masalah keamanan bisa dilaporkan pada App, paket komunikasi Dart, bridge bawaan, patch runtime, dan layanan pendamping di repo ini. Contohnya: kredensial terekspos, akses file melampaui izin, bypass persetujuan, operasi ponsel tanpa otorisasi, atau masalah kontrol akses pada tautan berbagi. Untuk masalah pada dependensi pihak ketiga, sertakan juga nama komponen dan versi yang dipakai.

Reproduksi hanya boleh dilakukan di perangkat, akun, data, dan lingkungan milik Anda sendiri atau yang sudah Anda dapat izinnya. Jangan mengakses konten orang lain, melakukan operasi merusak, atau mengganggu layanan produksi demi memverifikasi masalah. Kebijakan ini tidak memberi izin untuk menguji layanan pihak ketiga.

Engine lokal bisa menjalankan alat dan memuat plugin. "Berjalan di ponsel" tidak berarti permintaan ke model tidak keluar dari perangkat. Penjelasan izin, data model, dan statistik penggunaan ada di [panduan pengguna](docs/guide/README.md).

## Penanganan dan pengungkapan

Bahas reproduksi, dampak, dan verifikasi perbaikan lewat kanal privat, lalu koordinasikan waktu pengungkapan publik dengan maintainer. Cantumkan versi yang terdampak dalam laporan. Tidak ada batas waktu respons, tenggat perbaikan, hadiah, atau janji dukungan jangka panjang untuk versi tertentu di sini.
