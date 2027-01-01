# Analisis Runtun Waktu Volume Kendaraan Merak-Bakauheni

Analisis runtun waktu volume kendaraan yang menyeberang di Pelabuhan Merak-Bakauheni selama Januari 2023 sampai Desember 2024 menggunakan R.

Analisis mencakup pembentukan objek `ts`, visualisasi runtun waktu, identifikasi kecenderungan tren, pengamatan puncak volume kendaraan pada periode Lebaran dan Natal-Tahun Baru, serta perbandingan pola bulanan melalui seasonal plot dan boxplot.

## Tujuan analisis

Analisis ini dilakukan untuk:

1. Membentuk objek time series bulanan di R.
2. Mengidentifikasi kecenderungan tren pada data.
3. Mengidentifikasi bulan dengan volume kendaraan tertinggi.
4. Membandingkan pola bulanan antar-tahun.
5. Menentukan apakah pola yang terlihat lebih bersifat musiman atau siklis.

## Data

Data berasal dari soal latihan (`studi-kasus.md`), yang menyebutnya sebagai catatan Dinas Perhubungan. Angkanya belum dicocokkan dengan data resmi. Angkanya bulat, dan kenaikan 2024 tepat 30 ribu di 9 dari 12 bulan, pola yang jarang muncul pada data lapangan. Jadi hasil di sini adalah latihan metode, bukan gambaran resmi lalu lintas pelabuhan.

Data terdiri dari 24 observasi bulanan:

- Periode: Januari 2023 - Desember 2024
- Frekuensi: bulanan
- Satuan: ribu kendaraan
- Jumlah observasi: 24

## Hasil utama

Beberapa pola yang terlihat dari data:

- Setiap bulan pada 2024 lebih tinggi daripada bulan yang sama pada 2023, rata-rata naik 32 ribu kendaraan (6,6%).
- Puncak tertinggi terjadi pada April, bertepatan dengan periode Lebaran.
- Puncak ini mengikuti Lebaran, bukan bulan April. Pada 2025 dan 2026 Lebaran jatuh di bulan Maret, jadi puncaknya diperkirakan ikut bergeser.
- Puncak lain terlihat pada Desember, bertepatan dengan periode Natal dan Tahun Baru.
- Total terendah ada di Februari, tetapi dihitung per hari bulan paling sepi adalah Januari.
- Pola yang terlihat lebih konsisten dengan pola musiman daripada pola siklis.
- Karena data hanya mencakup dua tahun, kesimpulan mengenai tren jangka panjang masih terbatas.

## Struktur project

```text
.
├── analisis-merak-bakauheni.Rmd
├── analisis-merak-bakauheni.html
├── analisis_runtun_waktu.R
├── studi-kasus.md
├── jawaban.md
├── figures/
│   ├── time-series.png
│   ├── seasonal-plot.png
│   └── boxplot-bulanan.png
├── README.md
└── LICENSE
```

## Menjalankan analisis

Buat ulang grafik di `figures/`, lalu render laporan R Markdown:

```powershell
Rscript analisis_runtun_waktu.R
Rscript -e "rmarkdown::render('analisis-merak-bakauheni.Rmd')"
```

## Publikasi

Laporan HTML dapat dipublikasikan melalui RPubs. Tautan publikasi di sini:

[Lihat di Rpubs](https://rpubs.com/Orion-Synapse/ARWVKMB)


## Teknologi

- R
- R Markdown
- knitr
- rmarkdown
- Base R graphics

## Lisensi

Project ini menggunakan MIT License. Lihat file `LICENSE` untuk detail.
