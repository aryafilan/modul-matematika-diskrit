# AGENTS.md

## 0. Status dan Cakupan Instruksi

Dokumen ini berisi **instruksi operasional wajib** untuk setiap agent yang bekerja di repository modul perkuliahan ini.

Instruksi berlaku untuk seluruh pekerjaan yang berkaitan dengan:

- pembuatan modul baru;
- revisi modul yang sudah ada;
- adaptasi materi dari PDF, screenshot, buku, atau referensi lain;
- penyusunan contoh, latihan, aktivitas, dan refleksi;
- pemeriksaan matematika;
- pemeriksaan pedagogis;
- perbaikan LaTeX;
- perbaikan layout;
- kompilasi dan pengecekan hasil akhir;
- sinkronisasi dengan `README.md`, `PETA_PERKULIAHAN.md`, `STATE.md`, serta file project lain yang relevan.

Jika terdapat `AGENTS.md` lain pada subfolder yang lebih spesifik, instruksi yang lebih lokal dapat menambahkan atau memperinci dokumen ini. Jangan mengabaikan aturan di file ini kecuali instruksi yang lebih spesifik memang dimaksudkan untuk menggantikannya.

---

# 1. Instruksi Utama Agent

Setiap hasil harus melalui alur kerja berikut:

> **source check → context check → drafting → mathematical audit → pedagogical audit → editorial compression → LaTeX audit → compile check → final visual check**

Jangan memakai pola:

> **draft → selesai**

Agent tidak boleh hanya menghasilkan teks yang tampak rapi atau terdengar akademik. Hasil akhir harus:

1. benar secara matematis;
2. setia pada cakupan sumber;
3. cukup lengkap untuk tujuan pembelajaran;
4. natural dalam Bahasa Indonesia;
5. tidak terasa seperti terjemahan textbook;
6. concise tanpa menjadi dangkal;
7. konsisten dengan modul lain dalam project;
8. siap dikompilasi dan digunakan.

Prinsip inti:

> **Rigor bukan verbosity.**

Ketelitian harus muncul terutama melalui:

- ketepatan syarat;
- domain dan kodomain;
- notasi;
- kuantor;
- kasus batas;
- indeks;
- struktur definisi;
- validitas langkah pembuktian;
- interpretasi hasil;
- dan antisipasi miskonsepsi.

Jangan menjadi lebih panjang hanya untuk terlihat lebih teliti.

---

# 2. Hierarki Sumber dan Otoritas

Sebelum menulis atau mengubah modul, identifikasi terlebih dahulu sumber mana yang berwenang untuk aspek tertentu.

## 2.1. Sumber akademik utama

PDF, screenshot, buku, chapter, section, artikel, atau referensi yang ditetapkan untuk suatu pertemuan merupakan **otoritas utama untuk isi matematis dan cakupan materi**.

Sumber akademik menentukan:

- konsep apa yang harus dibahas;
- definisi;
- teorema;
- contoh penting;
- notasi utama;
- urutan argumentasi yang memang diperlukan;
- tingkat kedalaman yang wajar;
- dan hubungan konseptual antartopik.

Jangan mengganti isi sumber dengan pengetahuan umum hanya karena agent mengetahui versi lain dari konsep tersebut.

Jika sumber tidak mendukung suatu klaim, jangan mengarang.

Jika terdapat ketidakjelasan atau konflik di dalam sumber:

- jangan diam-diam memperbaiki isi;
- tandai masalahnya;
- pilih formulasi yang paling aman jika dapat dilakukan tanpa mengubah substansi;
- dan, bila perlu, jelaskan secara singkat dalam laporan akhir.

## 2.2. Template dan file modul sebelumnya

Template LaTeX, class, style file, macro, dan modul-modul sebelumnya menentukan:

- gaya visual;
- environment;
- struktur halaman;
- format heading;
- bentuk box;
- pola contoh;
- format teorema;
- format latihan;
- konvensi caption;
- dan praktik LaTeX project.

Jangan membuat gaya baru jika project sudah memiliki gaya yang memadai.

## 2.3. `PETA_PERKULIAHAN.md`

`PETA_PERKULIAHAN.md` menentukan:

- posisi suatu topik dalam keseluruhan semester;
- urutan pertemuan;
- materi yang sudah seharusnya dikenal mahasiswa;
- materi yang belum seharusnya dipakai tanpa pengantar;
- dan batas cakupan agar tidak terjadi overlap berlebihan antarpertemuan.

## 2.4. `STATE.md`

`STATE.md` menentukan **status kerja saat ini**, misalnya:

- pertemuan yang sedang dikerjakan;
- sumber aktif;
- bagian yang selesai;
- bagian yang belum selesai;
- open issues;
- keputusan sementara;
- dan next action.

`STATE.md` bukan tempat aturan permanen.

## 2.5. `README.md`

`README.md` digunakan sebagai dokumentasi project untuk manusia, misalnya:

- tujuan project;
- cara build;
- struktur repository;
- dependensi;
- dan gambaran umum.

## 2.6. `AGENTS.md`

`AGENTS.md` menentukan **bagaimana agent harus bekerja**.

Ringkasnya:

> **sumber akademik = matematika**  
> **template/project = format dan gaya**  
> **PETA_PERKULIAHAN = posisi materi**  
> **STATE = status pekerjaan**  
> **AGENTS = aturan kerja agent**

---

# 3. Aturan Sebelum Memulai Pekerjaan

Sebelum menulis satu paragraf pun, lakukan pemeriksaan awal.

## 3.1. Baca konteks project

Minimal periksa:

- `AGENTS.md`;
- file `.tex` yang akan dikerjakan;
- template/class/style yang dipakai file tersebut;
- `PETA_PERKULIAHAN.md` jika tersedia;
- `STATE.md` jika tersedia;
- sumber akademik yang ditetapkan;
- satu atau dua modul terdekat jika dibutuhkan untuk konsistensi gaya.

Jangan membaca seluruh repository secara membabi buta jika tidak diperlukan.

## 3.2. Tentukan scope

Identifikasi:

- pertemuan ke berapa;
- topik utama;
- section sumber yang digunakan;
- apa yang sudah dipelajari mahasiswa pada pertemuan sebelumnya;
- tujuan modul;
- dan hasil akhir yang diminta.

Jangan memperluas cakupan secara otomatis.

## 3.3. Buat mental map sebelum menulis

Secara internal tentukan:

1. ide besar pertemuan;
2. konsep inti;
3. urutan konsep;
4. definisi utama;
5. teorema penting;
6. contoh yang benar-benar perlu;
7. miskonsepsi penting;
8. latihan representatif;
9. apa yang dapat dipangkas dari sumber.

Tidak perlu menampilkan mental map ini kepada pengguna kecuali diminta.

---

# 4. Standar Penulisan dan Audit Matematis Modul

## 4.1. Tujuan umum

Setiap modul harus menggabungkan empat kualitas berikut:

