# Peta Perkuliahan Matematika Diskrit 2026

## 1. Identitas Mata Kuliah

- **Mata kuliah:** Matematika Diskrit
- **Program studi:** Matematika
- **Sasaran:** Mahasiswa Semester 1
- **Jumlah pertemuan:** 16
- **Pertemuan efektif materi:** 14
- **UTS:** Pertemuan 8
- **UAS:** Pertemuan 16
- **Referensi utama:** Kenneth H. Rosen, *Discrete Mathematics and Its Applications*, 8th Edition
- **Fungsi file ini:** Menjadi peta akademik utama untuk menentukan urutan, cakupan, dan hubungan antarmateri setiap pertemuan.

---

## 2. Prinsip Penyusunan Perkuliahan

Peta ini tidak dimaksudkan untuk menghabiskan seluruh isi Rosen. Materi dipilih dengan mempertimbangkan bahwa mahasiswa masih berada pada **semester pertama Program Studi Matematika**.

Prioritas utama adalah membangun fondasi berikut secara bertahap:

1. kemampuan membaca dan menulis bukti;
2. kemampuan memahami definisi rekursif dan struktur diskrit;
3. kemampuan berpikir kombinatorial;
4. kemampuan memodelkan pola dengan relasi rekurensi;
5. kemampuan memahami struktur relasional;
6. pengenalan awal terhadap teori graf sebagai salah satu objek utama matematika diskrit.

Prinsip utama:

> **Fondasi konsep lebih penting daripada jumlah bab yang selesai.**

Karena itu, beberapa bagian Rosen sengaja tidak dijadikan pertemuan tersendiri jika terlalu teknis, terlalu komputasional, atau kurang prioritas untuk mahasiswa Matematika semester 1.

---

## 3. Struktur Besar Semester

### Blok I — Pembuktian dan Rekursi
**Pertemuan 1–2**

Mahasiswa mulai dari cara membuktikan pernyataan tak hingga melalui induksi, lalu bergerak ke cara membangun objek secara rekursif dan membuktikan sifat struktur tersebut melalui induksi struktural.

> **induksi matematika → definisi rekursif → induksi struktural**

### Blok II — Kombinatorika Dasar
**Pertemuan 3–7**

Mahasiswa mempelajari bagaimana menghitung banyak objek diskrit melalui prinsip pencacahan, prinsip sarang merpati, permutasi, kombinasi, koefisien binomial, serta bentuk yang diperumum.

> **aturan pencacahan → pigeonhole → permutasi/kombinasi → binomial → generalisasi**

### Blok III — Rekurensi dan Pencacahan dengan Batasan
**Pertemuan 9–12**

Mahasiswa menggunakan relasi rekurensi sebagai model pola diskrit, mempelajari penyelesaian relasi rekurensi linear sederhana, lalu beralih ke prinsip inklusi–eksklusi untuk pencacahan dengan overlap atau larangan.

> **pemodelan rekurensi → penyelesaian rekurensi → inklusi–eksklusi → aplikasi**

### Blok IV — Struktur Relasional dan Graf
**Pertemuan 13–15**

Mahasiswa mempelajari relasi sebagai struktur matematis dan cara merepresentasikannya, kemudian melihat dua kelas penting relasi—relasi ekuivalensi dan pengurutan parsial—sebelum dikenalkan pada graf sebagai objek diskrit tersendiri.

> **relasi → representasi → ekuivalensi/POSET → graf**

---

## 4. Peta Pertemuan 1–16

