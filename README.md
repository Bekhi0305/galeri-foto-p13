\# Galeri Foto — Kelompok \[Nomor] (\[Kelas])



Aplikasi galeri foto mobile berbasis Flutter dengan backend Supabase (Minggu 2) dan penyimpanan lokal SQLite (Minggu 3) untuk Studi Kasus 1 mata kuliah Pemrograman Berorientasi Objek (DTI3019).



\## Anggota Kelompok \& Peran



| No | NIM | Nama | Peran |

| 1 | 25090050 | Muhammad Subekhi |Repo \& Integrasi

| 2 | 25090044 | Muhammad Nashiruddin Al'Bani | Data \& Halaman Galeri

| 3 | 25090056 | Tubagus Dwi P | Form \& Dokumentasi README

\## Setup Supabase



1\. Buat proyek baru di \[Supabase](https://supabase.com/).

2\. Buka menu \*\*SQL Editor\*\*, lalu jalankan skrip di `supabase/setup.sql` untuk membuat tabel `photos`, kebijakan RLS, mengaktifkan Realtime, dan membuat bucket `photos`.

3\. Buka menu \*\*Project Settings → API\*\*, lalu salin \*\*Project URL\*\* dan \*\*anon public key\*\*. \*(Jangan pernah membagikan atau meng-commit `service\\\_role` key.)\*



\## Cara Menjalankan Aplikasi



1\. Ambil semua paket Flutter:

&#x20;  ```bash

&#x20;  flutter pub gets

