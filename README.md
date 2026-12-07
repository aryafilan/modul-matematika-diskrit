# Modul Matematika Diskrit 2026

Proyek mandiri untuk bahan ajar Matematika Diskrit Program Studi Matematika UIN Maulana Malik Ibrahim Malang. Proyek ini terpisah dari `Modul Kalkulus 1 2026`; tidak ada berkas Kalkulus yang diubah.

## Landasan materi

Urutan topik mengacu pada cakupan *Discrete Mathematics and Its Applications*, edisi ke-8, karya Kenneth H. Rosen. Semua uraian, contoh, dan latihan yang ditambahkan ke proyek ini harus ditulis orisinal; buku dipakai sebagai peta materi dan rujukan, bukan untuk disalin.

## Struktur

- `AGENTS.md`: aturan penulisan, audit, dan verifikasi modul.
- `PETA_PERKULIAHAN.md`: peta akademik, urutan, dan batas cakupan.
- `STATE.md`: riwayat, status terkini, isu terbuka, dan tindakan berikutnya.
- `chapters/`: dokumen LaTeX mandiri untuk 14 pertemuan materi serta UTS (8) dan UAS (16).
- `build/`: artefak sementara hasil kompilasi setiap pertemuan.
- `config/metadata.tex`: identitas modul.
- `config/kompatibilitas-diskrit.tex`: paket dan makro khusus Matematika Diskrit.
- `class/` dan `assets/`: desain Modul UIN 2026 dan aset pendukung.
- `refs/`: RPS, catatan pengajar, dan sumber yang berizin untuk dipakai.

## Kompilasi

Setiap pertemuan dibangun secara mandiri; proyek ini tidak memakai `main.tex`.

Di VS Code, buka file pertemuan di `chapters/`, lalu jalankan recipe **build pertemuan aktif**. Recipe ini menjalankan XeLaTeX, menyimpan seluruh berkas sementara dan PDF di `build/`, kemudian menyalin PDF final ke `chapters/` dan `output/`. Nama versi seperti `pertemuan-02.pakai astra.tex` juga didukung.

Dari Command Prompt atau terminal VS Code, jalankan misalnya:

```bat
scripts\build-pertemuan.cmd chapters\pertemuan-02.tex
```

Gunakan recipe atau skrip tersebut agar file bantu (`.aux`, `.toc`, `.log`, `.out`, `.synctex.gz`, dan lainnya) tetap berada di `build/`. Setelah build berhasil, PDF disalin ke `chapters/` dan juga ke `output/`; folder `output/` dibuat otomatis bila belum ada. Menjalankan `xelatex` langsung tanpa opsi direktori keluaran dapat membuat file bantu di samping sumber. File bantu di `build/` dipertahankan untuk kompilasi berikutnya; gambar pemeriksaan sementara juga ditempatkan di dalam `build/`.

Untuk membangun semua dokumen mandiri di folder chapters, termasuk berkas latihan, jalankan dari root proyek:

    scripts\build-semua-chapters.bat

Batch ini melewati berkas konfigurasi dan template, melanjutkan kompilasi meskipun satu dokumen gagal, lalu melaporkan jumlah berhasil dan gagal. PDF dari setiap build yang berhasil disalin ke folder output. Jika nama PDF tujuan sedang dikunci aplikasi pembaca, skrip menyimpan hasil terbaru di output dengan akhiran .baru.pdf dan tetap melaporkan kegagalan penyalinan ke nama utama. Tutup PDF yang dikunci lalu jalankan ulang batch untuk memperbarui nama utama.

## Header pertemuan

Identitas pada header dapat diatur langsung di setiap file `.tex`. Letakkan perintah berikut setelah `\input{konfigurasi-mandiri}` dan sebelum `\begin{document}`:

```tex
\judulmodul{Matematika Diskrit}
\sesi{Pertemuan 1}
\topik{Induksi Matematika}
```

Untuk Pertemuan 2, gunakan:

```tex
\judulmodul{Matematika Diskrit}
\sesi{Pertemuan 2}
\topik{Definisi Rekursif dan Induksi Struktural}
```

`\judulmodul` mengubah baris besar, sedangkan `\sesi` dan `\topik` membentuk baris kecil dengan format `sesi -- topik`. Nilai di `config/metadata.tex` adalah nilai awal bersama; perintah dalam file pertemuan hanya menimpa nilai untuk dokumen tersebut.

## Status proyek

Peta mencakup 16 pertemuan: 14 pertemuan materi, UTS pada Pertemuan 8, dan UAS pada Pertemuan 16. Modul materi dan berkas ujian telah tersedia. Untuk status verifikasi terbaru setiap revisi, pekerjaan tertunda, dan tindakan berikutnya, lihat `STATE.md`; gunakan `PETA_PERKULIAHAN.md` untuk cakupan dan `AGENTS.md` untuk standar pengerjaan.

## TriNexus Academy — keputusan 7 Desember 2026

GitHub adalah satu-satunya penyimpanan proyek (`aryafilan/modul-matematika-diskrit`, branch `main`). Notion dan Google Drive: NOT_USED. Struktur di atas menggambarkan proyek lokal asal; impor ke GitHub belum lengkap. Periksa berkas yang benar-benar tersedia sebelum melakukan kompilasi atau menyatakan impor selesai. Jangan memublikasikan potongan buku rujukan tanpa izin yang sesuai.