| Pertemuan | Materi | Rosen 8e | Status |
|---:|---|---|---|
| **1** | **Induksi Matematika** | **§5.1 Mathematical Induction** | Inti |
| **2** | **Definisi Rekursif dan Induksi Struktural** | **§5.3 Recursive Definitions and Structural Induction** | Inti |
| **3** | **Dasar-Dasar Pencacahan** | **§6.1 The Basics of Counting** | Inti |
| **4** | **Prinsip Sarang Merpati** | **§6.2 The Pigeonhole Principle** | Inti |
| **5** | **Permutasi dan Kombinasi** | **§6.3 Permutations and Combinations** | Inti |
| **6** | **Koefisien Binomial dan Identitas** | **§6.4 Binomial Coefficients and Identities** | Inti |
| **7** | **Permutasi dan Kombinasi yang Diperumum** | **§6.5 Generalized Permutations and Combinations** | Inti |
| **8** | **UTS** | Pertemuan 1–7 | Evaluasi |
| **9** | **Relasi Rekurensi dan Pemodelannya** | **§8.1 Applications of Recurrence Relations** | Inti |
| **10** | **Penyelesaian Relasi Rekurensi Linear** | **§8.2 Solving Linear Recurrence Relations** | Inti |
| **11** | **Prinsip Inklusi–Eksklusi** | **§8.5 Inclusion–Exclusion** | Inti |
| **12** | **Aplikasi Prinsip Inklusi–Eksklusi** | **§8.6 Applications of Inclusion–Exclusion** | Inti |
| **13** | **Relasi, Sifat, dan Representasi** | **§9.1 dan §9.3** | Inti |
| **14** | **Relasi Ekuivalensi dan Pengurutan Parsial** | **§9.5–§9.6** | Inti |
| **15** | **Teori Graf dan Lintasan Terpendek** | **§10.1–§10.6 (sampai Dijkstra)** | Inti |
| **16** | **UAS** | Pertemuan 9–15 | Evaluasi |

---

## 5. Detail Setiap Pertemuan

### Pertemuan 1 — Induksi Matematika

**Referensi Rosen:** §5.1 *Mathematical Induction*

**Ide besar:** Mahasiswa memahami bagaimana membuktikan pernyataan yang berlaku untuk tak hingga banyak nilai melalui satu rantai argumen deduktif.

**Capaian utama:**
1. menuliskan klaim dalam bentuk proposisi \(P(n)\);
2. menentukan domain dan basis yang tepat;
3. membedakan basis, hipotesis induksi, dan langkah induksi;
4. menyusun bukti induksi yang sahih;
5. mengenali bukti induksi yang tidak lengkap atau keliru;
6. memahami hubungan induksi dengan prinsip keterurutan baik.

**Cakupan inti:**
- proposisi \(P(n)\);
- basis induksi;
- hipotesis induksi;
- langkah induksi;
- prinsip induksi matematika;
- prinsip keterurutan baik sebagai justifikasi;
- pemilihan basis sesuai domain;
- aplikasi pada jumlah, ketaksamaan, keterbagian, himpunan, dan argumen kombinatorial sederhana.

**Miskonsepsi penting:**
- memeriksa beberapa kasus bukan bukti;
- hipotesis induksi bukan asumsi bahwa seluruh teorema benar;
- basis tidak selalu \(n=1\);
- implikasi \(P(k)\Rightarrow P(k+1)\) harus dibuktikan untuk \(k\) sebarang.

---

### Pertemuan 2 — Definisi Rekursif dan Induksi Struktural

**Referensi Rosen:** §5.3 *Recursive Definitions and Structural Induction*

**Ide besar:** Objek dapat didefinisikan dengan kasus dasar dan aturan pembentukan. Struktur definisi itu kemudian menentukan bentuk induksi yang digunakan untuk membuktikan sifatnya.

**Capaian utama:**
1. mengidentifikasi basis dan langkah rekursif;
2. memeriksa apakah definisi rekursif benar-benar menentukan objek;
3. menghitung nilai fungsi/barisan rekursif;
4. menyusun definisi rekursif;
5. mendefinisikan himpunan, string, formula, dan pohon secara rekursif;
6. menggunakan induksi struktural;
7. mengenali definisi yang tidak well-defined.

**Cakupan inti:**
- definisi rekursif fungsi;
- kecukupan nilai awal;
- Fibonacci;
- hubungan rekursi dan induksi kuat;
- Teorema Lamé sebagai contoh hubungan rekursi dengan algoritma Euclid;
- himpunan rekursif dan aturan pembatas;
- string dan konkatenasi;
- formula yang tersusun dengan baik;
- pohon berakar dan pohon biner;
- prinsip induksi struktural;
- pengantar induksi pada struktur yang lebih umum.

**Benang merah:**