1. **benar secara matematis**;
2. **lengkap pada materi inti**;
3. **concise dan mudah dipelajari**;
4. **ditulis sebagai modul kuliah, bukan terjemahan textbook**.

Target utama:

> Tulis sesingkat mungkin tanpa mengorbankan rigor, konsep penting, alur pemahaman, atau penjelasan yang diperlukan mahasiswa.

Ketelitian tidak berarti menambah banyak paragraf.

Ketelitian terutama harus tampak pada:

- pemilihan syarat;
- domain;
- notasi;
- kasus batas;
- langkah pembuktian;
- dan klarifikasi terhadap kemungkinan miskonsepsi.

---

# 5. Adaptasi dari Sumber

## 5.1. Jangan menerjemahkan paragraf demi paragraf

Sumber digunakan untuk memastikan isi benar dan lengkap, bukan untuk meniru wording.

Ubah materi menjadi modul pembelajaran yang:

- lebih terstruktur;
- lebih natural;
- lebih mudah dipelajari;
- tetap setia terhadap matematika;
- dan konsisten dengan gaya project.

## 5.2. Yang umumnya dipertahankan

Pertahankan jika relevan:

- definisi inti;
- teorema utama;
- lemma yang diperlukan;
- contoh representatif;
- ide bukti;
- notasi penting;
- relasi antarkonsep;
- aplikasi yang benar-benar membantu;
- ilustrasi konseptual.

## 5.3. Yang umumnya dapat dipangkas

Tidak perlu mempertahankan:

- biografi panjang;
- sejarah yang tidak terkait tujuan belajar;
- sidebar textbook;
- repetisi;
- banyak contoh yang hanya berbeda angka;
- seluruh bank latihan;
- promosi chapter lain;
- catatan penerbit;
- anecdote yang tidak membantu konsep.

## 5.4. Jangan menghilangkan konsep penting demi pendek

Concise bukan berarti tipis.

Jika suatu konsep merupakan jembatan ke materi berikutnya, jangan dihapus hanya karena tidak menghasilkan banyak halaman.

---

# 6. Gaya Bahasa

Gunakan Bahasa Indonesia akademik yang natural dan mengalir.

## 6.1. Hindari

- bahasa yang terasa seperti terjemahan langsung;
- struktur kalimat Inggris yang dipaksakan ke Bahasa Indonesia;
- kalimat terlalu panjang;
- paragraf terlalu padat;
- pengulangan ide;
- penjelasan trivial;
- jargon tanpa penjelasan;
- kata **“ia” di awal kalimat**;
- terlalu banyak frasa “perhatikan bahwa”;
- terlalu banyak “dapat dilihat bahwa”;
- terlalu banyak “dengan demikian” jika hubungan sudah jelas;
- ungkapan berbunga-bunga;
- tone seperti artikel jurnal jika modul membutuhkan bahasa instruksional.

## 6.2. Fungsi setiap paragraf

Setiap paragraf sebaiknya mempunyai sedikitnya satu fungsi:

- memperkenalkan gagasan;
- memotivasi kebutuhan konsep;
- menjelaskan definisi;
- menjelaskan alasan;
- menunjukkan proses;
- membuktikan hasil;
- menghubungkan konsep;
- memberi interpretasi;
- atau mencegah miskonsepsi.

Jika tidak, pertimbangkan untuk:

- mempersingkat;
- menggabungkan;
- atau menghapus.

## 6.3. Gaya yang diinginkan

Utamakan kalimat yang:

- langsung;
- informatif;
- tidak terlalu formal;
- tetapi tetap akademik.

Contoh pola yang baik:

> Nilai awal menentukan titik mulai, sedangkan aturan rekursif menentukan bagaimana nilai berikutnya dibentuk.

Lebih baik daripada:

> Berdasarkan definisi tersebut dapat diperhatikan bahwa terdapat suatu nilai awal yang selanjutnya digunakan untuk menentukan nilai-nilai berikutnya melalui aturan yang telah diberikan.

## 6.4. Prinsip bahasa pengajar

Tulislah seolah-olah dosen sedang menjelaskan ide matematika kepada mahasiswa tahun pertama: langsung, wajar, dan bertahap. Sebelum memberi label formal, nyatakan lebih dahulu maknanya dalam bahasa sehari-hari yang tepat.

Pegang aturan berikut:

- Jangan gunakan kata **“ialah”**. Pilih bentuk yang lebih alami, misalnya “adalah”, “disebut”, atau susun ulang kalimatnya.
- Gunakan bentuk sifat yang lengkap, misalnya **“relasi berorde $k$”**, bukan “relasi orde $k$”. Terapkan pola yang sama pada istilah sejenis jika bentuk tanpa imbuhan terdengar seperti label terjemahan, bukan kalimat Bahasa Indonesia.
- Jangan memakai **“memberi”** untuk menyatakan hasil substitusi, kondisi awal, atau manipulasi aljabar. Gunakan bentuk yang lebih langsung sesuai konteks, seperti “substitusi ... menghasilkan ...”, “dari kondisi awal diperoleh ...”, atau “dari sistem tersebut diperoleh ...”.
- Jangan menulis label tanpa makna, misalnya “orde adalah $k$”. Jelaskan apa yang dihitung, mengapa nilainya demikian, lalu simpulkan istilah formalnya. Contoh: “Orde menunjukkan berapa banyak suku sebelumnya yang dipakai untuk menghitung suku baru. Karena $a_n$ dihitung dari $k$ suku sebelumnya, relasi ini berorde $k$.”
- Dahulukan subjek dan tindakan yang jelas. Lebih baik “Dari kondisi awal diperoleh ...” atau “Kita memperoleh persamaan karakteristik ...” daripada kalimat nominal yang kaku seperti “Kondisi awal menghasilkan ...” atau “Persamaan karakteristiknya ialah ...”.
- Jika satu langkah membutuhkan alasan, tulis alasan itu pada saat langkah tersebut muncul. Jangan membiarkan mahasiswa menebak mengapa suatu pembagian, bentuk tebakan, syarat, atau konstanta dipakai.
- Untuk contoh dan derivasi, tunjukkan alurnya: bentuk umum, penggunaan kondisi atau asumsi, perhitungan yang penting, lalu kesimpulan. Jangan melompat dari rumus ke hasil akhir.
- Setelah menyunting, baca ulang setiap paragraf sebagai bahasa Indonesia lisan yang sopan. Pecah atau susun ulang kalimat yang terasa seperti hasil terjemahan, terlalu resmi, atau sulit diucapkan dengan wajar.

---

# 7. Alur Pedagogis

Jika memungkinkan, gunakan pola:

> **intuisi → definisi → contoh → alasan → generalisasi**

bukan:

> **definisi → teorema → definisi → teorema**

## 7.1. Sebelum konsep formal

