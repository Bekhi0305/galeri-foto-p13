# Galeri Foto — Kelompok 8 (3B)

Aplikasi galeri foto mobile berbasis Flutter dengan backend Supabase (Minggu 2) dan penyimpanan lokal SQLite (Minggu 3) untuk Studi Kasus 1 mata kuliah Pemrograman Berorientasi Objek (DTI3019).

## Anggota Kelompok & Peran

| No | NIM | Nama | Peran | Branch Minggu Ini |
| :---: | :---: | :--- | :--- | :--- |
| 1 | 25090050 | Muhammad Subekhi | Mahasiswa A — Repo & Integrasi | `main` |
| 2 | 25090044 | Muhammad Nashiruddin Al'Bani | Mahasiswa B — Data & Halaman Galeri | `setup/supabase` |
| 3 | 25090056 | Tubagus Dwi P | Mahasiswa C — Form & Dokumentasi | `docs/readme` |

## Setup Supabase

1. Buat proyek baru di [Supabase](https://supabase.com/).
2. Buka menu **SQL Editor**, lalu jalankan skrip pada `supabase/setup.sql` untuk membuat tabel `photos`, kebijakan RLS, mengaktifkan Realtime, dan membuat bucket storage `photos` (public).
3. Buka menu **Project Settings → API**, lalu salin **Project URL** dan **`anon` public key**. *(Jangan pernah membagikan atau meng-commit `service_role` key ke repository.)*

## Cara Menjalankan Aplikasi

1. Ambil semua paket Flutter:
   ```bash
   flutter pub get
   ```
2. Salin `env.example.json` menjadi `env.json` di folder utama proyek, lalu isi `SUPABASE_URL` dan `SUPABASE_ANON_KEY` dengan kunci asli proyek Supabase. *(File `env.json` sudah masuk `.gitignore` — jangan pernah di-commit ke GitHub.)*
3. Jalankan aplikasi dengan memuat konfigurasi dari `env.json`:
   ```bash
   flutter run --dart-define-from-file=env.json
   ```