> **Definisi rekursif menjelaskan bagaimana objek dibangun; induksi struktural mengikuti proses pembangunan tersebut.**

---

### Pertemuan 3 — Dasar-Dasar Pencacahan

**Referensi Rosen:** §6.1 *The Basics of Counting*

**Ide besar:** Persoalan diskrit dapat dihitung dengan memecah proses menjadi tahap-tahap yang jelas dan memastikan setiap objek dihitung tepat satu kali.

**Capaian utama:**
1. menggunakan aturan penjumlahan dan perkalian;
2. mengenali kapan kasus harus dipisahkan;
3. menyusun model pencacahan sederhana;
4. menghindari double counting.

**Cakupan inti:**
- product rule;
- sum rule;
- penggabungan beberapa tahap pencacahan;
- pembagian kasus;
- counting tree sederhana;
- contoh string, kode, pilihan, dan susunan sederhana.

**Pertanyaan kunci:**

> **Objek apa yang sedang dihitung dan mengapa setiap objek dihitung tepat satu kali?**

---

### Pertemuan 4 — Prinsip Sarang Merpati

**Referensi Rosen:** §6.2 *The Pigeonhole Principle*

**Ide besar:** Informasi tentang banyak objek dan banyak tempat dapat memaksa keberadaan suatu pola tanpa perlu mengetahui objek mana yang memenuhi pola tersebut.

**Capaian utama:**
1. menyatakan prinsip sarang merpati;
2. menggunakan bentuk umum prinsip sarang merpati;
3. memilih “merpati” dan “sarang” dengan tepat;
4. menggunakannya sebagai metode pembuktian keberadaan.

**Cakupan inti:**
- pigeonhole principle;
- generalized pigeonhole principle;
- aplikasi pada pembagian objek;
- aplikasi bilangan dan sisa modulo sederhana;
- pemilihan dari himpunan;
- persoalan ekstrem sederhana.

---

### Pertemuan 5 — Permutasi dan Kombinasi

**Referensi Rosen:** §6.3 *Permutations and Combinations*

**Ide besar:** Perbedaan antara “memilih” dan “menyusun” menentukan apakah urutan memengaruhi hasil pencacahan.

**Capaian utama:**
1. membedakan permutasi dan kombinasi;
2. menggunakan \(P(n,r)\) dan \(inom nr\);
3. menerjemahkan persoalan menjadi model kombinatorial;
4. menjelaskan mengapa suatu rumus sesuai dengan masalah.

**Cakupan inti:**
- permutasi;
- \(r\)-permutasi;
- kombinasi;
- \(r\)-kombinasi;
- hubungan permutasi dan kombinasi;
- pemilihan dengan syarat;
- penggabungan dengan aturan perkalian.

---

### Pertemuan 6 — Koefisien Binomial dan Identitas

**Referensi Rosen:** §6.4 *Binomial Coefficients and Identities*

**Ide besar:** Koefisien binomial mempunyai makna aljabar sekaligus kombinatorial.

**Capaian utama:**
1. menggunakan Teorema Binomial;
2. membaca segitiga Pascal;
3. menggunakan identitas dasar koefisien binomial;
4. membuktikan identitas sederhana secara kombinatorial.

**Cakupan inti:**
- Teorema Binomial;
- koefisien \(inom nk\);
- segitiga Pascal;
- identitas Pascal;
- identitas binomial dasar;
- pembuktian kombinatorial.

**Penekanan:** Materi ini menjadi jembatan antara pencacahan dan pembuktian.

---

### Pertemuan 7 — Permutasi dan Kombinasi yang Diperumum

**Referensi Rosen:** §6.5 *Generalized Permutations and Combinations*

**Ide besar:** Ketika objek dapat berulang atau beberapa objek identik, permutasi dan kombinasi dasar perlu diperluas.

**Capaian utama:**
1. menghitung permutasi dengan objek identik;
2. menghitung kombinasi dengan pengulangan;
3. memodelkan distribusi objek identik;
4. membedakan model pencacahan yang tampak serupa.

**Cakupan inti:**
- permutasi dengan pengulangan;
- permutasi multiset;
- kombinasi dengan pengulangan;
- distribusi objek identik;
- stars and bars bila sesuai sumber;
- persamaan bilangan bulat tak negatif sederhana.