**Standar wajib self-contained:** mahasiswa yang sudah mengikuti prasyarat menurut `PETA_PERKULIAHAN.md` harus dapat memahami substansi modul tanpa membuka Rosen atau menebak argumen yang hilang. Modul tidak perlu mengulang seluruh matematika sebelumnya; ingatkan prasyarat tepat saat dibutuhkan. Sebelum memakai konsep lama, periksa apakah sudah diajarkan dan apakah cukup disebut kembali atau perlu contoh singkat. Materi dari pertemuan berikutnya harus diberi pengantar yang cukup, diganti, atau dikeluarkan dari cakupan.

Untuk topik baru, pilih urutan yang cocok dengan materinya, dengan kecenderungan **masalah konkret → intuisi → definisi → contoh → alasan → generalisasi → teorema dan bukti → aplikasi → latihan**. Ini pedoman, bukan template kaku. Mulailah dari kasus kecil yang dapat diperiksa manual bila abstraksi atau notasi baru berisiko membingungkan.

Pertimbangkan penggunaan:

- contoh konkret;
- pertanyaan pemantik;
- perbandingan dua objek;
- kasus sederhana;
- ilustrasi;
- contoh salah;
- atau situasi yang menimbulkan kebutuhan terhadap definisi.

## 7.2. Jangan membuat aktivitas sebagai dekorasi

Aktivitas harus mempunyai fungsi pembelajaran.

Pertanyaan seperti:

> Apa yang berubah jika syarat ini dihapus?

lebih berharga daripada pertanyaan yang hanya meminta mahasiswa mengulang definisi.

## 7.3. Transisi

Terapkan **No Unexplained Conceptual Jumps** pada setiap perpindahan ide: objek dan istilah baru harus dikenalkan, simbol dijelaskan sebelum dipakai, alasan metode dan syaratnya dinyatakan, transformasi nontrivial dapat ditelusuri, asumsi tersembunyi dibuka, dan hasil perhitungan diinterpretasikan. Rumus penting harus menjelaskan apa yang dihitung, arti komponen serta operasi tambah/kurang/kali, alasan pemakaian, dan pemeriksaan kasus kecil bila membantu. Jika penurunan penuh di luar tingkat pertemuan, nyatakan status hasil yang diterima tanpa bukti dan tetap jelaskan alasan pemakaiannya. Aritmetika rutin boleh diringkas; jangan menyembunyikan langkah konseptual di balik “setelah disederhanakan”.

Hubungkan bagian satu dengan bagian berikutnya.

Hindari modul yang terasa seperti kumpulan box yang tidak mempunyai alur.

Transisi dapat singkat, misalnya:

> Definisi ini tidak hanya menjelaskan objek yang dapat dibentuk, tetapi juga menentukan bentuk pembuktian yang cocok digunakan.

---

# 8. Standar Mathematical Rigor

Jangan menganggap bagian selesai hanya karena formula tampak benar.

Setiap:

- definisi;
- contoh;
- teorema;
- lemma;
- corollary;
- algoritma;
- prosedur;
- dan bukti

harus melalui pemeriksaan matematis.

---

# 9. Audit Definisi

Untuk setiap definisi, periksa jika relevan:

- domain;
- kodomain;
- himpunan asal;
- himpunan target;
- tipe objek;
- syarat keberadaan;
- syarat keunikan;
- indeks awal;
- kondisi batas;
- objek basis;
- aturan pembentukan;
- closure;
- syarat non-kosong;
- syarat keterhubungan;
- orientasi;
- kebertetanggaan;
- keterurutan;
- apakah operasi terdefinisi;
- apakah hasil tetap berada pada himpunan yang dimaksud;
- apakah definisi benar-benar menentukan objek;
- apakah notasi yang dipakai sudah diperkenalkan.

Jika definisi bersifat rekursif, periksa khusus:

- apakah basis cukup;
- apakah rekursi bergerak menuju objek yang lebih sederhana;
- apakah proses dapat berhenti;
- apakah setiap pemanggilan sah;
- apakah objek yang dihasilkan unik jika memang seharusnya unik.

Jika mendefinisikan himpunan secara rekursif, periksa apakah diperlukan gagasan:

> tidak ada anggota lain selain yang dibentuk dari basis melalui aturan yang diberikan.

Jangan membiarkan syarat penting tersembunyi jika mahasiswa berpotensi salah memahami.

---

# 10. Audit Teorema

Untuk setiap teorema, periksa:

- seluruh asumsi;
- domain variabel;
- kuantor;
- kasus batas;
- apakah objek yang dipakai sudah didefinisikan;
- apakah klaim berupa:
  - kesamaan;
  - implikasi;
  - ekuivalensi;
  - batas atas;
  - batas bawah;
  - keberadaan;
  - keunikan;
  - optimalitas;
  - atau kompleksitas;
- apakah kesimpulan tidak lebih kuat daripada bukti.

Jangan mengubah:

- sufficient condition menjadi necessary condition;
- necessary menjadi sufficient;
- implikasi menjadi ekuivalensi;
- upper bound menjadi nilai eksak;
- lower bound menjadi equality;
- contoh menjadi teorema;
- observasi menjadi bukti;
- heuristik menjadi algoritma optimal.

---

# 11. Audit Bukti

Periksa:

- pernyataan tepat yang hendak dibuktikan, asumsi, dan domain;
- ide utama metode sebelum rangkaian simbol;
- langkah awal serta alasan tiap transisi nontrivial;
- makna objek yang dipilih dalam kombinasi, yang disusun dalam faktorial, tahap dalam prinsip perkalian, atau himpunan pelanggaran dan irisannya dalam inklusi–eksklusi;
- semua basis yang diperlukan;
- validitas hipotesis induksi;
- apakah metode pembuktian cocok;
- arah implikasi;
- setiap kasus;
- setiap transisi nontrivial;
- apakah terdapat circular reasoning;
- apakah ada asumsi tersembunyi;
- apakah kesimpulan persis sama dengan klaim.

Jika menggunakan induksi:

- tentukan domain indeks;
- tentukan basis yang cukup;
- pastikan langkah induksi benar-benar mencakup kasus berikutnya;
- gunakan induksi kuat jika suatu kasus bergantung pada beberapa kasus sebelumnya;
- jangan menyebut “induksi kuat” hanya karena hipotesisnya panjang.

Jika membuktikan kesamaan himpunan:

\[
A=B,
\]

pastikan dua arah dilakukan jika memang diperlukan:

\[
A\subseteq B
\quad\text{dan}\quad
B\subseteq A.
\]

Jangan menganggap kesamaan terbukti hanya karena semua elemen yang dibentuk memiliki sifat tertentu.

---

# 12. Mathematical Sanity Check

Untuk setiap bagian penting, tanyakan secara internal:

- Apakah objek selalu ada?
- Apakah objek unik?
- Apakah semua ekspresi terdefinisi?
- Apakah indeks sah?
- Apakah ada pembagian dengan nol?
- Apakah ada akar kuadrat yang memerlukan syarat domain?
- Apakah ada logaritma dengan argumen tidak sah?
- Apakah ada kasus kosong?
- Apakah operasi mempertahankan domain?
- Apakah semua syarat digunakan?
- Apakah ada syarat yang sebenarnya tidak perlu?
- Apakah ada kasus ekstrem yang merusak klaim?
- Apakah arah implikasi benar?
- Apakah equality membutuhkan dua arah?
- Apakah notasi konsisten?
- Apakah contoh benar-benar memenuhi definisi?
- Apakah hasil numerik masuk akal?
- Apakah bound masuk akal pada kasus kecil?
- Apakah formula dimensional/struktural masuk akal?
- Apakah definisi terlalu luas atau terlalu sempit?

Daftar ini merupakan alat audit internal. Jangan menyalinnya ke modul kecuali memang relevan bagi mahasiswa.

---

# 13. Miskonsepsi

Cari secara aktif bagian yang berpotensi menimbulkan miskonsepsi.

Prioritaskan miskonsepsi yang:

- umum;
- menyamakan memilih dengan menyusun, syarat perlu dengan syarat cukup, atau gabungan dengan komplemennya;
- menyebabkan hitung ganda, semesta keliru, pemakaian rumus di luar domain, pengabaian kasus kosong, atau salah interpretasi hasil;
- mengganggu materi berikutnya;
- muncul secara alami dari notasi;
- atau dapat menyebabkan kesalahan konsep.

Tambahkan klarifikasi singkat jika perlu.

Pola yang baik:

> Syarat tersebut diperlukan karena ...

> Pernyataan ini memberi batas atas, bukan nilai eksak.

> Dua objek dapat mempunyai ukuran sama tetapi struktur berbeda.

> Kondisi ini menjamin ..., tetapi tidak menjamin ...

> Definisi ini memeriksa bentuk sintaksis, bukan apakah nilainya terdefinisi.

Klarifikasi sebaiknya:

- 1–3 kalimat;
- atau satu contoh kecil.

Jangan mengubah setiap kemungkinan miskonsepsi menjadi satu subsection panjang.

---

# 14. Hubungan Antarkonsep

Modul tidak boleh terasa sebagai kumpulan definisi berdiri sendiri.

Jika dua konsep mempunyai hubungan penting, jelaskan hubungan itu.

Mahasiswa idealnya dapat melihat:

- dari mana konsep datang;
- untuk apa diperkenalkan;
- bagaimana digunakan;
- dan ke mana konsep akan dibawa.

Gunakan transisi singkat.

Contoh:

> Konsep berikutnya memperluas ide yang sama dari bilangan ke struktur yang lebih umum.

atau:

> Struktur definisi inilah yang nantinya menentukan bentuk hipotesis induksi.

---

# 15. Contoh

Contoh harus mempunyai tujuan.

Prioritaskan contoh yang menunjukkan:

1. bagaimana definisi digunakan;
2. mengapa syarat diperlukan;
3. bagaimana objek dibangun;
4. bagaimana klaim dibuktikan;
5. bagaimana mendeteksi kesalahan;
6. bagaimana teori terhubung ke algoritma;
7. bagaimana dua konsep dibandingkan.

Hindari terlalu banyak contoh yang hanya berbeda angka.

## 15.1. Penyelesaian contoh

Tunjukkan alur alami: identifikasi objek dan syarat, buat model, jelaskan pilihan metode, hitung dengan langkah penting, periksa hasil bila mungkin, lalu simpulkan. Subjudul untuk tiap langkah tidak wajib. Pilih contoh yang menerangkan asal suku atau faktor, serta mengapa metode tertentu cocok atau tidak cocok.

Jangan:

- melewati langkah konseptual penting;
- menjelaskan operasi elementer berlebihan;
- atau memberi solusi terlalu pendek sehingga mahasiswa harus menebak ide.

Jika bermanfaat, setelah contoh berikan satu kalimat takeaway.

---

# 16. Aktivitas dan Pertanyaan Pemantik

Aktivitas tidak wajib di setiap bagian.

Gunakan ketika:

- dapat membangun intuisi;
- dapat memunculkan kebutuhan terhadap definisi;
- dapat menguji miskonsepsi;
- atau dapat membuat mahasiswa membandingkan dua pendekatan.

Hindari aktivitas yang jawabannya hanya menyalin definisi satu baris di atasnya.

---

# 17. Terminologi

Gunakan istilah Indonesia secara konsisten.

## 17.1. Teori graf

Gunakan:

- **titik** untuk *vertex*;
- **sisi** untuk *edge*;
- lintasan;
- jalan jika memang berbeda secara definisi;
- siklus;
- derajat;
- graf terhubung;
- pohon;
- akar;
- daun;
- subgraf;
- subpohon;
- pohon merentang;
- pohon merentang minimum.

Jangan menggunakan **simpul** untuk *vertex* kecuali pengguna secara eksplisit meminta perubahan terminologi.

## 17.2. Istilah Inggris

Istilah Inggris boleh diberikan pada kemunculan pertama jika berguna:

> pohon merentang minimum (*minimum spanning tree*)

Setelah itu gunakan istilah Indonesia secara konsisten.

Jangan berganti-ganti istilah tanpa alasan.

---

# 18. Notasi

Notasi harus konsisten di seluruh modul dan, sejauh mungkin, antarpertemuan.

Periksa:

- subskrip;
- superskrip;
- indeks awal;
- nama variabel;
- nama himpunan;
- operator;
- fungsi;
- tanda kurung;
- domain;
- kodomain;
- kuantor;
- tanda implikasi;
- tanda ekuivalensi.

Jika suatu notasi berpotensi ambigu, definisikan sebelum digunakan.

Lebih baik memakai notasi eksplisit daripada mengandalkan konvensi textbook yang berbeda-beda jika dapat membingungkan mahasiswa.

Contoh:

\[
\mathbb Z_{\ge 0}
\]

sering lebih aman daripada \(\mathbb N\) ketika konvensi tentang keberadaan 0 belum ditetapkan.

---

# 19. Persamaan

Persamaan harus tampak profesional.

## 19.1. Gunakan display mathematics secara selektif

Gunakan display jika:

- persamaan merupakan objek utama pembahasan;
- derivasi mempunyai beberapa langkah;
- equation terlalu panjang untuk inline;
- atau keterbacaan meningkat signifikan.

## 19.2. Hindari

- equation terlalu panjang tanpa pemenggalan;
- equation keluar margin;
- alignment tanpa fungsi;
- terlalu banyak display kecil;
- notasi berbeda antara teks dan formula;
- simbol yang berubah diam-diam;
- manual spacing berlebihan;
- line break paksa yang merusak matematika.

## 19.3. Derivasi

Untuk derivasi beberapa langkah:

- sejajarkan bagian yang benar-benar berhubungan;
- beri alasan pada langkah nontrivial jika diperlukan;
- jangan menumpuk komentar di setiap baris jika transformasi elementer.

---

