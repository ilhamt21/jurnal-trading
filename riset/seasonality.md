# Seasonality (pola kalender) — uji 11 instrumen

Data: Dukascopy H1 → harian (EURUSD, GBPUSD, USDJPY, AUDUSD, NZDUSD, USDCAD, USDCHF, XAUUSD, XAGUSD; 2007–Mar 2023), GBPUSD disambung Exness s/d Jul 2026, Nikkei 2006–2024, S&P 500 2005–2023.
Grid: 48 tanggal mulai (tgl 1/8/15/22 tiap bulan) × 7 lama tahan (5–60 hari trading) × BUY/SELL × 11 instrumen = 7.392 jendela. Exit berdasarkan waktu (close harian).
Pemilihan di tahun ≤2015, pembuktian di 2016+.

## Peringatan utama
- Dari 7.392 jendela, 13 punya WR 100% di 2007–2015. **Secara kebetulan saja diperkirakan muncul 15.** Di 2016+ WR mereka rata-rata hanya 59%.
- Jadi "WR 90% di masa lalu" sendirian tidak berarti apa-apa. Yang dicari: WR tinggi di periode latih DAN validasi, dan punya alasan ekonomi.

## Yang lolos dua periode (WR latih ≥85% & validasi ≥80%)

| Instrumen | Mulai | Tahan | Arah | WR total | Rata-rata | Terburuk | Alasan |
|---|---|---|---|---|---|---|---|
| **XAUUSD** | 22 Des | 20 hari | BUY | **88% (14/16)** | +3,7% | −1,4% (close), −4,3% intraperiode | Musiman emas Jan: permintaan India/Tiongkok, rebalancing awal tahun; dikenal luas |
| XAGUSD | 22 Des | 20 hari | BUY | 86% (12/14) | +5,2% | −1,2% / −7,0% | Ikut emas, lebih liar |
| USDCHF | 15 Nov | 60 hari | SELL | 94% (15/16) | +1,6% | −6,5% | Tidak ada alasan jelas; satu tahun rugi besar |
| NZDUSD | 22 Des | 5 hari | BUY | 93% (14/15) | +1,1% | −0,2% | Akhir tahun likuiditas tipis; gerak kecil |
| SP500 | 8 Mar | 40 hari | BUY | 89% (17/19) | +4,7% | −4,8% / −18,5% (2020) | Tren naik saham jangka panjang |

**Yang paling layak: emas BUY 22 Desember, tahan ±20 hari trading (s/d ±20 Januari).** 16 tahun: 14 menang. Dengan SL 3% (close harian): WR 81%, rata-rata +3,2%, rugi maks −3%.
Nikkei: tidak ada jendela yang bertahan (15 Des 5 hari: 100% di latih, 50% di validasi).

## Catatan
- Emas 2016–2025 tren naik kuat → WR BUY ikut terangkat. 2024 dan 2025 belum diuji (data Dukascopy berhenti Mar 2023) → perlu ekspor XAUUSD dari Exness.
- 1 trade/tahun = 16 sampel. WR "88%" sebenarnya rentang ±65–97%.
- Risiko per trade harus kecil: pergerakan intraperiode bisa −4% walau akhirnya untung.

---

# Bagian 2: uji ulang 10 tahun terakhir, 11 instrumen (Des 2026)

Data: Dukascopy harian 2007–Mar 2023 (9 pair/logam), GBPUSD disambung Exness s/d Jul 2026, Nikkei 2006–2024, S&P 500 2000–2023.

## Uji kebetulan (multiple testing) — hasil terpenting

Scan 11 instrumen × 12 bulan × 2 arah = **264 kombinasi**. Filter: WR ≥70% di 10 tahun terakhir DAN arah sama di periode sebelumnya.
- Lolos filter: **28 kombinasi**.
- Kalau urutan tahun diacak (pola musiman dihapus), rata-rata **25,2 kombinasi tetap lolos** (rentang 19–30).

**Kesimpulan: daftar 28 "pola musiman" itu tidak lebih dari kebetulan.** Jadi cara mencari seasonality dengan scan tanggal/bulan **tidak sah**, berapa pun bagusnya angkanya. Ini kesalahan yang sama dengan scan 1.200 kombinasi di Nikkei.

## Cara yang sah: hipotesis yang sudah dikenal SEBELUM melihat data

Entry open hari trading pertama bulan tersebut, SL 3% (R = hasil ÷ 3%), keluar akhir bulan.

| Hipotesis (alasan ekonomi) | n | WR | R | 10 thn | Latih | Validasi |
|---|---|---|---|---|---|---|
| **Emas Januari** (permintaan fisik Asia, rebalancing) | 17 | 59% | **+0,88R** | +1,13R | +0,84 | +0,92 |
| Nikkei November–Desember | 19 | 47% | +0,46R | +0,76R | +0,28 | +0,66 |
| S&P November ("best six months") | 24 | 58% | +0,43R | +0,62R | +0,24 | +0,81 |
| S&P April | 24 | 58% | +0,40R | +0,81R | +0,06 | +1,08 |
| S&P September SELL | 24 | 46% | +0,37R | +0,15R | +0,42 | +0,25 |
| S&P Desember (Santa rally) | 24 | 62% | +0,33R | +0,25R | +0,22 | +0,56 |
| Nikkei Agustus SELL (Obon) | 19 | 53% | +0,24R | +0,09R | +0,64 | −0,20 |
| USD/JPY Januari SELL (repatriasi yen) | 17 | 59% | +0,18R | +0,37R | +0,11 | +0,26 |
| Emas Agustus–September (festival India) | 16 | 31% | −0,08R | −0,81R | +0,41 | −0,72 |