---

### Pertemuan 8 — UTS

**Cakupan:** Pertemuan 1–7.

**Kompetensi yang dievaluasi:**
- bukti induksi;
- definisi rekursif;
- induksi struktural sederhana;
- prinsip pencacahan;
- pigeonhole;
- permutasi dan kombinasi;
- koefisien binomial;
- pencacahan dengan pengulangan.

**Prinsip:** Ujian tidak didominasi perhitungan mekanis. Sertakan soal pemilihan metode, penjelasan alasan, deteksi kesalahan, atau pembuktian.

---

### Pertemuan 9 — Relasi Rekurensi dan Pemodelannya

**Referensi Rosen:** §8.1 *Applications of Recurrence Relations*

**Ide besar:** Relasi rekurensi mendeskripsikan besaran yang nilainya bergantung pada nilai sebelumnya.

**Capaian utama:**
1. mengenali relasi rekurensi;
2. menentukan kondisi awal;
3. membangun recurrence dari suatu proses;
4. menghitung beberapa suku awal;
5. memahami hubungan model diskrit dan recurrence.

**Cakupan inti:**
- definisi relasi rekurensi;
- kondisi awal;
- Fibonacci sebagai model;
- Tower of Hanoi;
- recurrence dari proses diskrit;
- perbedaan definisi rekursif dengan masalah penyelesaian recurrence.

**Catatan:** P2 fokus pada *bagaimana objek didefinisikan secara rekursif*; P9 fokus pada *bagaimana recurrence digunakan sebagai model*.

---

### Pertemuan 10 — Penyelesaian Relasi Rekurensi Linear

**Referensi Rosen:** §8.2 *Solving Linear Recurrence Relations*

**Ide besar:** Relasi rekurensi linear tertentu dapat diubah menjadi masalah aljabar melalui persamaan karakteristik.

**Capaian utama:**
1. mengenali recurrence linear homogen dengan koefisien konstan;
2. membentuk persamaan karakteristik;
3. memperoleh solusi dari akar karakteristik;
4. memakai kondisi awal;
5. memverifikasi solusi.

**Cakupan inti:**
- linear homogeneous recurrence relations;
- characteristic equation;
- akar berbeda;
- akar berulang sederhana jika waktu memungkinkan;
- initial conditions;
- verifikasi solusi.

**Batas kedalaman:** Fokus pada orde rendah dan contoh yang menjelaskan metode.

---

### Pertemuan 11 — Prinsip Inklusi–Eksklusi

**Referensi Rosen:** §8.5 *Inclusion–Exclusion*

**Ide besar:** Ketika beberapa kelompok overlap, penjumlahan langsung menghasilkan double counting. Prinsip inklusi–eksklusi memperbaikinya secara sistematis.

**Capaian utama:**
1. menjelaskan sumber double counting;
2. menggunakan PIE untuk dua dan tiga himpunan;
3. memahami bentuk umum PIE;
4. menerjemahkan masalah ke bahasa himpunan.

**Cakupan inti:**
- dua himpunan;
- tiga himpunan;
- bentuk umum PIE;
- interpretasi tanda tambah dan kurang;
- banyak objek yang memenuhi sedikitnya satu sifat;
- penggunaan komplemen.

---

### Pertemuan 12 — Aplikasi Prinsip Inklusi–Eksklusi

**Referensi Rosen:** §8.6 *Applications of Inclusion–Exclusion*

**Ide besar:** PIE dapat menghitung objek yang harus menghindari beberapa kondisi sekaligus.

**Capaian utama:**
1. memodelkan sifat terlarang dan memakai bentuk komplemen PIE;
2. menghitung solusi bilangan bulat berbatas serta fungsi surjektif pada himpunan berhingga;
3. menurunkan dan menerapkan rumus *derangement* dan posisi terlarang;
4. menjelaskan alasan tiap model dan memeriksa hasil pada kasus kecil.

