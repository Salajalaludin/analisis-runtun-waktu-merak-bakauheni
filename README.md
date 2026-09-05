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

Data terdiri dari 24 observasi bulanan:

- Periode: Januari 2023 - Desember 2024
- Frekuensi: bulanan
- Satuan: ribu kendaraan
- Jumlah observasi: 24

## Hasil utama

Beberapa pola yang terlihat dari data:

- Volume kendaraan pada 2024 lebih tinggi dibandingkan bulan yang sama pada 2023.
- Puncak tertinggi terjadi pada April, bertepatan dengan periode Lebaran.
- Puncak lain terlihat pada Desember, bertepatan dengan periode Natal dan Tahun Baru.
- Pola yang terlihat lebih konsisten dengan pola musiman daripada pola siklis.
- Karena data hanya mencakup dua tahun, kesimpulan mengenai tren jangka panjang masih terbatas.

## Struktur project

```text
.
├── analisis-merak-bakauheni.Rmd
├── analisis_runtun_waktu.R
├── studi-kasus.md
├── figures/
│   ├── time-series.png
│   ├── seasonal-plot.png
│   └── boxplot-bulanan.png
├── README.md
└── LICENSE
```

## Menjalankan analisis

Render laporan R Markdown dari terminal:

```powershell
Rscript -e "rmarkdown::render('analisis-merak-bakauheni.Rmd')"
```

## Publikasi

Laporan HTML dapat dipublikasikan melalui RPubs.

Tambahkan tautan publikasi di sini:

```text
[Lihat di Rpubs](https://rpubs.com/Orion-Synapse/ARWVKMB)
```

## Teknologi

- R
- R Markdown
- knitr
- rmarkdown
- Base R graphics

## Lisensi

Project ini menggunakan MIT License. Lihat file `LICENSE` untuk detail.