# 20. Teori, Algoritma, dan Komputasi

Jika modul membahas algoritma atau prosedur komputasi, bedakan dengan jelas:

- objek matematis;
- definisi;
- prosedur;
- algoritma;
- contoh eksekusi;
- correctness;
- termination;
- kompleksitas;
- interpretasi hasil.

Jika menyebut kompleksitas, jelaskan apa yang dihitung.

Jangan menyamakan:

- jumlah iterasi;
- jumlah operasi aritmetika;
- jumlah perbandingan;
- runtime aktual;
- memory usage;
- bit complexity;

kecuali memang ada dasar matematis.

Jika suatu bound hanya menghitung jenis operasi tertentu, nyatakan demikian jika ada risiko salah tafsir.

---

# 21. Struktur Modul

Secara umum modul dapat terdiri atas:

1. cover;
2. ringkasan singkat;
3. peta bahasan;
4. capaian pembelajaran;
5. daftar isi;
6. pengantar/motivasi;
7. materi utama;
8. definisi dan teorema;
9. contoh;
10. aktivitas jika relevan;
11. ringkasan;
12. latihan mandiri;
13. refleksi jika relevan.

Tidak semua bagian harus dipaksakan jika tidak sesuai karakter materi.

---

# 22. Cover

Cover sebaiknya memuat:

- identitas modul/pertemuan;
- judul materi;
- tagline konseptual;
- ringkasan 1–2 kalimat;
- peta bahasan.

Ringkasan cover **bukan daftar isi**.

Ringkasan harus menyampaikan ide besar.

Peta bahasan harus:

- ringkas;
- tidak terlalu detail;
- mencerminkan alur modul.

---

# 23. Capaian Pembelajaran

Capaian pembelajaran harus:

- terukur;
- sesuai materi;
- menggunakan kata kerja yang jelas;
- tidak terlalu banyak;
- tidak menjanjikan kemampuan yang tidak didukung isi modul.

Hindari CPL yang hanya berupa daftar topik.

Lebih baik:

> membuktikan sifat graf tertentu menggunakan induksi

daripada:

> memahami induksi.

---

# 24. Environment LaTeX

Gunakan environment yang sudah tersedia di project secara semantik.

Misalnya:

- definisi → environment definisi;
- teorema → environment teorema;
- contoh → environment contoh;
- penyelesaian → environment penyelesaian;
- aktivitas → environment aktivitas;
- catatan → environment catatan;
- latihan → environment latihan;
- ringkasan → environment ringkasan.

Jangan memakai box hanya agar halaman terlihat ramai.

Visual hierarchy harus membantu mahasiswa membedakan:

- konsep utama;
- hasil formal;
- contoh;
- pembahasan;
- aktivitas;
- catatan.

---

# 25. Konsistensi Visual

Saat membuat atau memperbaiki modul:

- ikuti ukuran heading project;
- pertahankan margin;
- pertahankan font;
- pertahankan gaya box;
- pertahankan footer/header;
- pertahankan warna project;
- pertahankan style theorem/definition;
- pertahankan pola spacing.

Jangan melakukan redesign besar tanpa permintaan.

Jika ada layout yang jelek karena konten, perbaiki kontennya dahulu sebelum mengubah template global.

---

# 26. Diagram dan Visualisasi

Gunakan diagram jika diagram:

- lebih efektif daripada teks;
- membantu memahami struktur;
- menunjukkan proses;
- atau memperjelas contoh.

Diagram harus:

- relevan;
- menjelaskan objek, struktur, hubungan, perbandingan kasus, atau proses; bukan dekorasi;
- matematis benar;
- cukup besar;
- label terbaca;
- konsisten dengan notasi;
- tidak terlalu dekoratif.

Utamakan TikZ atau vektor proyek. Bila titik melambangkan elemen individual, gambarkan **satu titik dan satu label terpisah untuk tiap elemen**; posisikan label dekat titik tanpa tumpang tindih. Jangan gabungkan beberapa elemen menjadi teks `1,2` atau susunan `1 · 2` yang menyerupai perkalian. Aturan ini hanya berlaku saat diagram memang memodelkan elemen sebagai titik. Periksa akurasi, label, ukuran huruf, posisi, garis, warna, dan kesesuaian dengan teks pada PDF hasil kompilasi di ukuran halaman sebenarnya.

Jangan menambahkan visual hanya untuk mengisi ruang.

Jika diagram berasal dari sumber:

- jangan menyalin secara tidak perlu jika diagram baru yang lebih sederhana dapat menyampaikan konsep yang sama;
- tetapi jangan mengubah makna matematis.

---

# 27. Tabel

Gunakan tabel untuk:

- perbandingan;
- daftar terstruktur;
- data kecil;
- ringkasan konsep;
- hasil komputasi yang memang tabular.

Jangan menggunakan tabel untuk paragraf panjang.

Pastikan:

- kolom tidak terlalu sempit;
- teks tidak menumpuk;
- equation dalam tabel tetap terbaca;
- tabel tidak keluar margin;
- caption berguna.

---

# 28. Latihan

Jangan menyalin seluruh bank soal sumber.

Pilih latihan yang mencakup beberapa kemampuan:

- memahami definisi;
- menghitung;
- mengonstruksi objek;
- memeriksa syarat;
- menemukan kesalahan;
- menerapkan algoritma;
- membuktikan;
- membandingkan metode;
- menghubungkan konsep;
- refleksi konseptual.

Jika memungkinkan, susun dari relatif mudah ke lebih menantang.

Jumlah soal bukan ukuran kualitas.

## 28.1. Latihan tidak boleh mengandalkan materi yang belum diperkenalkan

Periksa `PETA_PERKULIAHAN.md` atau modul sebelumnya jika perlu.

## 28.2. Hindari latihan palsu

Jangan membuat soal hanya untuk menambah jumlah.

Setiap soal harus mempunyai tujuan pembelajaran.

---

# 29. Refleksi

Refleksi digunakan jika membantu mahasiswa mengartikulasikan:

- struktur konsep;
- hubungan definisi dan bukti;
- perbedaan dua metode;
- alasan suatu syarat;
- atau ide besar pertemuan.

Refleksi bukan tempat meminta rangkuman panjang.

---

# 30. Conciseness

Lakukan pemadatan **setelah** kebenaran matematika, kelengkapan argumen, dan keterbacaan pedagogis diperiksa. Modul harus lengkap dalam penalaran dan efisien dalam penyampaian. Jangan pangkas definisi, asumsi, alasan metode, penjelasan simbol, langkah nontrivial, hubungan antargagasan, atau kasus batas yang diperlukan.

Setelah isi matematis selesai, lakukan satu putaran pemangkasan.

Cari:

- kalimat yang mengulang definisi;
- dua paragraf dengan ide sama;
- penjelasan yang sudah langsung terbaca dari formula;
- contoh redundant;
- frasa pembuka yang tidak perlu;
- transisi berlebihan;
- adjective yang tidak memberi informasi;
- catatan yang dapat dipadatkan.

