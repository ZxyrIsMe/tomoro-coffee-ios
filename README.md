# Tomoro Coffee — Aplikasi iOS (WebView Wrapper)

Aplikasi iOS asli yang membungkus `https://h5-app.tomoro-coffee.id/` secara layar penuh, bukan shortcut *Add to Home Screen* dari Safari.

## Fitur yang Sudah Tersedia
- **Tampilan aplikasi penuh:** Tanpa bilah alamat Safari.
- **Sesi login tersimpan:** Cookie dan data login tersimpan otomatis.
- **Navigasi alami iPhone:** Geser dari tepi kiri untuk kembali (*swipe back*) dan tarik ke bawah untuk muat ulang (*pull to refresh*).
- **Dukungan aplikasi luar:** Tautan pembayaran (seperti GoPay, OVO, Dana, ShopeePay), telepon, dan WhatsApp otomatis membuka aplikasi terkait di iPhone.
- **Izin lokasi & kamera:** Siap dipakai untuk mencari gerai terdekat dan memindai QR.
- **Tampilan saat offline:** Menampilkan pesan jelas dan tombol **Coba Lagi** jika internet terputus.

---

## Langkah 1: Bangun File `.ipa` Gratis lewat GitHub

Karena kamu memakai Windows, kita memakai server Mac gratis milik GitHub untuk membuat file `.ipa`.

1. Buka [GitHub](https://github.com) dan buat repositori baru (misalnya bernama `tomoro-coffee-ios`). Kamu boleh memilih **Private** atau **Public**.
2. Unggah proyek ini ke repositori tersebut dari terminal (PowerShell) di dalam folder proyek:
   ```powershell
   git remote add origin https://github.com/USERNAME_KAMU/tomoro-coffee-ios.git
   git push -u origin main
   ```
3. Buka repositori kamu di browser, lalu klik tab **Actions**.
4. Tunggu proses **Build iOS IPA** selesai (sekitar 2–4 menit hingga tanda centang hijau muncul).
5. Klik hasil build yang selesai, gulir ke bagian **Artifacts**, lalu unduh **TomoroCoffee-iOS-IPA**.
6. Ekstrak file ZIP yang terunduh. Di dalamnya terdapat file **`TomoroCoffee.ipa`**.

---

## Langkah 2: Pasang `TomoroCoffee.ipa` ke iPhone dari Windows

Cara termudah dari Windows adalah memakai **Sideloadly** (gratis):

1. Unduh dan pasang **Sideloadly** dari [sideloadly.io](https://sideloadly.io).
2. Pastikan **iTunes** (versi non-Microsoft Store) dan **iCloud** sudah terpasang di Windows agar iPhone terbaca.
3. Hubungkan iPhone ke komputer Windows memakai kabel USB, lalu ketuk **Percayai (Trust)** di layar iPhone jika muncul.
4. Buka Sideloadly:
   - Seret file `TomoroCoffee.ipa` ke kotak IPA.
   - Masukkan Apple ID kamu.
   - Klik **Start** dan tunggu sampai selesai.
5. Di iPhone, buka **Pengaturan → Umum → VPN & Manajemen Perangkat** (*General → VPN & Device Management*), ketuk Apple ID kamu, lalu pilih **Percayai (Trust)**.
6. Jika iPhone memakai iOS 16 atau lebih baru, aktifkan juga **Pengaturan → Privasi & Keamanan → Mode Pengembang** (*Developer Mode*).
7. Buka aplikasi **Tomoro Coffee** dari layar utama iPhone kamu.

> **Catatan akun Apple gratis:** Apple membatasi aplikasi yang dipasang memakai Apple ID gratis selama **7 hari**. Setelah 7 hari, cukup pasang ulang lewat Sideloadly (atau aktifkan fitur *Wi-Fi auto-refresh* di Sideloadly/AltStore/SideStore) tanpa menghapus data login kamu.

---

## Mengganti Ikon Aplikasi (Opsional)

Jika kamu ingin mengganti ikon aplikasi:
1. Siapkan gambar PNG persegi ukuran **1024 × 1024 piksel** tanpa transparansi.
2. Timpa file `TomoroCoffee/Assets.xcassets/AppIcon.appiconset/AppIcon.png`.
3. `git push` kembali ke GitHub agar file `.ipa` baru otomatis dibuat.