**Cakupan inti:**
- bentuk komplemen PIE dan pemodelan sifat terlarang;
- solusi bilangan bulat tak negatif dengan batas atas;
- saringan Eratosthenes sebagai aplikasi pencacahan;
- fungsi surjektif serta hubungannya dengan distribusi objek berbeda ke kotak berlabel tak kosong;
- *derangement* dan posisi terlarang.

---

### Pertemuan 13 — Relasi, Sifat, dan Representasi

**Referensi Rosen:**
- §9.1 *Relations and Their Properties*
- §9.3 *Representing Relations*

**Ide besar:** Relasi adalah cara formal untuk menyatakan hubungan antarobjek. Sifat dan representasinya memungkinkan hubungan itu dianalisis secara struktural.

**Capaian utama:**
1. mendefinisikan relasi sebagai subset produk Kartesius;
2. memeriksa sifat relasi;
3. merepresentasikan relasi dalam matriks dan graf berarah;
4. memahami invers dan komposisi relasi.

**Cakupan inti:**
- relasi biner;
- relasi pada suatu himpunan;
- refleksif;
- simetris;
- antisimetris;
- transitif;
- komposisi relasi;
- representasi matriks;
- representasi graf berarah.

**Catatan:** §9.2 *n-ary Relations and Their Applications* bukan fokus utama.

---

### Pertemuan 14 — Relasi Ekuivalensi dan Pengurutan Parsial

**Referensi Rosen:**
- §9.5 *Equivalence Relations*
- §9.6 *Partial Orderings*

**Ide besar:** Dua kombinasi sifat relasi menghasilkan struktur penting dalam matematika: relasi ekuivalensi dan pengurutan parsial.

**Capaian utama:**
1. mengenali relasi ekuivalensi;
2. menentukan kelas ekuivalensi;
3. memahami hubungan relasi ekuivalensi dan partisi;
4. mengenali partial order;
5. menentukan comparable dan incomparable;
6. membaca diagram Hasse sederhana;
7. membedakan minimal/maximal dan least/greatest element.

**Cakupan inti — Relasi ekuivalensi:**
- refleksif;
- simetris;
- transitif;
- equivalence class;
- partisi.

**Cakupan inti — Pengurutan parsial:**
- refleksif;
- antisimetris;
- transitif;
- POSET;
- comparable dan incomparable;
- diagram Hasse;
- minimal/maximal;
- least/greatest.

**Batas kedalaman:** POSET dikenalkan sebagai fondasi, bukan sebagai mata kuliah order theory.

---

### Pertemuan 15 — Teori Graf dan Lintasan Terpendek

**Referensi Rosen:**
- §10.1 *Graphs and Graph Models*
- §10.2 *Graph Terminology and Special Types of Graphs*
- §10.3 *Representing Graphs and Graph Isomorphism*
- §10.4 *Connectivity*
- §10.5 *Euler and Hamilton Paths*
- §10.6 *Shortest-Path Problems*, dibatasi pada graf berbobot dan algoritma Dijkstra.

**Ide besar:** Model titik dan sisi berkembang menjadi cara membaca struktur jaringan, menentukan keterhubungan, menelusuri sisi atau titik, dan mencari rute berbobot minimum.

**Capaian utama:**
1. membangun model graf dan memilih jenis sisi yang tepat;
2. menghitung derajat serta mengenali keluarga graf;
3. menyajikan graf sebagai daftar atau matriks dan menguji isomorfisme;
4. membedakan jalan, jejak, lintasan, siklus, dan keterhubungan;
5. membedakan persoalan Euler dan Hamilton; serta
6. menjalankan Dijkstra dari satu titik asal beserta relaksasi, pendahulu, dan rute akhirnya.

**Terminologi project:**
- **titik** untuk *vertex*;
- **sisi** untuk *edge*;
- **jejak** untuk jalan tanpa pengulangan sisi, **lintasan** untuk jalan tanpa pengulangan titik.

