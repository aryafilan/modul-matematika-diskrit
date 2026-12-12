# STATE — Modul Matematika Diskrit S1 Matematika

## Tujuan

Mengembangkan modul LaTeX Matematika Diskrit untuk mahasiswa S1 Program Studi Matematika dalam 16 pertemuan. Pertemuan 8 adalah UTS dan pertemuan 16 adalah UAS.

Rosen, *Discrete Mathematics and Its Applications*, edisi ke-8 digunakan hanya sebagai acuan cakupan. Penjelasan, contoh, pembuktian, latihan, dan soal harus ditulis orisinal dalam bahasa Indonesia.

## Standar penulisan modul

Aturan permanen penulisan, audit, dan verifikasi ada di `AGENTS.md`. Bagian berikut mencatat perkembangan dan status pekerjaan, bukan menggantikan pedoman tersebut.

## Peta materi

Catatan sinkronisasi (11 September 2026): pembagian pertemuan mengikuti `PETA_PERKULIAHAN.md` terbaru.

### Pertemuan 1 — 5.1 Induksi Matematika

Materi mencakup pernyataan terbuka dan universal, prinsip induksi, langkah basis, hipotesis induksi, langkah induksi, pembuktian jumlah, dan pembuktian ketaksamaan. Tekankan bahwa bukti induksi membuktikan implikasi \(P(k)\Rightarrow P(k+1)\), bukan hanya mengganti \(n\) dengan \(k+1\).

### Pertemuan 2 — 5.3 Definisi Rekursif dan Induksi Struktural

Sesuai sumber yang diberikan pengguna pada 6 September 2026, pertemuan ini berfokus pada Bagian 5.3: definisi rekursif fungsi dan barisan, Fibonacci, Teorema Lamé, himpunan rekursif, string dan konkatenasi, rumus, pohon berakar dan biner, induksi struktural, serta pengantar induksi yang diperumum. Induksi kuat dan keterurutan baik diberikan sebagai bekal singkat untuk pembuktian Fibonacci, bukan pengembangan lengkap Bagian 5.2 sebagaimana rancangan awal.

