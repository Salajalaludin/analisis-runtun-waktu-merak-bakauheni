# Analisis Runtun Waktu: Volume Kendaraan Merak-Bakauheni (2023-2024)

# Set direktori kerja ke lokasi skrip jika dijalankan via command line
args <- commandArgs(trailingOnly = FALSE)
file_arg <- grep("^--file=", args, value = TRUE)
if (length(file_arg) > 0) {
  setwd(dirname(normalizePath(sub("^--file=", "", file_arg))))
}

# Data volume kendaraan bulanan (ribu unit)
vol_2023 <- c(420, 410, 430, 780, 460, 470, 460, 480, 440, 450, 460, 600)
vol_2024 <- c(450, 440, 460, 820, 490, 500, 495, 510, 470, 480, 490, 640)
volume <- c(vol_2023, vol_2024)

bulan <- c("Jan", "Feb", "Mar", "Apr", "Mei", "Jun",
           "Jul", "Agu", "Sep", "Okt", "Nov", "Des")

# 1. Objek time series (ts)
ts_kendaraan <- ts(volume, start = c(2023, 1), frequency = 12)

# Buat folder figures jika belum ada
if (!dir.exists("figures")) {
  dir.create("figures")
}

# Volume per hari, karena jumlah hari tiap bulan berbeda
jumlah_hari <- as.integer(diff(seq(as.Date("2023-01-01"), by = "month", length.out = 25)))
per_hari <- matrix(volume / jumlah_hari, nrow = 2, byrow = TRUE,
                   dimnames = list(c("2023", "2024"), bulan))
print(round(per_hari, 1))

# 1. Plot runtun waktu
png("figures/time-series.png", width = 1800, height = 1100, res = 200)
par(mar = c(4, 4.5, 2.5, 1))
plot(ts_kendaraan,
     type = "o",
     pch = 16,
     xaxt = "n",
     xlab = "Waktu",
     ylab = "Volume (ribu kendaraan)",
     main = "Volume Kendaraan Merak-Bakauheni, 2023-2024")
axis(1, at = time(ts_kendaraan)[seq(1, 24, by = 3)],
     labels = paste(rep(c("Jan", "Apr", "Jul", "Okt"), 2), rep(2023:2024, each = 4)))
dev.off()

# 2. Seasonal plot (perbandingan bulanan 2023 vs 2024)
png("figures/seasonal-plot.png", width = 1800, height = 1100, res = 200)
par(mar = c(4, 4.5, 2.5, 1))
plot(1:12, vol_2023,
     type = "o",
     pch = 16,
     lty = 1,
     col = "black",
     ylim = range(volume),
     xaxt = "n",
     xlab = "Bulan",
     ylab = "Volume (ribu kendaraan)",
     main = "Pola Bulanan Volume Kendaraan")
lines(1:12, vol_2024, type = "o", pch = 17, lty = 2, col = "gray30")
axis(1, at = 1:12, labels = bulan)
legend("topright",
       legend = c("2023", "2024"),
       col = c("black", "gray30"),
       pch = c(16, 17),
       lty = c(1, 2),
       bty = "n")
dev.off()

# 3. Boxplot bulanan (5 kuantil per bulan)
png("figures/boxplot-bulanan.png", width = 1800, height = 1100, res = 200)
par(mar = c(4, 4.5, 2.5, 1))
kuantil_bulan <- sapply(1:12, function(i) quantile(c(vol_2023[i], vol_2024[i])))
bp <- list(stats = kuantil_bulan, n = rep(2, 12), conf = matrix(0, 2, 12),
           out = numeric(0), group = numeric(0), names = bulan)
bxp(bp,
    xlab = "Bulan",
    ylab = "Volume (ribu kendaraan)",
    main = "Volume Kendaraan Menurut Bulan")
dev.off()