**Cakupan inti:**
- graf sederhana, multigraf, pseudograf, graf berarah dan campuran;
- ketetanggaan, insidensi, lingkungan, derajat, dan lemma jabat tangan;
- graf lengkap, lintasan, siklus, roda, bipartit, kubus, dan graf teratur;
- subgraf, subgraf terinduksi, komplemen, serta pengantar pasangan pada graf bipartit;
- daftar ketetanggaan, matriks ketetanggaan dan insidensi;
- isomorfisme dan invarian sederhana;
- jalan, jejak, lintasan, siklus, komponen, jembatan, titik potong, jarak, keterhubungan kuat dan lemah;
- kriteria jejak dan sirkuit Euler serta pengantar sirkuit Hamilton;
- graf berbobot, panjang lintasan, Dijkstra, bukti alasan penetapan, kasus bobot nol/negatif, dan kompleksitas sederhana.

**Batas cakupan:** Pembahasan berhenti sesudah algoritma Dijkstra dan alasan kebenarannya. Traveling salesperson, algoritma semua-pasangan, graf planar, pewarnaan graf, dan algoritma pohon tidak menjadi fokus wajib.

---

### Pertemuan 16 — UAS

**Cakupan:** Pertemuan 9–15.

**Kompetensi yang dievaluasi:**
- pemodelan relasi rekurensi;
- penyelesaian recurrence linear sederhana;
- prinsip inklusi–eksklusi;
- aplikasi PIE;
- sifat dan representasi relasi;
- relasi ekuivalensi;
- POSET;
- teori graf sampai penelusuran Euler/Hamilton dan Dijkstra.

**Prinsip:** UAS menguji kemampuan memilih representasi, menjelaskan struktur, membuktikan sifat sederhana, menyusun model, dan menghubungkan beberapa konsep.

---

## 6. Bagian Rosen yang Sengaja Tidak Menjadi Pertemuan Tersendiri

### §5.2 Strong Induction and Well-Ordering
Tidak menjadi pertemuan terpisah. Prinsip keterurutan baik dibahas di P1, sedangkan induksi kuat dapat masuk P1/P2 ketika diperlukan.

### §5.4 Recursive Algorithms
Boleh menjadi pengayaan di P2 atau P9, tetapi bukan fokus utama.

### §5.5 Program Correctness
Tidak menjadi fokus utama semester ini.

### §6.6 Generating Permutations and Combinations
Tidak menjadi pertemuan tersendiri. Boleh menjadi pengayaan.

### Bab 7 — Discrete Probability
Tidak masuk cakupan utama semester ini agar tersedia ruang untuk pembuktian, kombinatorika, relasi, dan graf.

### §8.3 Divide-and-Conquer Algorithms and Recurrence Relations
Tidak menjadi pertemuan wajib. Dapat muncul sebagai contoh tambahan pada P9–P10.

### §8.4 Generating Functions
Tidak menjadi pertemuan wajib. Materi ini penting untuk kombinatorika lanjut, tetapi bukan prioritas semester 1.

### §9.2 n-ary Relations and Their Applications
Tidak menjadi fokus utama. Relasi biner diprioritaskan karena langsung mendukung ekuivalensi, POSET, dan graf.

### §9.4 Closures of Relations
Dikeluarkan dari cakupan semester setelah penyesuaian Pertemuan 13.

### Bab 10 setelah Dijkstra
Traveling salesperson dan algoritma semua-pasangan di §10.6, graf planar (§10.7), serta pewarnaan graf (§10.8) belum menjadi materi wajib.

### Bab 11 — Trees
Tidak menjadi blok tersendiri. Pohon sudah dikenalkan secara rekursif di P2, sedangkan teori dan algoritmanya dapat diteruskan pada mata kuliah lanjutan.

### Bab 12 — Boolean Algebra
Tidak menjadi prioritas utama semester ini. Aljabar Boolean tetap penting, tetapi slot yang tersedia lebih diprioritaskan untuk relasi ekuivalensi, POSET, dan pengantar teori graf. Dapat digunakan sebagai materi pengayaan bila tersedia waktu tambahan.

---

## 7. Hubungan Prasyarat Antarpertemuan

