# Pengenalan statistika deskriptif
# Bisa install packages "ggplot2" terlebih dahulu
install.packages(ggplot2)
# Setelah selesai, lanjut load "ggplot2" tadi
library(ggplot2)
# Kita dapat melihat banyak dataset yang tersedia untuk latihan mengolah data
msleep
# Untuk melihat rincian data pada script, ketik View(msleep)
View(msleep)
# Terlihat 80 Data dari nama hewan, genus, waktu tidur dan lain-lain. Namun terdapat data yang belum terisi pada kolom tertentu
head(msleep)
tail(msleep)
# Cari informasi terkait data yang kita ulik tadi (untuk mengetahui jumlah baris kolom)
dim(msleep)
# Cari informasi terkait tipe data setiap 11 variabel (bagian kolom paling atas)
str(msleep)
# Ketahui vektor yang mengandung nama dari 11 variabel tadi
names(msleep)
# Jika bingung dengan setiap perintah yang ingin kita jalankan tadi, monggo ditanya
?msleep
?objects
?ls
?data
# Atau gunakan "help(...)" untuk mengetahui keterangannya
help(objects)
# Kita dapat summarize data untuk mengetahui keterangannya
summary(msleep)
# Dapat dilihat mean, median, min & max, lalu tiap quartile dan keterangan lainnya
# Jika ingin mengetahui salah satu bagian dari rincian data yang kita inginkan, dapat ketik "msleep$...(yang kita mau)"
msleep$sleep_total
msleep$genus
# Bisa kita cari juga nilai rerata, data tengah serta rincian lainnya (standar deviasi, varians, dll)
mean(msleep$sleep_total)
mean(msleep$awake)
mean(msleep$bodywt)
mean(msleep$name)
# Warning? Ya karena dari argument data tersebut bersifat character, bukan numeric
sd(msleep$sleep_total)
var(msleep$sleep_rem)
?quantile
sum(msleep$sleep_total > 8)
min(msleep$sleep_rem)
# Jika terdapat NA pada hasil kode tadi, silahkan dapat di set "na.rm = TRUE" untuk menjalankannya
min(msleep$sleep_rem, na.rm = TRUE)
var(msleep$sleep_total)
var(msleep$sleep_rem)
# Kalau data lengkap aman, tapi kalau datanya ada yang NA, ubah dulu 
var(msleep$sleep_rem, na.rm = TRUE)
# Ayo kita buat/cari korelasi dari data msleep lalu plot datanya
cor(msleep$sleep_total, msleep$sleep_cycle, use = "complete.obs")
plot(msleep$sleep_total, msleep$sleep_cycle)
library(ggplot2)
ggplot(msleep, aes(x = sleep_total, y = sleep_rem)) + geom_point()
plot(msleep$sleep_total, msleep$sleep_rem, pch = 16)
grid()
# Yuk kita rapikan penyajiannya
ggplot(msleep, aes(sleep_total, sleep_rem)) + 
  geom_point(colour = "red") +  
  xlab("Total Sleep Time (h)") + 
  ylab("Total Sleep REM") + 
  theme_minimal()
# Mari kita lihat hubungan antara brain weight dan sleep total
ggplot(msleep, aes(brainwt, sleep_total, colour = vore)) +
  geom_point() +
  xlab("Brain weight") +
  ylab("Total sleep time") 
# Terdapat data outlier pada plot tersebut, mari kita limitasi dengan " + xlim (0, ...n)
ggplot(msleep, aes(brainwt, sleep_total, colour = vore)) +
  geom_point() +
  xlab("Brain weight") +
  ylab("Total sleep time") + xlim (0, 1.5)
# "geom_..." merupakan bentuk representasi geometris dari data yang ada pada saat plot
