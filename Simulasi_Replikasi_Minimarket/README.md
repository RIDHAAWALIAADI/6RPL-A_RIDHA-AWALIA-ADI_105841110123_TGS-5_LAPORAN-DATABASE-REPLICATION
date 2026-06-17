# Simulasi Replikasi Database Minimarket (Kasir Master-Slave)

Proyek ini merupakan hasil analogi dari pengujian replikasi database MySQL ke dalam studi kasus **Antrean & Transaksi Minimarket**.

## Topologi / Analogi Kasir:
1. **kasir-utama (Master)**: Tempat melakukan transaksi tulis (Insert/Update) seperti input pelanggan baru masuk antrean dan cetak struk belanja utama.
2. **kasir-tambahan1 & kasir-tambahan2 (Slaves)**: Kasir pendukung yang menerima salinan data otomatis, digunakan khusus untuk menangani antrean baca (Read) seperti cek harga barang, cetak laporan omzet harian, dll.

## Komponen Berkas:
- `docker-compose.yml`: Script Docker untuk membuat 3 container kasir.
- `config/`: Berisi konfigurasi konfigurasi `server-id` untuk masing-masing kasir.
- `setup_replication.ps1`: Script PowerShell otomatis untuk mengkonfigurasi replikasi antar kasir (sesuai Gambar 1 & 2).
- `scripts/create_tables.sql`: Script SQL pembuat tabel antrean dan transaksi (sesuai Gambar 3).
- `scripts/test_runner.py`: Script Python utama yang menjalankan 6 skenario pengujian dengan studi kasus minimarket (sesuai Gambar 4, 5, 6, 7).

## Cara Menjalankan Simulasi:
1. Buka PowerShell dan masuk ke direktori folder ini.
2. Jalankan setup kontainer dan replikasi:
   .\setup_replication.ps1
3. Jalankan pengujian 6 skenario simulasi minimarket:
   python scripts/test_runner.py