```text
P1  Induksi Matematika
 │
 └──► P2  Definisi Rekursif & Induksi Struktural

P3  Dasar Pencacahan
 │
 ├──► P4  Pigeonhole
 │
 └──► P5  Permutasi & Kombinasi
        │
        ├──► P6  Koefisien Binomial
        │
        └──► P7  Generalized Permutations & Combinations

P2  Rekursi
 │
 └──► P9  Relasi Rekurensi
        │
        └──► P10 Penyelesaian Rekurensi Linear

P3–P7 Kombinatorika
 │
 └──► P11 Inclusion–Exclusion
        │
        └──► P12 Applications of Inclusion–Exclusion

P13 Relasi & Representasi
 │
 ├──► P14 Equivalence Relations & POSET
 │
 └──► P15 Teori Graf & Dijkstra
```

---

## 8. Kompetensi Akhir Mata Kuliah

Setelah menyelesaikan mata kuliah ini, mahasiswa diharapkan mempunyai fondasi untuk:

1. **membuktikan** pernyataan diskrit sederhana;
2. **mendefinisikan** objek secara rekursif;
3. **menghitung** banyak objek secara kombinatorial;
4. **memodelkan** proses diskrit dengan relasi rekurensi;
5. **menangani overlap** dengan prinsip inklusi–eksklusi;
6. **menganalisis relasi** melalui sifat dan representasinya;
7. memahami struktur dasar **relasi ekuivalensi dan partial order**;
8. mengenali **graf** sebagai model matematis hubungan antarobjek.

Target akhirnya bukan menguasai seluruh topik matematika diskrit, tetapi memperoleh bahasa, teknik, dan pola berpikir yang diperlukan untuk mata kuliah matematika berikutnya.

---

## 9. Pedoman untuk Pembuatan Modul

Saat membuat `pertemuan-XX.tex`, gunakan peta ini untuk menentukan **scope**.

Agent harus:

1. membaca `AGENTS.md`;
2. membaca bagian pertemuan yang relevan pada file ini;
3. membaca sumber Rosen yang ditetapkan;
4. mempertahankan konsep inti sumber;
5. tidak memperluas materi ke section lain tanpa alasan;
6. menjaga hubungan dengan materi sebelum dan sesudahnya;
7. menulis modul yang mandiri menurut standar self-contained dalam `AGENTS.md`, lengkap dalam penalaran dan ringkas dalam penyampaian;
8. melakukan mathematical audit dan compile check sebelum final.

Jika sumber Rosen memuat materi lebih luas daripada cakupan pertemuan di file ini, **cakupan pada `PETA_PERKULIAHAN.md` menjadi batas pedagogis utama**.

---

## 10. Pedoman Penggunaan `STATE.md`

`PETA_PERKULIAHAN.md` bersifat relatif stabil. Status pekerjaan ditulis di `STATE.md`, bukan di sini.

Contoh:

```markdown
## Current
Pertemuan 03 — Dasar-Dasar Pencacahan

## Source
Rosen §6.1 — The Basics of Counting

## Status
- [x] Source review
- [ ] Draft
- [ ] Mathematical audit
- [ ] Pedagogical audit
- [ ] Compile check

## Next Action
Susun draft `pertemuan-03.tex`.
```

---

## 11. Status Peta

Peta ini merupakan **versi kerja utama untuk semester 2026**.

Perubahan struktur dilakukan hanya jika ada alasan akademik yang jelas, misalnya:

- perubahan RPS;
- perubahan capaian pembelajaran;
- evaluasi beban mahasiswa;
- sinkronisasi dengan mata kuliah lain;
- keputusan dosen pengampu.

Perubahan wording atau contoh pada satu modul tidak otomatis mengubah peta perkuliahan.

---

## 12. Ringkasan Singkat

```text
01  Induksi Matematika
02  Definisi Rekursif dan Induksi Struktural
03  Dasar-Dasar Pencacahan
04  Prinsip Sarang Merpati
05  Permutasi dan Kombinasi
06  Koefisien Binomial dan Identitas
07  Permutasi dan Kombinasi yang Diperumum
08  UTS
09  Relasi Rekurensi dan Pemodelannya
10  Penyelesaian Relasi Rekurensi Linear
11  Prinsip Inklusi–Eksklusi
12  Aplikasi Prinsip Inklusi–Eksklusi
13  Relasi, Sifat, dan Representasi
14  Relasi Ekuivalensi dan Pengurutan Parsial
15  Teori Graf & Dijkstra
16  UAS
```
