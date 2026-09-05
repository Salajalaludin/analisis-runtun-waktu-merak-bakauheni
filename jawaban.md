# Analisis Fluktuasi dan Lonjakan Musiman Volume Kendaraan di Pelabuhan Merak-Bakauheni

Data yang dianalisis adalah volume bulanan kendaraan yang menyeberang di Pelabuhan Merak-Bakauheni periode Januari 2023 sampai Desember 2024 (dalam ribuan unit), bersumber dari catatan Dinas Perhubungan.

---

## 1. Pembentukan Objek `ts` dan Plot Runtun Waktu

Data dikonversi menjadi objek runtun waktu (`ts`) bulanan dengan periode awal Januari 2023 (`start = c(2023, 1)`) dan frekuensi 12:

```R
vol_2023 <- c(420, 410, 430, 780, 460, 470, 460, 480, 440, 450, 460, 600)
vol_2024 <- c(450, 440, 460, 820, 490, 500, 495, 510, 470, 480, 490, 640)
volume <- c(vol_2023, vol_2024)

ts_kendaraan <- ts(volume, start = c(2023, 1), frequency = 12)
```

Plot runtun waktu disajikan pada gambar berikut:

![Volume Kendaraan Merak-Bakauheni, 2023-2024](figures/time-series.png)

Grafik di atas memuat 24 observasi bulanan. Volume terendah berada pada angka 410 ribu kendaraan (Februari 2023), sedangkan volume tertinggi mencapai 820 ribu kendaraan (April 2024). Rata-rata keseluruhan volume berada pada 504,38 ribu kendaraan. Plot memperlihatkan lonjakan tajam yang terjadi pada bulan-bulan tertentu di setiap tahun, serta tingkat volume tahun 2024 yang tampak sedikit lebih tinggi dibanding tahun 2023.

---

## 2. Identifikasi Komponen Tren

Berdasarkan data observasi, terdapat indikasi kecenderungan peningkatan volume kendaraan (tren positif) secara deskriptif antara tahun 2023 dan 2024.

Alasan yang mendasarinya adalah:
1. Seluruh bulan pada tahun 2024 memiliki volume yang lebih tinggi dibanding bulan yang sama pada tahun 2023. Selisih kenaikan tersebut berkisar antara 30 hingga 40 ribu kendaraan per bulan, dengan rata-rata kenaikan sebesar 32,08 ribu kendaraan.
2. Rata-rata volume bulanan meningkat dari 488,33 ribu kendaraan pada tahun 2023 menjadi 520,42 ribu kendaraan pada tahun 2024.

Meskipun demikian, karena data yang tersedia hanya mencakup 24 observasi bulanan (dua tahun), kenaikan ini baru menunjukkan kecenderungan jangka pendek dan belum dapat disimpulkan sebagai tren jangka panjang yang terbukti secara statistik.

---

## 3. Identifikasi Bulan-Bulan Puncak Kunjungan

Grafik runtun waktu menunjukkan dua bulan puncak volume kendaraan yang berulang di kedua tahun, yaitu:

1. **Bulan April (puncak utama):**
   Volume kendaraan mencapai 780 ribu unit pada April 2023 dan 820 ribu unit pada April 2024. Lonjakan ini berkaitan dengan periode mudik dan arus balik Lebaran (Hari Raya Idul Fitri). Pada tahun 2023, Idul Fitri jatuh pada tanggal 21-22 April, sedangkan pada tahun 2024 jatuh pada tanggal 10-11 April. Tingginya volume kendaraan di Pelabuhan Merak-Bakauheni konsisten dengan lonjakan mobilitas masyarakat yang menyeberang antara Pulau Jawa dan Pulau Sumatera saat libur Lebaran.

2. **Bulan Desember (puncak kedua):**
   Volume kendaraan meningkat menjadi 600 ribu unit pada Desember 2023 dan 640 ribu unit pada Desember 2024. Peningkatan ini berkaitan dengan periode libur Natal dan Tahun Baru (Nataru) di akhir tahun.

Sebagai perbandingan, volume terendah pada kedua tahun terjadi pada bulan Februari (410 ribu pada 2023 dan 440 ribu pada 2024).

---

## 4. Seasonal Plot, Boxplot Bulanan, dan Kesimpulan Pola

Dua grafik berikut digunakan untuk memeriksa pola berulang antartahun:

![Pola Bulanan Volume Kendaraan](figures/seasonal-plot.png)

Grafik pola bulanan (*seasonal plot*) memperlihatkan bahwa pola pergerakan bulanan tahun 2023 dan 2024 berjalan beriringan: titik terendah berada di Februari, melonjak tajam pada April, kembali stabil di pertengahan tahun, dan naik kembali pada Desember. Posisi kurva tahun 2024 secara konsisten berada di atas kurva tahun 2023.

![Volume Kendaraan Menurut Bulan](figures/boxplot-bulanan.png)

Boxplot bulanan memperlihatkan pemusatan nilai tertinggi berada di bulan April (median 800 ribu) dan Desember (median 620 ribu). Karena data hanya terdiri atas dua observasi per bulan, boxplot ini tidak dimaksudkan untuk menggambarkan sebaran distribusi yang lengkap, melainkan untuk memperlihatkan posisi median dan rentang kedua nilai observasi di masing-masing bulan.

### Kesimpulan: Musiman atau Siklis?

Pola variasi pada data ini disimpulkan sebagai **pola musiman**, bukan pola siklis.

Alasannya adalah:
1. **Periode pengulangan tetap:** Fluktuasi dan lonjakan volume berulang pada bulan-bulan yang sama dalam siklus satu tahun (12 bulan), yaitu puncak di April dan Desember serta titik terendah di Februari.
2. **Keterkaitan dengan peristiwa kalender:** Pola perubahan volume bertepatan dengan momen tahunan yang terjadwal pada kalender, yakni libur Lebaran dan libur akhir tahun.
3. **Karakteristik data:** Pola siklis ditandai oleh fluktuasi jangka panjang yang durasinya tidak tetap dan biasanya berlangsung lebih dari satu tahun. Deret waktu 24 bulan ini menunjukkan indikasi musiman yang berulang dalam rentang tahunan, bukan pergerakan siklikal. Dua tahun data ini belum cukup untuk menguji keberadaan siklus multi-tahun.