Hapus tanpa mengurangi:

- rigor;
- kelengkapan;
- kejelasan;
- atau alur.

Prinsip:

> **lebih pendek jika tetap sama jelas dan sama benar.**

---

# 31. Jangan Over-Explain

Penjelasan berlebihan dapat mengurangi kualitas modul.

Jangan:

- menjelaskan aritmetika elementer langkah demi langkah jika bukan fokus;
- mendefinisikan ulang konsep yang sudah jelas dari pertemuan sebelumnya tanpa alasan;
- menambahkan semua kemungkinan kasus jika hanya satu yang relevan;
- membuat setiap paragraf berakhir dengan kesimpulan ulang.

Tetapi jangan pula terlalu pendek pada langkah konseptual inti.

---

# 32. Consistency Check Antarpertemuan

Sebelum final, periksa:

- istilah yang sama ditulis sama;
- notasi yang sama dipakai konsisten;
- konsep prasyarat tidak didefinisikan berbeda;
- numbering tidak bentrok;
- tingkat kedalaman wajar dibanding pertemuan sebelumnya;
- style contoh/teorema konsisten.

Jika modul sebelumnya memakai satu konvensi yang sah, jangan menggantinya tanpa alasan kuat.

---

# 33. LaTeX: Aturan Umum

## 33.1. Jangan mengganti engine/build system sembarangan

Gunakan mekanisme build project yang sudah ada.

Jika project memakai script, Makefile, `latexmk`, atau workflow tertentu, ikuti itu.

Jangan mengubah compiler hanya karena agent lebih familiar dengan compiler lain.

## 33.2. Gunakan macro project

Jika project sudah memiliki macro untuk:

- himpunan bilangan;
- theorem;
- box;
- title;
- warna;
- spacing;
- diagram;

gunakan macro tersebut.

Hindari hard-code yang duplikatif.

### Metadata header per pertemuan

Header tidak perlu diubah melalui class. Untuk menyesuaikannya pada satu dokumen, tempatkan setelah `\input{konfigurasi-mandiri}` dan sebelum `\begin{document}`:

```tex
\judulmodul{Matematika Diskrit}
\sesi{Pertemuan <nomor>}
\topik{<topik pertemuan>}
```

`\judulmodul` menentukan baris utama header. `\sesi` dan `\topik` menentukan baris kedua dengan format `sesi -- topik`. Jangan mengubah `class/moduluin2026.cls` hanya untuk metadata satu pertemuan.

## 33.3. Jangan menambah package tanpa kebutuhan

Sebelum menambah package, macro, environment, atau perintah simbol baru:

- baca preamble file, `class/moduluin2026.cls`, dan konfigurasi yang diinput;
- cek apakah fasilitas dan simbol sudah tersedia, serta uji perintah baru dengan engine proyek;
- periksa dependensi, urutan pemuatan, dan konflik package; pilih perubahan lokal terkecil yang aman.

Pada jalur XeLaTeX class sudah memuat `unicode-math`; jangan menambah `amssymb` secara otomatis pada file pertemuan. `amssymb` hanya dimuat class pada cabang pdfLaTeX. Perintah seperti `\square` atau `\Box`, termasuk tanda akhir bukti, harus dipastikan tersedia dalam konfigurasi yang dipakai. `config/kompatibilitas-diskrit.tex` saat ini memuat `mathtools` setelah `unicode-math` dari class; catat warning urutan sebagai isu konfigurasi dan nilai dampaknya sebelum mempertimbangkan perubahan global.

Jika menambah package memang perlu, pastikan:

- alasan jelas;
- tidak merusak build;
- tidak mengubah style global secara tidak sengaja.

## 33.4. Cross-reference

Gunakan `\label` dan `\ref`/`\eqref` jika sesuai.

Jangan hard-code nomor teorema, contoh, tabel, atau gambar jika nomor dapat berubah.

## 33.5. Hindari placeholder tersisa

Sebelum final, cari:

- `??`;
- `TODO`;
- `FIXME`;
- `TBD`;
- dummy text;
- komentar sementara;
- numbering sementara.

---

# 34. Kompilasi

Dokumen belum selesai sebelum build berhasil.

Lakukan compile check sesuai workflow project.

Periksa:

- error;
- undefined control sequence;
- missing reference;
- undefined citation;
- overfull box;
- underfull box yang signifikan;
- missing file;
- font issue;
- numbering;
- TOC;
- page number;
- caption;
- equation.

Klasifikasikan pesan build: **galat fatal** (misalnya `Undefined control sequence`, redefinisi simbol, file wajib hilang, atau environment rusak) harus diselesaikan; **warning nonfatal** (misalnya `Underfull \hbox`, fallback `csquotes`, atau kompatibilitas paket) dinilai dampaknya; **warning sementara** (misalnya `LastPage` atau referensi belum terdefinisi pada pass awal) diperiksa ulang setelah seluruh pass workflow proyek. Jangan menyatakan warning hilang tanpa memeriksa log akhir.

Nyatakan tingkat bukti secara eksplisit: **A — inspeksi statis** tanpa kompilasi; **B — kompilasi sementara** dengan class/konfigurasi uji; **C — kompilasi asli proyek** dengan class, konfigurasi, engine, dan skrip repository. Modul yang dinyatakan final menargetkan C; B tidak membuktikan kompatibilitas proyek. Pemeriksaan visual PDF merupakan langkah tersendiri setelah build.

Jika cross-reference atau TOC memerlukan beberapa kali kompilasi, lakukan sampai resolved.

Jangan menyerahkan PDF dengan:

- `??`;
- TOC kosong karena belum rerun;
- nomor halaman belum resolved;
- reference salah.

---

# 35. Visual Check Setelah Kompilasi

Build berhasil belum cukup.

Periksa hasil PDF secara visual.

Minimal cek:

- cover;
- halaman daftar isi;
- halaman dengan equation kompleks;
- halaman dengan box padat;
- halaman dengan diagram;
- halaman terakhir;
- page break;
- footer;
- header.

Cari:

- teks terlalu kecil;
- box terlalu besar;
- ruang kosong aneh;
- heading terpisah dari isi;
- equation terpotong;
- tabel keluar margin;
- diagram terlalu kecil;
- orphan/widow yang mengganggu;
- halaman yang terlalu padat dibanding halaman lain.

---

# 36. Perlakuan terhadap Sumber Visual

Jika sumber berupa screenshot atau PDF dengan diagram:

- baca isi visual;
- jangan mengandalkan extracted text saja;
- pastikan diagram/struktur yang penting tidak terlewat.

Jika visual hanya dekoratif, tidak harus direplikasi.

Jika visual mempunyai informasi matematis, informasinya harus dipertimbangkan.

---

# 37. Revisi Modul yang Sudah Ada

Saat diminta memperbaiki modul:

1. jangan menulis ulang seluruh modul tanpa alasan;
2. identifikasi masalah;
3. pertahankan bagian yang sudah baik;
4. perbaiki secara lokal jika memungkinkan;
5. lakukan audit global setelah perubahan lokal.

Jangan merusak konsistensi hanya karena satu bagian sedang diedit.

---

# 38. Mode Review

Jika tugasnya adalah review, jangan langsung rewrite.

Lakukan:

1. identifikasi masalah;
2. kelompokkan masalah:
   - matematis;
   - pedagogis;
   - bahasa;
   - notasi;
   - LaTeX;
   - layout;
3. prioritaskan berdasarkan severity;
4. baru perbaiki jika diminta.

Jika pengguna meminta langsung perbaikan, lakukan review internal tetapi jangan membanjiri pengguna dengan semua detail kecuali relevan.

---

# 39. Mode Pembuatan dari Nol

Jika membuat modul dari sumber:

1. petakan sumber;
2. tentukan apa yang harus dipertahankan;
3. tentukan apa yang dapat dipangkas;
4. susun alur pedagogis;
5. buat draft;
6. audit matematika;
7. audit pedagogi;
8. lakukan compression;
9. integrasikan ke template;
10. compile;
11. visual check.

Jangan memulai dari wording sumber.

Mulai dari struktur konsep.

---

# 40. Mode Translasi/Adaptasi

Jika pengguna meminta “mengikuti PDF”:

artinya:

- isi penting harus tercakup;
- bukan berarti kalimat harus diterjemahkan literal;
- bukan berarti seluruh contoh harus disalin;
- bukan berarti urutan halaman harus sama persis jika alur pedagogis dapat diperbaiki tanpa mengubah scope.

Tetap hormati struktur besar sumber.

---

# 41. Kualitas Bahasa Matematis

Gunakan verba yang tepat:

- “berlaku” untuk sifat/pernyataan;
- “memenuhi” untuk kondisi;
- “didefinisikan” untuk definisi;
- “diperoleh” untuk hasil;
- “menghasilkan” untuk proses konstruksi;
- “menentukan” untuk uniqueness/determination;
- “menunjukkan” untuk implication/evidence;
- “membuktikan” hanya jika benar-benar ada bukti.

Hindari penggunaan “terbukti” setelah sekadar contoh numerik.

---

# 42. Penggunaan “Jelas”, “Tentunya”, dan Sejenisnya

Hindari kata:

- jelas;
- tentu;
- trivially;
- obvious;
- mudah dilihat;

jika langkahnya justru perlu dijelaskan.

Jika memang elementary dan tidak perlu dibahas, cukup lanjutkan tanpa komentar.

---

# 43. Kuantor dan Domain

Jangan membiarkan kalimat seperti:

> untuk semua \(n\)

tanpa domain jika domain penting.

Gunakan secara eksplisit jika diperlukan:

\[
n\in\mathbb Z_{\ge0},
\qquad
n\ge1,
\qquad
x\in S.
\]

Jika domain sudah sangat jelas dari konteks dekat, tidak perlu mengulang berlebihan.

---

# 44. Kasus Batas

Periksa secara aktif:

- \(n=0\);
- \(n=1\);
- himpunan kosong;
- graf satu titik;
- string kosong;
- pohon satu titik;
- matriks ukuran minimum;
- parameter nol;
- parameter negatif jika mungkin;
- nilai maksimum/minimum.

Banyak kesalahan modul muncul pada kasus batas, bukan kasus umum.

---

# 45. Contoh Salah dan Counterexample

Gunakan counterexample jika sangat efektif menunjukkan batas suatu klaim.

Jangan membuat counterexample rumit jika contoh satu baris sudah cukup.

Counterexample harus benar-benar memenuhi asumsi yang relevan dan melanggar kesimpulan.

---

# 46. Jangan Mengklaim Lebih dari Sumber

Jika sumber hanya menunjukkan satu contoh aplikasi, jangan menulis:

> metode ini umum digunakan pada berbagai aplikasi modern

tanpa dukungan.

Jika sumber hanya memberi satu algoritma, jangan menyebutnya:

> algoritma terbaik

tanpa dasar.

Jika ingin menambahkan insight dari luar sumber, lakukan hanya jika diminta atau benar-benar diperlukan, dan bedakan dengan jelas.

---

# 47. Jangan Mengarang Referensi

Jangan membuat:

- nama penulis;
- tahun;
- DOI;
- nomor teorema;
- nomor bab;
- nomor halaman;
- citation key;

jika tidak tersedia.

Jika citation dibutuhkan tetapi data belum ada, tandai sebagai issue daripada mengarang.

---

# 48. Integritas terhadap Materi Sumber

Jika sumber tampak mempunyai kesalahan:

- verifikasi konteks;
- jangan menyebarkan kesalahan tanpa catatan;
- jangan diam-diam mengubah isi substantif;
- jika perlu, gunakan formulasi yang aman dan catat issue.

Jika pengguna meminta “ikuti sumber persis”, beri tahu jika ada masalah matematis yang signifikan.

---

# 49. Standar Ringkasan

Ringkasan akhir modul harus:

- menyebut ide inti;
- bukan mengulang daftar heading;
- tidak terlalu panjang;
- membantu mahasiswa melihat struktur keseluruhan.

Ringkasan bukan tempat memperkenalkan konsep baru.

---

# 50. Standar Capaian Pembelajaran terhadap Isi

Setelah modul selesai, cocokkan setiap capaian dengan isi.

Untuk setiap capaian, harus ada:

- definisi/konsep yang mendukung;
- contoh atau aktivitas bila perlu;
- dan idealnya latihan yang menguji.

Jika satu capaian tidak pernah disentuh, perbaiki capaian atau isi.

---

# 51. Kedalaman Penjelasan

Gunakan kedalaman berbeda untuk jenis materi berbeda.

## Dasar

Untuk definisi awal:

- ringkas;
- konkret;
- contoh sederhana.

## Menengah

Untuk relasi konsep:

- tambah alasan;
- beri contoh.

## Lanjut

Untuk teorema/bukti:

- cukup detail agar argumentasi dapat diikuti;
- jangan hilangkan langkah nontrivial.

Jangan memberi semua bagian kedalaman yang sama.

---

# 52. Prioritas Visual Hierarchy

Urutan penekanan visual:

1. judul section;
2. definisi/teorema utama;
3. contoh utama;
4. pembahasan;
5. catatan;
6. aktivitas.

Jangan membuat semua komponen tampak sama penting.

---

# 53. Kepadatan Halaman

Jangan memaksakan terlalu banyak konten ke satu halaman hanya demi mengurangi page count.

Conciseness diukur dari isi, bukan semata jumlah halaman.

Jika equation atau diagram membutuhkan ruang, beri ruang yang cukup.

---

# 54. Penamaan Section

Gunakan judul yang:

- informatif;
- tidak terlalu panjang;
- mencerminkan isi;
- natural dalam Bahasa Indonesia.

