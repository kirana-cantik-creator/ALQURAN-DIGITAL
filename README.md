# Kirana Baca Al-Qur'an (PWA)

Pembuat: Kirana Cantik. Versi 0.9.

## Cara termudah (dari HP, tanpa membuka ZIP)
1. Buat repositori GitHub publik, mis. `kirana-quran`.
2. Add file > Create new file. Pada kolom nama ketik `.github/workflows/extract-zip.yml`, tempel isi file `extract-zip.yml`, lalu Commit. (Satu kali saja.)
3. Settings > Actions > General > Workflow permissions > pilih "Read and write permissions" > Save.
4. Add file > Upload files > unggah `kirana-quran-pwa.zip` (tanpa dibuka) > Commit.
5. Tunggu workflow "Ekstrak ZIP ke root" selesai di tab Actions (sekitar 1 menit). Isi ZIP otomatis ada di root repo dan ZIP-nya dihapus.
6. Settings > Pages > Branch `main`, folder `/ (root)` > Save. Situs: `https://USERNAME.github.io/NAMA-REPO/`.
7. Di Chrome Android: menu titik tiga > "Instal aplikasi" / "Tambahkan ke layar utama".

Untuk pembaruan berikutnya cukup unggah ZIP baru (langkah 4); file lama ditimpa.

## Tafsir per ayat (sekali jalan, sekitar 70 menit)
Tab Actions > "Ekstrak ZIP ke root" > Run workflow > pilih aksi `tafsir` > Run. Hasilnya `data/tafsir/1.json` sampai `114.json`. Jika berhenti di tengah, jalankan lagi; surah yang sudah ada dilewati.
Sumber: quran.kemenag.go.id (Kemenag RI) melalui api.quran.gading.dev (MIT).

## Murottal
Audio per ayat dari EveryAyah.com, butuh internet. Unduhan offline ada di menu Alat Al-Qur'an > Murottal; jika sumber tidak mengizinkan, pakai tautan unduhan manual di halaman itu.

## Offline
Setelah dibuka sekali dengan internet, teks, terjemahan, doa, tasbih, kuis, catatan, penanda, jadwal sholat, kiblat, dan kalender Hijriyah bisa dipakai tanpa internet. Tombol WhatsApp, GPS, tafsir (sebelum diunduh), dan audio (sebelum diunduh) butuh internet.

## Data
Penanda, catatan, hafalan, dan statistik tersimpan di browser. Cadangkan lewat Profil > Cadangkan dan pulihkan.

## Pengingat
Menu Ibadah > Pengingat. Pengingat hanya berbunyi saat aplikasi sedang terbuka atau masih berjalan di latar belakang; browser HP bisa menidurkan halaman yang tidak aktif.

## Font Arab offline (opsional)
Lihat `fonts/PETUNJUK.txt`. Unggah file font ke folder `fonts/`; tanpa itu aplikasi memakai Google Fonts atau font bawaan perangkat.

## Kontrol murottal di layar kunci
Memakai Media Session API bawaan browser: judul ayat, qari, dan tombol putar, jeda, sebelumnya, berikutnya tampil di notifikasi media HP (tergantung dukungan browser).

## APK Android (opsional, Capacitor)
Untuk pengingat dan adzan yang berbunyi saat aplikasi tertutup.
1. Buat workflow baru di `.github/workflows/build-apk.yml` (isi dari file `build-apk.yml`).
2. Actions > "Bangun APK Android" > Run workflow. Proses sekitar 10 sampai 15 menit.
3. Unduh APK dari bagian Releases di halaman repo, lalu pasang di HP (izinkan sumber tidak dikenal).
Ini APK debug untuk dibagikan langsung, belum untuk Play Store. Skrip pembangunnya ada di `tools/build-apk.sh`. Di APK, pengingat memakai nada notifikasi bawaan HP (bukan suara adzan) dan dijadwalkan 7 hari ke depan; buka aplikasi sesekali untuk memperbarui jadwal.