Sumber: ``D:\Ngajar\2026 01\01. Matematika Diskrit\`refs\5.3 Rekursif.pdf`` (17 halaman PDF). Materi inti Bagian 5.3 berada pada halaman buku 365–378; latihan dipilih dari halaman 378–381. Sisa latihan Bagian 5.2 di awal PDF dan pembuka Bagian 5.4 di akhir PDF tidak dimasukkan. Semua 13 contoh utama dan kedua teorema bernomor pada sumber tercakup; gambar pohon digambar ulang dengan TikZ. Ilustrasi dekoratif, biografi, dan latihan lanjutan yang tidak dipilih tidak disertakan.

### Pertemuan 3 — 6.1 Dasar-Dasar Pencacahan

Sumber aktif: `refs/pertemuan/P03_Dasar_Dasar_Pencacahan.pdf` (15 halaman PDF), Rosen edisi 8, Bagian 6.1, hlm. 405--419. PDF memuat pembuka Bab 6, materi Bagian 6.1, dan latihan; Bagian 6.2 tidak termasuk. Cakupan mengikuti peta terbaru.

`chapters/pertemuan-03.tex` memuat aturan perkalian dan penjumlahan beserta syaratnya, string, fungsi dan injeksi, subhimpunan, pembagian kasus, pencacahan perulangan, komplemen, inklusi--eksklusi dua himpunan, aturan pembagian, diagram pohon, serta seri pertandingan yang berhenti saat tiga kemenangan. Tersedia 15 latihan mandiri dan metadata header lokal.

Contoh teknis nomor telepon dan IPv4 diadaptasi menjadi model kode dengan batasan. Penyempurnaan 13 September 2026 menambahkan kode biner dengan dua format dan larangan per blok untuk mempertahankan ide penggabungan komplemen, perkalian, dan penjumlahan dari contoh IPv4. Rincian protokol dan klaim biologis pada contoh DNA tidak dibawa ke modul; inti pencacahan alfabet empat simbol dipertahankan. Rumus permutasi/kombinasi dan inklusi--eksklusi umum belum dikembangkan.

Penyempurnaan 13 September 2026 selesai: syarat cakupan seluruh objek pada aturan perkalian, kasus domain/kodomain kosong, pengertian injeksi dan prapeta, perbedaan sedikitnya satu versus tepat satu syarat, serta wording latihan diperjelas. Diagram pohon dirapikan dan digabung dengan penyelesaian. Empat pasangan soal--penyelesaian pendek serta tiap kelompok latihan dijaga utuh dengan opsi kotak lokal; refleksi mengikuti kelompok latihan terakhir. Class global tidak diubah.

Audit matematika, pedagogis, editorial, LaTeX, dan pemeriksaan visual selesai. Enumerasi independen memverifikasi 138 kode dua format, delapan string tanpa `11`, 160 string pada gabungan syarat, 128 pada tepat satu syarat, serta 20 seri pertandingan. Build XeLaTeX melalui skrip proyek berhasil; PDF final `chapters/pertemuan-03.pdf` berjumlah 14 halaman, termasuk sampul. Tidak ada galat LaTeX, referensi belum terdefinisi, placeholder, atau overfull box; warning paket bawaan proyek dan underfull ringan tetap ada tanpa cacat visual. Render audit berada di `build/p03-audit/`. Tidak ada open issue pertemuan 3. Next action: menunggu arahan pengguna untuk pekerjaan berikutnya.

### Pertemuan 4 — 6.2 Prinsip Sarang Merpati

Materi mencakup prinsip sarang merpati, bentuk umumnya, pemilihan objek dan kategori yang tepat, serta penggunaannya dalam pembuktian keberadaan.

Latihan terpisah tersedia pada chapters/pertemuan-04, latihan soal.tex: 10 soal terpilih dari Rosen edisi 8 Bagian 6.2 (nomor 3, 5, 12, 14, 16, 21, 22, 23, 31, 32) yang diadaptasi secara orisinal, masing-masing disertai pembahasan. Audit matematis dan kompilasi XeLaTeX berhasil; PDF latihan berjumlah lima halaman. Istilah pada chapters/pertemuan-04.tex sudah konsisten memakai sarang merpati, tanpa kemunculan rumah merpati.

### Pertemuan 5 — 6.3 Permutasi dan Kombinasi

Materi mencakup permutasi, kombinasi, hubungan keduanya, pemilihan dengan syarat, dan penerapan aturan perkalian. Jelaskan apakah urutan objek diperhatikan atau tidak.

Latihan terpisah tersedia pada `chapters/pertemuan-05, latihan soal.tex`. Dokumen ini memuat seluruh 10 latihan dari modul utama beserta pembahasan yang ringkas dan bertahap. Cakupannya meliputi kasus batas permutasi dan kombinasi, urutan finis dan medali, pemilihan tim dengan jabatan, string biner, susunan blok, metode celah, panitia bersyarat, komplemen, bukti kombinatorial, dan koreksi penghitungan berlebih. Build XeLaTeX berhasil dan pemeriksaan visual seluruh enam halaman menunjukkan setiap pasangan soal–jawaban tetap utuh, tanpa teks atau rumus yang keluar margin.

### Pertemuan 6 — 6.4 Koefisien Binomial dan Identitas

Materi mencakup Teorema Binomial, segitiga Pascal, identitas Pascal, identitas binomial dasar, dan pembuktian kombinatorial.

Audit terhadap `refs/pertemuan/P06_Koefisien_Binomial_dan_Identitas.pdf` selesai. `chapters/pertemuan-06.tex` telah dilengkapi dengan identitas jumlah kuadrat koefisien binomial sebagai akibat Vandermonde serta identitas tongkat hoki beserta syarat, bukti kombinatorial, dan contoh numerik. Seluruh konsep utama Bagian 6.4 kini tercakup secara ringkas; materi sejarah dan biografi pada sumber sengaja tidak dimasukkan.

Latihan terpisah tersedia pada `chapters/pertemuan-06, latihan soal.tex`. Dokumen ini memuat seluruh 10 latihan mandiri dari modul utama dan pembahasan bertahap tentang ekspansi, koefisien suku, keberadaan suku, banyak suku, substitusi pada Teorema Binomial, subhimpunan genap–ganjil, segitiga Pascal, bukti aljabar Identitas Pascal, bukti kombinatorial, dan Vandermonde. Build XeLaTeX serta pemeriksaan visual selesai; modul utama berjumlah sembilan halaman dan modul latihan enam halaman, termasuk sampul masing-masing.

### Pertemuan 7 — 6.5 Permutasi dan Kombinasi yang Diperumum

Penyempurnaan menyeluruh selesai pada 5 Oktober 2026 dengan acuan seluruh Bagian 6.5 Rosen. Modul kini mencakup tabel empat model pemilihan, permutasi dan kombinasi dengan pengulangan, *stars and bars*, persamaan bilangan bulat dengan batas bawah, aplikasi pada lintasan indeks loop, permutasi multiset, serta empat model distribusi berdasarkan keterbedaan objek dan kotak. Kasus kotak identik dilengkapi dengan partisi himpunan, bilangan Stirling jenis kedua beserta rumus lanjutannya, dan partisi bilangan bulat. Rumus inklusi--eksklusi untuk $S(n,j)$ dicantumkan tanpa pembuktian karena materi pembuktiannya baru dibahas pada Pertemuan 11--12.

Dibuat `chapters/pertemuan-07, latihan soal.tex` yang memuat seluruh 15 latihan mandiri dari modul utama. Setiap soal langsung diikuti pembahasan yang menjelaskan pemilihan model, transformasi variabel, faktor penghitungan, atau alasan penghilangan label. Nilai numerik, $S(5,3)$, dan enumerasi partisi diverifikasi secara independen.

Build resmi XeLaTeX dan pemeriksaan visual seluruh halaman selesai. Modul utama berjumlah 13 halaman dan dokumen latihan 8 halaman, termasuk sampul. Log akhir tidak memuat galat, referensi tidak terdefinisi, atau *overfull box*; PDF final tersedia di `chapters/` dan `output/`. Tidak ada isu terbuka untuk revisi ini.

### Pertemuan 8 — UTS

Cakupan UTS adalah Pertemuan 1–7. Soal menguji induksi, definisi rekursif dan induksi struktural, prinsip pencacahan, prinsip sarang merpati, permutasi dan kombinasi, koefisien binomial, serta pencacahan dengan pengulangan.

Pada 12 Oktober 2026 dibuat `chapters/Soal UTS Matematika Diskrit.tex` dari `chapters/Rancangan Soal UTS.MD`. Lembar ujian memuat tiga soal—paritas Fibonacci melalui induksi, kesamaan jumlah kenalan melalui prinsip sarang merpati, dan pencacahan tripel terurut—dengan total 100 poin. Desain mengikuti identitas visual modul dalam palet monokrom, tanpa sampul, dan hasil build resmi berjumlah tepat satu halaman A4. Audit matematis, log kompilasi, dan pemeriksaan visual selesai tanpa galat, referensi belum terdefinisi, atau kotak yang melampaui margin; PDF tersedia di `chapters/` dan `output/`.

### Pertemuan 9 — 8.1 Relasi Rekurensi dan Pemodelannya

Penyempurnaan menyeluruh selesai pada 25 Oktober 2026 dengan acuan lengkap `refs/pertemuan/P09_Relasi_Rekurensi_dan_Pemodelannya.pdf`. Modul kini menjelaskan relasi rekurensi, solusi, orde, kondisi awal, domain indeks, dan langkah pemeriksaan model secara bertahap. Seluruh materi utama Bagian 8.1 tercakup: pertumbuhan berlipat, model kelinci Fibonacci, Menara Hanoi beserta argumen batas bawah dan solusi iteratif, string biner tanpa `00`, kode desimal dengan banyak nol genap, relasi Catalan untuk pengurungan perkalian, serta pemrograman dinamis untuk penjadwalan berbobot.

Bagian algoritma memuat definisi kegiatan kompatibel dan $p(j)$, penurunan relasi optimal $T(j)$, algoritma tabulasi, contoh numerik lengkap, dan cara merekonstruksi satu jadwal optimal. Pengayaan dari latihan sumber merangkum variasi Menara Hanoi empat tiang, relasi Josephus, selisih mundur, dan jumlah maksimum bagian berurutan. Bank soal sumber tidak disalin; 18 latihan orisinal dipilih untuk mewakili kompetensi utama dan pengayaan.

Revisi pedagogis lanjutan pada 25 Oktober 2026 memperinci setiap alasan pembentukan relasi untuk pembaca semester pertama. Ditambahkan contoh tangga dari definisi variabel hingga pemeriksaan kasus kecil, penjelasan eksplisit kapan kasus dijumlahkan atau dibandingkan dengan maksimum, penelusuran nilai dan rekonstruksi jadwal pemrograman dinamis, contoh numerik Josephus, selisih mundur, jumlah maksimum bagian berurutan, serta diagnosis model yang belum lengkap. Diagram Menara Hanoi kini memperlihatkan cakram yang bersentuhan, dengan kelompok n-1 cakram kecil diberi warna pembeda; penurunan H_n=2^n-1 dijabarkan dari substitusi berulang hingga jumlah geometri. Struktur tetap ringkas dalam enam bagian utama dan tidak memuat subsection tunggal.

Audit matematika, pedagogis, editorial, LaTeX, dan visual selesai. Build resmi XeLaTeX berhasil; PDF final berjumlah 21 halaman termasuk sampul dan tersedia di folder chapters serta output. Tidak ada galat kompilasi, referensi belum terdefinisi, placeholder, overfull box, atau kotak materi yang keluar margin. Peringatan paket dan underfull box yang tersisa berasal dari konfigurasi/penataan wajar proyek dan tidak menimbulkan cacat visual.

Pada 25 Oktober 2026, class global moduluin2026 diperbarui dengan needspace untuk menjaga section dan subsection bersama beberapa baris isi pembukanya. Heading yang tidak memiliki ruang cukup di akhir halaman kini otomatis dipindahkan ke halaman berikutnya.

### Pertemuan 10 — 8.2 Penyelesaian Relasi Rekurensi Linear

Penyempurnaan menyeluruh selesai pada 26 Oktober 2026 dengan acuan lengkap `refs/pertemuan/P10_Penyelesaian_Relasi_Rekurensi_Linear.pdf`. Modul kini mencakup definisi dan klasifikasi relasi linear homogen berkoefisien konstan, alasan pembentukan persamaan karakteristik, kombinasi linear solusi, akar berbeda pada orde dua dan orde lebih tinggi, serta aturan lengkap untuk akar berulang hingga multiplisitas tiga.

Bagian relasi linear tak homogen telah ditambahkan secara bertahap: relasi homogen terkait, struktur solusi sebagai jumlah solusi homogen dan satu solusi khusus, aturan tebakan untuk $P(n)s^n$, dan kasus ketika basis $s$ menjadi akar karakteristik. Contoh orisinal mencakup tambahan polinomial, resonansi, dan pemilihan bentuk solusi khusus; latihan serta refleksi telah diperluas agar memeriksa seluruh capaian.

Audit matematis, pedagogis, LaTeX, dan visual selesai. Build resmi XeLaTeX berhasil; PDF final berjumlah 12 halaman termasuk sampul dan tersedia di `chapters/` serta `output/`. Tidak ada galat kompilasi, referensi belum terdefinisi, placeholder, atau *overfull box*. Peringatan *underfull box* yang tersisa berasal dari tata letak sampul dan pemenggalan wajar, tanpa cacat visual.

Dokumen latihan terpisah `chapters/pertemuan-10, latihan soal.tex` telah dibuat. Dokumen ini memuat seluruh 20 latihan dari modul utama, masing-masing langsung diikuti pembahasan bertahap. Cakupannya mencakup klasifikasi relasi, akar berbeda dan akar berulang, relasi berorde lebih tinggi, kondisi awal, verifikasi, kombinasi linier solusi, pemilihan tebakan solusi khusus, resonansi, Fibonacci, jumlah bilangan asli, dan string biner tanpa `00`. Build resmi XeLaTeX dan pemeriksaan visual selesai; PDF latihan berjumlah 15 halaman termasuk sampul. Tidak ada galat kompilasi, referensi belum terdefinisi, atau *overfull box*.

Revisi pedagogis 2 November 2026: alur menuju tebakan $r^n$ kini dimulai dari barisan berasio tetap dan dibedakan dari pemenuhan kondisi awal. Faktor $n$ pada akar ganda diturunkan melalui substitusi $a_n=b_nr^n$ dan selisih berurutan; bagian tak homogen diberi penjelasan selisih dua solusi dan contoh kegagalan tebakan yang bertumpang tindih. Audit sumber, matematika, dan visual representatif selesai. XeLaTeX berhasil membangun PDF 13 halaman tanpa galat, referensi belum terdefinisi, atau overfull box. PDF utama sedang terkunci oleh proses lain; hasil terbaru tersedia sebagai `output/pertemuan-10.baru.pdf`. Next action: tutup pembaca PDF utama dan jalankan ulang skrip build untuk memperbarui nama utama.

Audit ulang latihan Pertemuan 10 pada 2 November 2026: seluruh 20 pasangan soal–pembahasan diperiksa terhadap relasi, kondisi awal, akar karakteristik, dan bentuk solusi. Penjelasan diperjelas pada akar berulang, pemilihan solusi khusus, tambahan polinomial, resonansi akar tunggal/ganda, dan jumlah bilangan asli; latihan terakhir dipadatkan agar tidak menyisakan halaman yatim. Build resmi XeLaTeX berhasil menjadi 15 halaman termasuk sampul, tanpa galat, referensi belum terdefinisi, atau overfull box. PDF terbaru tersimpan di `chapters/` dan `output/`. Tidak ada open issue matematika pada latihan ini.

### Pertemuan 11 — 8.5 Prinsip Inklusi–Eksklusi

Penyempurnaan selesai pada 30 Oktober 2026 dengan acuan seluruh Bagian 8.5 Rosen. Modul kini mencakup intuisi penghitungan ganda, contoh dua himpunan dan komplemen, tabel audit hitungan untuk tiga himpunan, contoh menentukan irisan tiga yang belum diketahui, prinsip umum dengan pembuktian binomial bertahap, banyak suku $2^n-1$, bentuk lengkap empat himpunan, serta pemodelan sifat dan komplemen. Latihan mandiri diperluas menjadi 20 soal bertingkat.

Dibuat `chapters/pertemuan-11, latihan soal.tex` yang memuat seluruh 20 latihan dari modul utama, masing-masing langsung diikuti pembahasan. Cakupan latihannya meliputi gabungan dua sampai empat himpunan, data yang belum diketahui, kelipatan, komplemen, pembuktian, audit rumus salah, string biner, dan konsistensi data. Build resmi XeLaTeX dan pemeriksaan visual selesai; modul utama berjumlah 10 halaman dan dokumen latihan 9 halaman termasuk sampul. Tidak ada galat kompilasi atau *overfull box* pada konten baru.

Penyempurnaan visual pada 30 Oktober 2026 menambahkan dua diagram Venn TikZ orisinal: diagram dua himpunan untuk menampakkan hitung ganda pada irisan dan diagram tiga tahap untuk menelusuri hitungan bagian tengah pada tiga himpunan. Keduanya ditempatkan tepat sebelum penjelasan rumus yang terkait agar berfungsi sebagai jembatan konsep, bukan dekorasi.

Dokumen latihan kemudian diaudit ulang pada 30 Oktober 2026. Pembahasan untuk soal komplemen, pencarian irisan yang belum diketahui, kelipatan dengan tiga pembagi, bukti, dan empat himpunan diperinci dengan urutan model--rumus--substitusi--kesimpulan. Latihan 2 dilengkapi diagram dua himpunan, Latihan 5 dilengkapi diagram tiga himpunan beserta ukuran setiap daerah, dan Latihan 20 diperbaiki agar benar-benar menyajikan data tiga himpunan yang tidak konsisten. Build resmi berhasil; dokumen latihan kini berjumlah 10 halaman fisik termasuk sampul dan pemeriksaan visual halaman berdiagram serta halaman terakhir selesai.

Pembaruan 9 November 2026 — Pertemuan 11: `chapters/pertemuan-11.tex` kini memulai dari himpunan kecil, mengenalkan notasi sebelum rumus, menelusuri hitung ganda serta pembuktian umum secara bertahap, dan memisahkan titik dari label elemen pada diagram Venn. Arah revisi mendukung belajar mandiri mahasiswa semester 1. **Verifikasi:** log build asli proyek `build/pertemuan-11.log` bertanggal 9 November menghasilkan PDF tanpa galat fatal atau overfull box; PDF di `build/` dan salinannya di `chapters/` tersedia. Pemeriksaan visual khusus revisi terbaru belum dicatat. **Isu:** warning urutan `mathtools`/`unicode-math`, `csquotes`, dan PDF string `hyperref` masih tercatat. **Tindak lanjut:** periksa diagram dan halaman padat pada PDF terbaru sebelum menyatakan audit visual final.

### Pertemuan 12 — 8.6 Aplikasi Prinsip Inklusi–Eksklusi

Materi mencakup pencacahan dengan beberapa larangan, solusi bilangan bulat berbatas, fungsi onto, derangement, dan posisi terlarang.

Dokumen `chapters/pertemuan-12, latihan soal.tex` diaudit dan diperkaya pada 30 Oktober 2026. Seluruh 18 pembahasan kini menampilkan alur model--pelanggaran atau komplemen--penghitungan irisan--kesimpulan. Diagram TikZ pada Latihan 2 menunjukkan hubungan semesta solusi tanpa batas dengan dua kelompok pelanggaran. Build resmi berhasil; PDF latihan berjumlah sembilan halaman fisik termasuk sampul, dan pemeriksaan visual halaman berdiagram serta halaman terakhir selesai.

Pembaruan 9 November 2026 — Pertemuan 12: `chapters/pertemuan-12.tex` memuat pengingat *stars and bars*, transformasi variabel untuk batas atas, saringan bilangan prima (gagasan Eratosthenes), fungsi surjektif dari contoh kecil ke rumus umum, *derangement* dari permutasi konkret ke pembuktian, latihan mandiri, serta kunci ringkas. **Riwayat kendala:** penambahan `amssymb` pada jalur `unicode-math` pernah memicu redefinisi simbol; `\square` pernah tidak dikenali. Warning urutan `mathtools`/`unicode-math`, `LastPage` saat build belum lengkap, dan layout nonfatal juga pernah dilaporkan. **Verifikasi terkini:** log build asli proyek `build/pertemuan-12.log` bertanggal 9 November menghasilkan PDF tanpa galat fatal, `LastPage undefined`, atau overfull box; warning urutan paket, `csquotes`, dan beberapa underfull box masih ada. File PDF di `chapters/` tersedia. Pemeriksaan visual khusus revisi terbaru belum dicatat. **Tindak lanjut:** periksa PDF terbaru pada halaman contoh, diagram, dan halaman terakhir; nilai warning layout yang tersisa.

### Pertemuan 13 — 9.1, 9.3 Relasi, Sifat, dan Representasi

Materi kini mencakup relasi biner, sifat refleksif, simetris, antisimetris, dan transitif, invers dan komposisi, serta representasi matriks dan graf berarah. Penutupan relasi dan Warshall tidak lagi termasuk cakupan pertemuan.

Dokumen `chapters/pertemuan-13, latihan soal.tex` diaudit dan diperkaya pada 30 Oktober 2026. Pembahasan 20 latihan kini menelusuri pasangan, saksi sifat, komposisi, operasi relasi, pangkat relasi, penutupan, serta Warshall secara bertahap. TikZ ditambahkan pada Latihan 8 untuk merepresentasikan pasangan sebagai graf berarah. Build resmi berhasil; PDF latihan berjumlah tujuh halaman fisik termasuk sampul dan pemeriksaan visual halaman berdiagram serta halaman terakhir selesai.

Pembaruan 30 November 2026 — Pertemuan 13: `chapters/pertemuan-13.tex` diperjelas untuk mahasiswa semester pertama dengan pengantar konkret tentang pasangan terurut, urutan komposisi, makna pangkat relasi sebagai jalan, cara membaca matriks Boolean dan graf berarah, alasan penutupan transitif, batas panjang jalan pada himpunan berhingga, serta satu tahap Warshall. Cakupan inti tetap mengikuti `PETA_PERKULIAHAN.md` dan Rosen §9.1, §9.3, §9.4; contoh dan uraian baru ditulis orisinal. **Verifikasi:** skrip build resmi XeLaTeX berhasil menghasilkan PDF 9 halaman termasuk sampul di `chapters/` dan `output/`. Log akhir tanpa galat fatal, referensi belum terdefinisi, atau overfull box. Sampul, daftar isi, halaman materi, diagram, dan halaman akhir diperiksa secara visual; pemenggalan judul, catatan, dan rumus yang ditemukan telah dirapikan. Warning paket bawaan proyek dan underfull ringan masih ada tanpa cacat visual. Tidak ada isu terbuka pada revisi Pertemuan 13 ini.

Pembaruan 30 November 2026 — penyesuaian cakupan Pertemuan 13: atas arahan pengguna, bagian penutupan relasi sampai Warshall dihapus dari `chapters/pertemuan-13.tex`. Lima soal terkait dihapus dari latihan mandiri dan lima pasangan soal–pembahasan dihapus dari `chapters/pertemuan-13, latihan soal.tex`; masing-masing kini memuat 15 soal. Sampul, capaian, ringkasan, dan `PETA_PERKULIAHAN.md` telah diselaraskan; Rosen §9.4 dikeluarkan dari cakupan semester dan kisi-kisi UAS. Refleksi lama dihapus karena tidak muat bersama latihan pada halaman akhir. **Verifikasi C:** kedua dokumen berhasil dibangun dengan skrip resmi XeLaTeX; PDF utama 7 halaman dan PDF latihan 6 halaman, termasuk sampul. Log akhir keduanya tidak memuat galat fatal, referensi belum terdefinisi, atau overfull box. Seluruh halaman diperiksa secara visual; setiap pasangan soal–pembahasan latihan berada pada halaman yang sama. Warning paket bawaan proyek dan underfull ringan masih tercatat tanpa cacat visual. Tidak ada isu terbuka pada penyesuaian Pertemuan 13 ini.

Pembaruan 30 November 2026 — penyempurnaan latihan Pertemuan 13: dokumen latihan diperluas dari 15 menjadi 20 pasangan soal–pembahasan. Lima soal tambahan menguji pembacaan empat sifat dari matriks, hasil kali Boolean untuk komposisi, identitas invers komposisi, saksi kegagalan transitivitas, dan perbaikan relasi agar menjadi fungsi. Soal yang semula merujuk contoh tanpa menyatakan datanya dibuat mandiri. Tidak ada soal penutupan relasi atau Warshall yang dimasukkan kembali. **Verifikasi C:** build resmi menghasilkan PDF delapan halaman termasuk sampul; log akhir tanpa galat LaTeX, referensi belum terdefinisi, atau overfull box. Halaman awal, halaman matriks/graf berarah, dan halaman akhir diperiksa secara visual; seluruh 20 soal berada pada halaman yang sama dengan pembahasannya. Tidak ada isu terbuka.

### Pertemuan 14 — 9.5, 9.6 Relasi Ekuivalensi dan Pengurutan Parsial

Materi mencakup relasi ekuivalensi, kelas ekuivalensi dan partisi, pengurutan parsial, keterbandingan, diagram Hasse, serta perbedaan elemen minimal/maksimal dan terkecil/terbesar.

Dokumen `chapters/pertemuan-14, latihan soal.tex` diaudit dan diperkaya pada 30 Oktober 2026. Pembahasan 20 latihan kini menelusuri pembentukan kelas ekuivalensi, partisi, pembuktian POSET, keterbandingan, diagram Hasse, batas, supremum--infimum, dan kisi secara bertahap. Dua diagram Hasse TikZ ditambahkan pada latihan yang memerlukannya. Build resmi berhasil; PDF latihan berjumlah tujuh halaman fisik termasuk sampul dan pemeriksaan visual halaman berdiagram serta halaman terakhir selesai.

### Pertemuan 15 — 10.1–10.6 Teori Graf dan Lintasan Terpendek

Materi mencakup model dan jenis graf; derajat serta kelas graf; representasi dan isomorfisme; jalan, jejak, lintasan, siklus, komponen, dan keterhubungan; Euler dan Hamilton; serta graf berbobot dan algoritma Dijkstra sampai alasan kebenaran, kasus batas, dan kompleksitas sederhana.

Dokumen `chapters/pertemuan-15, latihan soal.tex` diaudit dan diperkaya pada 30 Oktober 2026. Pembahasan latihan kini memperjelas pilihan model graf, pembacaan lingkungan dan derajat, penerapan lemma jabat tangan, pembuktian banyak sisi, pemeriksaan graf bipartit, derajat masuk--keluar, serta subgraf dan multigraf berarah. TikZ ditambahkan untuk model graf sederhana dan multigraf agar makna titik, sisi, dan sisi rangkap dapat dibaca langsung. Build resmi berhasil; PDF latihan berjumlah tujuh halaman fisik termasuk sampul dan pemeriksaan visual halaman awal serta halaman terakhir selesai.

Pembaruan 30 November 2026 — atas permintaan pengguna, `chapters/pertemuan-15.tex` diperluas dari Rosen §10.1–§10.2 menjadi §10.1–§10.6 sampai Dijkstra. Tambahan mencakup kelas graf $P_n$ dan $Q_n$, subgraf terinduksi dan komplemen, pengantar matching/Hall, tiga representasi graf, isomorfisme, keterhubungan, Euler, Hamilton, dan penelusuran Dijkstra langkah demi langkah dengan tabel jarak serta pendahulu. Bukti alasan penetapan, terminasi, kompleksitas $O(n^2)$, bobot nol, titik tak tercapai, dan kontra-contoh bobot negatif dicakup. Latihan utama ditambah dari 20 menjadi 32; dokumen `chapters/pertemuan-15, latihan soal.tex` memuat 32 pasangan soal–pembahasan. `PETA_PERKULIAHAN.md` diselaraskan dengan cakupan baru, sementara planar, coloring, traveling salesperson, algoritma semua-pasangan, dan pohon tetap di luar batas.

**Verifikasi C:** kedua dokumen dibangun dengan skrip resmi XeLaTeX; PDF utama 18 halaman dan PDF latihan 11 halaman, masing-masing termasuk sampul. Log akhir tidak memuat galat LaTeX atau referensi belum terdefinisi. PDF utama memiliki empat overfull hbox kurang dari 1 pt pada elemen sampul; latihan tidak memiliki overfull box. Sampul, daftar isi, halaman kelas/representasi, diagram, tabel Dijkstra, serta halaman latihan dan halaman akhir diperiksa visual; seluruh 32 pasangan latihan–pembahasan terjaga pada halaman yang sama. Perhitungan rute Dijkstra diverifikasi secara independen melalui enumerasi semua lintasan sederhana pada graf contoh: jarak minimum 13 melalui $s,b,a,c,d,t$. Tidak ada isu terbuka untuk revisi ini. Tindakan berikutnya: gunakan cakupan Pertemuan 15 yang baru saat menyusun kisi-kisi UAS jika diminta.

Pembaruan 30 November 2026 — penyempurnaan latihan Pertemuan 15: dokumen latihan diperluas dari 32 menjadi 42 pasangan soal–pembahasan. Sepuluh soal tambahan mencakup matching/Hall, matriks insidensi, isomorfisme eksplisit, klasifikasi jalan–jejak–lintasan, syarat keterhubungan Euler, Hamilton pada $K_{3,3}$, dan empat variasi masalah lintasan berbobot serta Dijkstra. Pembahasan Dijkstra utama kini memuat tabel nilai dan pendahulu pada tiap langkah, seluruh relaksasi, urutan penetapan, dan pemulihan rute. Soal lama yang bergantung pada konteks modul utama dibuat mandiri. **Verifikasi C:** build resmi menghasilkan PDF 16 halaman termasuk sampul; log akhir tanpa galat LaTeX, referensi belum terdefinisi, atau overfull box. Sampul, halaman awal, tabel Dijkstra, bagian pendalaman, dan halaman akhir diperiksa secara visual; seluruh 42 pasangan soal–pembahasan terjaga pada halaman yang sama. Enumerasi lintasan sederhana secara independen mengonfirmasi rute minimum 13 pada graf utama dan 5 pada digraf bobot nol. Tidak ada isu terbuka.

### Pertemuan 16 — UAS

Cakupan UAS adalah pertemuan 9–15. Buat kisi-kisi dan soal tanpa jawaban. Soal perlu menguji pemahaman konsep, penalaran, perhitungan, pembuktian sederhana, dan pemodelan masalah diskrit.

## Status pengerjaan
### Penyempurnaan Pertemuan 5 (28 September 2026)

- Pertemuan 5 ditambah menjadi 12 contoh berpenyelesaian dengan bahasa yang lebih langsung. Contoh baru mencakup susunan penuh, kombinasi yang dapat didaftar, perhitungan kombinasi tanpa membentuk faktorial besar, pembagian kasus, dan metode celah untuk larangan bersebelahan.
- Bukti kombinatorial diperjelas melalui perbedaan bukti bijektif dan pencacahan ganda. Rumus $P(n,r)$ juga diperketat untuk kasus $r=0$ dengan konvensi hasil kali kosong.
- Pasangan contoh--penyelesaian diperiksa secara visual dan pemenggalan yang mengganggu diperbaiki. PDF final berjumlah 10 halaman, termasuk sampul, dan tersedia di `chapters/` serta `output/`.
- Build resmi XeLaTeX selesai tanpa galat, referensi tidak terdefinisi, atau overfull box. Peringatan underfull yang tersisa tidak menimbulkan cacat visual.

### Penyempurnaan Pertemuan 3 dan 4 (21 September 2026)

- Pertemuan 3 diperdalam setelah pemeriksaan ulang Rosen Bagian 6.1: korespondensi satu-satu antara rangkaian pilihan dan objek, identitas global-lokal pada produk Kartesius, kapasitas blok empat simbol, hitungan perulangan sebagai himpunan indeks, serta password dengan panjang bervariasi. Prinsip inti dan contoh lama dipertahankan; tiga pasangan contoh--penyelesaian baru diperiksa agar tidak terpisah halaman.
- Pertemuan 4 dicocokkan ulang dengan seluruh Rosen Bagian 6.2. Ditambahkan bukti kelipatan yang hanya memakai digit 0 dan 1, perancangan kapasitas label, konstruksi dan batas bawah koneksi stasiun kerja--server, jumlah kumulatif untuk hari berurutan, teorema subsekuens monoton beserta bukti dan contoh, serta pengantar Ramsey dengan batas tepat $R(3,3)=6$. Latihan dasar yang berulang dipangkas dan latihan tingkat lanjut ditambahkan.
- Audit matematika, pedagogis, editorial, LaTeX, dan visual selesai. Keduanya berhasil dibangun dengan skrip resmi XeLaTeX tanpa galat, referensi belum terdefinisi, atau overfull box. PDF Pertemuan 3 berjumlah 15 halaman dan Pertemuan 4 berjumlah 11 halaman; salinan final berada di `chapters/` serta `output/`. Render audit sementara berada di `build/p03-p04-source-audit/`.
- Tidak ada isu terbuka untuk revisi ini. Dokumen latihan soal terpisah tidak diubah.

### Latihan Pertemuan 3 (14 September 2026)

- Revisi pembahasan: seluruh 30 solusi diperjelas dengan alasan pemilihan metode, asal faktor, pola posisi, contoh penghitungan ganda, dan kasus batas. Soal, seluruh anak soal, serta diagram dipertahankan. Struktur LaTeX diperiksa kembali tanpa compile/build; tata letak PDF belum diverifikasi.

- Dibuat `chapters/pertemuan-03, latihan soal.tex`, mengikuti class, konfigurasi, cover, nomor latihan otomatis, serta pasangan environment `latihan` dan `jawab` pada latihan Pertemuan 2.
- Berisi seluruh 30 soal terpilih beserta pembahasan: nomor sumber 1, 3, 8, 12, 14, 16, 18, 22, 23, 25, 26, 31, 32, 33, 34, 35, 37, 40, 41, 44, 46, 50, 54, 57, 66, 68, 70, 75, 76, 77. Seluruh 62 anak soal dipertahankan dan dibahas; nomor sumber ditampilkan pada setiap latihan.
- Sumber pemilihan: PDF P03 di `refs/pertemuan/` dan screenshot yang dilampirkan pengguna, termasuk soal 77. Adaptasi bahasa menjaga data dan syarat pencacahan; asumsi alfabet, pengulangan, serta kelompok saling lepas diperjelas.
- Pembahasan menekankan model objek, posisi bebas, pembagian kasus, komplemen, irisan, dan jumlah representasi. Kasus batas soal 14 dan 37 dijelaskan. Bukti 75 dan 76 diperiksa. Pohon lengkap diberikan untuk 66 dan 70; pohon kasus pada 68 merangkum kelompok lintasan dengan banyak urutan yang dinyatakan secara eksplisit.
- Audit matematika, pedagogis, editorial, dan sintaks LaTeX selesai. Enumerasi independen memverifikasi hitungan bilangan, string, fungsi biner pada kasus kecil, serta seri 70 urutan. Environment, kurung, dan delimiter matematika seimbang; tidak ada placeholder.
- Tidak dilakukan compile/build atau pemeriksaan visual PDF sesuai instruksi pengguna. Status tata letak belum diverifikasi. Next action: pengguna mengompilasi sumber latihan dan memilih 20 dari 30 soal bila diperlukan.


### Penyempurnaan Pertemuan 3 (13 September 2026)

- Selesai sesuai PDF sumber di `refs/pertemuan/`; uraian, notasi, contoh gabungan aturan, latihan, dan diagram diperbaiki.
- Kompilasi dan pemeriksaan visual selesai. PDF di `chapters/` berhasil diperbarui dan sama dengan hasil build.
- Tidak ada open issue atau pekerjaan wajib tersisa untuk revisi ini.

### Referensi per pertemuan (11 September 2026)

- Ditambahkan `tools/split_referensi.py` dan `metadata/referensi_pertemuan.json` untuk membentuk PDF sumber Rosen edisi ke-8 per pertemuan dari `PETA_PERKULIAHAN.md`.
- Hasil berada di `refs/pertemuan/` untuk P01--P07 dan P09--P15. P13 hanya memuat Bagian 9.1, 9.3, dan 9.4; Bagian 9.2 tidak disertakan sesuai cakupan.
- Jalankan ulang seluruh pemotongan dengan `python tools/split_referensi.py`, atau satu pertemuan dengan misalnya `python tools/split_referensi.py --meeting 13`.

### Modul Pertemuan 3--7 (11 September 2026)

- Pertemuan 3--7 disusun mengikuti cakupan terbaru `PETA_PERKULIAHAN.md`: dasar pencacahan, prinsip sarang merpati, permutasi dan kombinasi, koefisien binomial, serta pencacahan yang diperumum.
- Setiap modul memuat capaian pembelajaran, alur konsep, contoh, aktivitas atau pemantik, ringkasan, latihan mandiri, dan refleksi.
- Semua dokumen berhasil dibangun dengan XeLaTeX. Log akhir tidak memuat galat LaTeX, referensi tidak terdefinisi, atau kotak yang melampaui margin. Sampul, daftar isi, halaman materi representatif, dan halaman terakhir telah diperiksa secara visual.

### Modul Pertemuan 8--15 (11 September 2026)

- Pertemuan 8 disusun sebagai UTS dengan kisi-kisi, bobot, petunjuk, dan delapan soal tanpa jawaban yang mencakup Pertemuan 1--7.
- Pertemuan 9--15 mengikuti cakupan terbaru `PETA_PERKULIAHAN.md`: pemodelan dan penyelesaian relasi rekurensi, prinsip serta aplikasi inklusi--eksklusi, relasi dan penutupannya, relasi ekuivalensi dan POSET, serta pengantar teori graf.
- Setiap modul materi memuat capaian, pengantar atau pemantik, definisi dan hasil formal, contoh berpenyelesaian, aktivitas, ringkasan, latihan mandiri, dan refleksi. Diagram relasi, Hasse, dan graf digambar dengan TikZ.
- Seluruh dokumen dibangun dengan XeLaTeX dan diperiksa melalui render PDF. Log akhir tidak memuat galat LaTeX, referensi tidak terdefinisi, atau kotak yang melampaui margin.

### Varian Pertemuan 2 — Astra2 (7 September 2026)

- Dibuat `chapters/pertemuan-02-versi-astra2.tex` sebagai naskah mandiri baru dari PDF `5.3 Rekursif.pdf`, dengan class dan pola pembuka Pertemuan 1. Varian lain tidak diubah.
- Cakupan: fungsi rekursif, Fibonacci dan batas pertumbuhannya, Teorema Lamé beserta bukti, himpunan dan string, tata bentuk rumus, tiga konstruksi pohon, induksi struktural beserta aplikasi, dan induksi leksikografis. Latihan dipilih dan diadaptasi sesuai cakupan tersebut.
- Koreksi notasi sumber hlm. 377: perbandingan leksikografis ditulis sebagai urutan ketat; pernyataan adanya elemen terkecil dibatasi pada himpunan tak kosong. Substansi argumen sumber dipertahankan.
- Pemeriksaan sumber, matematika, alur bahasa, struktur environment, kurung kurawal, dan label/referensi dilakukan. Tidak dikompilasi atas instruksi pengguna; tata letak PDF belum diverifikasi. Gambar hasil pembacaan sumber disimpan di `build/astra2-source/`.


### Revisi Latihan UAS (12 Desember 2026)

- Seluruh 20 latihan dan pembahasan pada `chapters/Latihan UAS Matematika Diskrit 2026.tex` diganti dengan versi yang lebih mudah untuk mahasiswa semester pertama. Empat kelompok tetap masing-masing berisi lima soal: relasi rekurensi, inklusi--eksklusi, relasi dan representasinya, serta teori graf. Pertemuan 14 (relasi ekuivalensi dan pengurutan parsial) tetap tidak diujikan dalam paket latihan.
- Soal menggunakan kasus kecil, pertanyaan langsung, hitungan sederhana, diagram graf, dan pembahasan bertahap. Penyelesaian rekurensi linier, aplikasi inklusi--eksklusi, sifat dan komposisi relasi, serta Dijkstra tetap tercakup. Tidak ada perubahan class atau peta perkuliahan.
- Pemeriksaan naskah: 20 environment latihan dan 20 pembahasan, lima per bagian, nesting environment seimbang; perhitungan, pasangan relasi, derajat, lintasan, dan tabel Dijkstra diperiksa secara matematis. Commit sumber: [f257d1e](https://github.com/aryafilan/modul-matematika-diskrit/commit/f257d1ea8af6462650fb30c8b73729f76ffa30df).
- [Build GitHub Actions](https://github.com/aryafilan/modul-matematika-diskrit/actions/runs/48990626028) terpantau sedang berjalan saat pemeriksaan. PDF terbaru, log akhir, dan visual belum diverifikasi; jangan menganggap PDF lama sudah sesuai revisi. Next action: periksa hasil build dan PDF baru, kemudian gunakan paket sebagai dasar penyusunan soal UAS jika disetujui pengguna.


### Penambahan Latihan HOTS UAS (13 Desember 2026)

- Ditambahkan masing-masing dua soal HOTS pada Relasi dan Teori Graf tanpa mengganti 20 soal sebelumnya. Jumlah baru: 24 soal dengan pembahasan (5, 5, 7, 7). HOTS menguji minimalitas penambahan pasangan untuk transitivitas, contoh tandingan simetri komposisi, minimalitas penambahan sisi untuk sirkuit Euler, dan batas bobot sisi agar jarak terpendek berkurang. Semua soal memakai objek kecil dan perhitungan manual.
- Pemeriksaan struktur: 24 soal dan 24 pembahasan, empat soal berlabel HOTS, environment dan kurung kurawal seimbang. Audit matematis mencakup enumerasi seluruh kemungkinan penambahan pasangan (minimum 3) dan sisi (minimum 2), pemeriksaan komposisi, serta perbandingan empat lintasan (bobot maksimum sisi baru 3).
- Source terverifikasi pada [commit 3c58614](https://github.com/aryafilan/modul-matematika-diskrit/commit/3c58614f2cf95da913845a6811166d3c357c3d96). [Build PDF](https://github.com/aryafilan/modul-matematika-diskrit/actions/runs/49024907808) sedang berjalan saat diperiksa. PDF dan visual hasil revisi belum diverifikasi. Next action: periksa hasil build dan tata letak PDF versi 24 soal.


### Pembatasan Rekurensi Homogen dan Penambahan HOTS (13 Desember 2026)

- Keputusan pengguna: materi rekurensi untuk UAS hanya mencakup relasi homogen. Latihan tak homogen dan pembahasannya dihapus; dua latihan HOTS baru ditempatkan pada akhir bagian Relasi Rekurensi. Cakupan modul pertemuan reguler tidak diubah.
- Latihan 5 menguji apakah satu barisan dapat dihasilkan oleh lebih dari satu relasi rekurensi homogen berorde dua, termasuk pembuktian syarat perlu dan cukup. Latihan 6 menguji pemilihan nilai awal agar seluruh suku suatu barisan dengan akar karakteristik berulang tetap positif.
- Jumlah terkini 25 soal dan 25 pembahasan (6 rekurensi, 5 inklusi–eksklusi, 7 relasi, 7 graf); enam soal berlabel HOTS. Ketiga bagian selain rekurensi tetap identik. Sampul dan pengantar diperbarui.
- Verifikasi: pembuktian analitis kedua soal, pemeriksaan numerik independen terhadap beberapa koefisien dan nilai awal termasuk kasus batas, pemeriksaan jumlah soal serta keseimbangan environment dan kurung kurawal LaTeX. Source dibaca ulang pada [commit ee00528](https://github.com/aryafilan/modul-matematika-diskrit/commit/ee00528f123f08279dcf0901f522e599f1cf72bb).
- [Build PDF](https://github.com/aryafilan/modul-matematika-diskrit/actions/runs/49026486184) berstatus pending saat diperiksa. PDF dan tata letak versi 25 soal belum diverifikasi. Next action: periksa hasil build dan visual PDF terbaru.

### Daftar pertemuan

- [ ] Struktur proyek dan gaya LaTeX ditentukan.
- [x] Pertemuan 1 selesai.
- [x] Pertemuan 2 selesai sesuai cakupan PDF 5.3 (6 September 2026).
- [x] Pertemuan 3 selesai dan terverifikasi.
- [x] Pertemuan 4 selesai dan terverifikasi.
- [x] Pertemuan 5 selesai dan terverifikasi.
- [x] Pertemuan 6 selesai dan terverifikasi.
- [x] Pertemuan 7 selesai dan terverifikasi.
- [x] Pertemuan 8 — UTS selesai dan terverifikasi.
- [x] Pertemuan 9 selesai dan terverifikasi.
- [x] Pertemuan 10 selesai dan terverifikasi.
- [ ] Pertemuan 11 — build asli 9 November berhasil; audit visual revisi terbaru belum tercatat.
- [ ] Pertemuan 12 — build asli 9 November berhasil; audit visual revisi terbaru belum tercatat.
- [x] Pertemuan 13 selesai dan terverifikasi.
- [x] Pertemuan 14 selesai dan terverifikasi.
- [x] Pertemuan 15 selesai dan terverifikasi.
- [ ] Pertemuan 16 — UAS selesai.