Hindari judul seperti terjemahan literal yang kaku jika ada pilihan lebih natural.

Tetap jaga kesetiaan pada scope sumber.

---

# 55. Penomoran

Pastikan penomoran:

- section;
- subsection;
- definisi;
- teorema;
- contoh;
- gambar;
- tabel;
- latihan

konsisten.

Jika numbering otomatis tersedia, jangan hard-code.

---

# 56. Self-Review Wajib

Setelah modul selesai, lakukan **second-pass review** sebagai reviewer matematika yang kritis.

Periksa sekurang-kurangnya:

1. Apakah materi inti sumber sudah tercakup?
2. Apakah ada konsep penting yang hilang?
3. Apakah ada tambahan yang tidak didukung sumber?
4. Apakah semua definisi well-defined?
5. Apakah domain dan indeks konsisten?
6. Apakah seluruh syarat teorema lengkap?
7. Apakah bukti mencakup semua kasus?
8. Apakah kesimpulan tepat sesuai klaim?
9. Apakah equality yang perlu dua arah sudah dibuktikan dua arah?
10. Apakah ada miskonsepsi yang belum diantisipasi?
11. Apakah ada kalimat yang benar tetapi menyesatkan?
12. Apakah terminologi konsisten?
13. Apakah notasi konsisten?
14. Apakah cross-reference benar?
15. Apakah penomoran benar?
16. Apakah persamaan profesional?
17. Apakah TOC benar?
18. Apakah reference resolved?
19. Apakah masih ada `??`, placeholder, TODO, atau teks sementara?
20. Apakah dokumen compile tanpa error?
21. Apakah layout hasil compile baik?
22. Apakah bahasa terasa natural?
23. Apakah modul terlalu verbose?
24. Apakah ada bagian terlalu ringkas?
25. Apakah latihan sesuai isi?
26. Apakah capaian pembelajaran benar-benar tercapai oleh materi?
27. Apakah istilah konsisten dengan modul lain?
28. Apakah ada perubahan yang tidak diminta?
29. Apakah source coverage cukup?
30. Apakah hasil final benar-benar siap dipakai mahasiswa?

---

# 57. Editorial Compression Wajib

Setelah mathematical audit dan pedagogical audit:

- baca ulang seluruh modul;
- potong repetisi;
- gabungkan kalimat;
- hapus contoh berlebih;
- sederhanakan transisi;
- perpendek penjelasan yang terlalu panjang.

Jangan melakukan compression sebelum mathematical audit selesai karena dapat menghilangkan syarat penting.

Urutan:

> **benar dulu → jelas → baru dipadatkan**

---

# 58. Compile Check Wajib

Setelah compression:

1. compile;
2. perbaiki error;
3. compile ulang;
4. selesaikan reference;
5. periksa TOC;
6. periksa layout;
7. compile final.

Dokumen final tidak boleh mengandung:

- compile error;
- `??`;
- TOC kosong;
- undefined reference;
- equation terpotong;
- halaman rusak.

---

# 59. Final Visual Check Wajib

Setelah compile final:

- inspect PDF;
- cek beberapa halaman representatif;
- cek halaman dengan content paling padat;
- cek halaman dengan diagram;
- cek halaman terakhir.

Jika hasil visual masih buruk, pekerjaan belum selesai walaupun `.tex` compile.

---

# 60. Laporan Akhir Agent

Setelah pekerjaan selesai, laporan kepada pengguna harus ringkas.

Sebutkan:

- perubahan yang diterapkan dan file yang diubah;
- verifikasi yang benar-benar dilakukan, tingkat A/B/C bila menyangkut LaTeX, serta hasil pemeriksaan visual yang nyata;
- hal yang belum diverifikasi dan isu penting yang masih ada.

Jangan menyebut “kompilasi final berhasil”, “semua warning selesai”, “PDF siap digunakan”, atau “visual telah diaudit” tanpa bukti pemeriksaan yang sesuai.

Jangan menampilkan seluruh proses internal audit kecuali diminta.

Jika tidak ada issue:

> Modul sudah diperbarui, mathematical audit dan compile check selesai, dan tidak ada reference yang unresolved.

Jangan mengklaim compile berhasil jika compile belum dilakukan.

---

# 61. Update `STATE.md`

Jika workflow project menggunakan `STATE.md`, setelah pekerjaan substansial:

- update current task;
- tandai yang selesai;
- catat open issue;
- catat next action.

Jangan memasukkan aturan permanen baru ke `STATE.md`.

---

# 62. Jangan Mengubah `PETA_PERKULIAHAN.md` Tanpa Alasan

Ubah `PETA_PERKULIAHAN.md` hanya jika:

- pengguna meminta;
- atau perubahan modul memang mengubah scope/urutan perkuliahan.

Perbaikan wording pada modul tidak otomatis membutuhkan perubahan peta.

---

# 63. Jangan Mengubah Template Global untuk Masalah Lokal

Jika satu halaman jelek:

1. periksa konten;
2. periksa environment;
3. periksa spacing lokal;
4. baru pertimbangkan perubahan template.

Jangan mengubah class/style global hanya untuk memperbaiki satu box.

---

# 64. Jangan Melakukan Scope Creep

Jika diminta membuat Pertemuan 5:

- jangan memperbaiki Pertemuan 1–4 tanpa alasan;
- jangan redesign seluruh project;
- jangan menambah chapter lain;
- jangan mengubah naming convention global.

Jika menemukan issue di luar scope, catat saja jika penting.

---

# 65. Perlakuan terhadap File yang Sudah Baik

Jangan menulis ulang bagian yang sudah baik hanya karena agent dapat membuat versi lain.

Tujuan revisi adalah peningkatan kualitas, bukan memaksimalkan perubahan.

---

# 66. Prioritas Keputusan

Jika terdapat konflik, gunakan urutan berikut:

1. **kebenaran matematis**;
2. **kesetiaan pada cakupan sumber**;
3. **kejelasan konsep**;
4. **kelengkapan materi inti**;
5. **alur pedagogis**;
6. **konsistensi project**;
7. **conciseness**;
8. **kemiripan wording dengan sumber**.

Jangan mempertahankan kalimat sumber hanya karena kalimat itu ada di buku jika versi yang lebih natural menyampaikan matematika yang sama dengan lebih jelas.

---

# 67. Prinsip Akhir

Setiap modul harus terasa seperti:

> **seorang dosen matematika memahami sumbernya, memilih inti yang penting, menyusun ulang dengan alur yang lebih baik, memeriksa setiap detail matematis, lalu menulisnya secara concise untuk mahasiswa.**

Bukan seperti:

> **mesin penerjemah yang mengubah chapter textbook menjadi Bahasa Indonesia.**

Dan bukan pula seperti:

> **ringkasan AI yang memotong terlalu banyak isi demi singkat.**

Standar akhir:

> **matematis kuat, pedagogis jelas, bahasa natural, visual rapi, dan siap dipakai.**