**8 dari 9 hipotesis positif, rata-rata +0,36R.** Ini kebalikan dari hasil scan: hipotesis yang punya alasan ekonomi bertahan, yang hanya ditemukan lewat scan tidak.

## Portofolio (6 hipotesis dikenal yang ≥+0,25R di semua periode)
Emas Jan, S&P Apr/Nov/Des, Nikkei Nov, USDJPY Jan SELL.

**n=125 · WR 58% · +0,44R per trade · total +54,7R · 5 trade/tahun · 17 dari 25 tahun positif.**

Risiko 1% per trade → ±+2,2%/tahun. Risiko 3% per trade (satu posisi sekali waktu, SL 3% = 1R) → ±+6,6%/tahun.

## Catatan & batas
- Tahun terburuk −4,2R (2011), 2022 −3,2R, 2007 −2,3R. Tidak ada tahun rugi parah karena SL tetap 3%.
- Emas Januari belum teruji 2024–2026 (data Dukascopy berhenti Mar 2023) → perlu ekspor XAUUSD dari broker.
- Tiga dari enam setup adalah S&P/Nikkei bulan yang sama-sama "akhir tahun" → korelasinya tinggi, bukan 6 taruhan independen.
- Pola musiman bisa hilang setelah dikenal luas. Ini risiko nyata, bukan teori.

---

# Bagian 3: uji lintas 10 index saham dunia (Des 2026)

Data: Oanda M1 → harian (SPX500, NAS100, US2000, UK100/FTSE, FR40/CAC, NL25/AEX, AU200/ASX, JP225) 2005–Mei 2020; Histdata (GER30/DAX, ESTX50/Eurostoxx) 2010–2018. Sumber: repo GitHub `FutureSharks/financial-data`.

## Uji out-of-sample terkuat: hipotesis yang sama di 10 pasar

Hasil bagian 2 (S&P November +0,43R, Desember +0,33R, September SELL +0,37R) **tidak bertahan** saat diterapkan ke 10 index, SL 3%, keluar akhir bulan:

| Setup | Gabungan 10 index | Index positif |
|---|---|---|
| November BUY | **−0,08R** | 5/10 |
| Desember BUY | +0,03R | 6/10 |
| September SELL | **−0,09R** | 3/10 |
| Januari BUY | ±0R | 6/10 |
| Mei SELL | +0,11R | 7/10 |
| **April BUY** | **+0,22R** | 7/10 |

Portofolio Nov+Des+Apr+Sep di 10 index: +0,02R, 544 trade, 8 dari 16 tahun positif, DD −86R. **Hampir nol.**

Artinya hasil bagus di S&P/Nikkei pada bagian 2 sebagian besar keberuntungan pasar tertentu, bukan efek musiman yang nyata. Menerapkan hipotesis ke pasar baru adalah uji paling keras, dan sebagian besar gagal.

**Penyebab tambahan: SL 3% terlalu sempit** untuk posisi sebulan di index (gerak harian 1–1,5%). November BUY: SL 3% → −0,08R; SL 8% → +0,02R; tanpa SL → +0,22R. SL memotong posisi yang akhirnya untung.

## Yang BERTAHAN: efek "best six months" (Nov–Apr) sebagai satu posisi 6 bulan

Ini bentuk asli efeknya di literatur, bukan per bulan.

| Index | Nov–Apr | Mei–Okt | Selisih |
|---|---|---|---|
| DAX | +8,4% | +0,5% | +7,9% |
| Nikkei | +6,1% | −0,2% | +6,3% |
| AEX | +4,1% | −1,7% | +5,8% |
| Russell 2000 | +6,0% | +0,7% | +5,3% |
| S&P 500 | +5,4% | +1,8% | +3,6% |
| CAC | +2,9% | −0,7% | +3,6% |
| ASX | +2,8% | +0,6% | +2,2% |
| FTSE | +2,0% | −0,1% | +2,1% |
| Eurostoxx | +2,8% | +0,9% | +1,9% |
| Nasdaq | +7,7% | +6,0% | +1,6% |

**Nov–Apr lebih tinggi dari Mei–Okt di 10 dari 10 index.** Rata-rata +4,8% vs +0,8%.

Dengan SL 8% (lebar, sesuai horizon 6 bulan): **+0,38R per posisi, WR 59%, 10 dari 10 index positif, 8–9 posisi/tahun, DD −19R.**
SL 5% → +0,23R (6/10 positif); SL 10% → +0,30R. SL 8% optimal tapi angka ini dipilih dari data, jadi anggap kisaran +0,25 s/d +0,38R.

Musim rugi: 2007/08 (krisis), 2015/16, 2018/19 (semua −1R penuh). Musim terbaik 2012 (+1,94R rata-rata).

## Turn of month (akhir bulan) — frekuensi tinggi
Beli 3 hari sebelum tutup bulan, tahan 5 hari, SL 2%: **+0,059R per trade**, 1.630 trade, 109 trade/tahun, 9 dari 10 index positif, DD −40R.
Positif tapi terlalu kecil untuk menutup biaya nyata. Dan melemah: 2005–2013 positif, 2014–2020 mayoritas negatif.

## Kesimpulan bagian 3
Satu-satunya efek musiman yang bertahan di 10 pasar: **beli index saham awal November, tahan sampai akhir April, SL 8%**. +0,25 s/d +0,38R, 8–9 posisi/tahun (satu per index).
Pola musiman per bulan (November, Desember, September) **tidak terbukti** di luar S&P. Bagian 2 dikoreksi.
