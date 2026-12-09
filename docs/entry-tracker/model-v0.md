# Entry Tracker — Ekstraksi Model v0

**Sumber:** deskripsi publik script `Entry Tracker` by `@Fractal_Charts`
`tradingview.com/script/3VeDGYsu-Entry-Tracker-by-Fractal-charts/`

**Status source code:** TERTUTUP (protected). Halaman script tidak menampilkan blok
"Source code" — hanya tombol "Use on chart". Logika internal tidak bisa dibaca.

**Status dokumen:** v0 — hasil ekstraksi dari deskripsi saja. Belum divalidasi ke
video, belum divalidasi ke chart. Setiap baris di bawah diberi label sumber.

Label:
- `[E]` eksplisit — dinyatakan langsung di deskripsi
- `[T]` tersirat — kesimpulan saya dari teks, bukan pernyataan langsung
- `[?]` tidak terdefinisi — perlu video / observasi chart / tanya author

---

## 0. Kerangka

Model intraday lengkap di chart **15 menit**, berurutan lima langkah:

```
weekly draw  →  daily bias  →  4H confirmation  →  15m CISD  →  IC-CISD  →  entry
```

`[E]` Script hanya menandai bagian model yang **sejalan dengan bias hari itu**,
bukan semua pola yang dia temukan.
`[E]` Ada tabel di chart yang menunjukkan hari itu sedang di langkah mana.
`[E]` Dirancang untuk chart 15m; data 4H dan daily ditarik otomatis.
`[E]` Berlaku untuk forex, CFD, indeks, metal, futures. Sesi mengikuti jam bursa simbol.

---

## 1. Weekly Draw

`[E]` Open minggu baru dibandingkan dengan **range minggu lalu**.
`[E]` Open lebih dekat ke **PWH** (previous week high) → draw **bullish**.
`[E]` Open lebih dekat ke **PWL** (previous week low) → draw **bearish**.
`[E]` Open dekat tengah range (**dalam 10%**) → **netral**.

`[?]` **"dalam 10%"** — 10% dari apa? Kemungkinan: pita ±5% di sekitar midpoint,
atau pita 10% penuh (midpoint ±10%). Beda tafsir = beda hasil. **Harus dipastikan.**

---

## 2. Daily Bias (mode Auto)

`[E]` Dibaca **saat daily open**, dari **candle yang baru saja close**.

### Aturan dasar
`[E]` Close **di atas PDH** atau **di bawah PDL** = **continuation** ke arah itu.

### C2 closure (pembalik)
`[E]` Hari menyapu PDH/PDL lalu **close kembali ke dalam** → set bias **berlawanan**.
`[E]` **Syarat wajib:** sweep-nya harus datang dari **daily key level**
(daily swing high/low, atau daily FVG). Tanpa itu, tidak berlaku.

### C-count
`[E]` Close dihitung C2, C3, C4, ...
`[E]` Saat count mencapai **C4** → tabel menandai hari sebagai
**"Trending · expect pullback"**.

### Saat weekly draw tercapai
`[E]` Aturan closure yang sama menentukan bias lanjut atau flip.
`[E]` Flip **di (atau dekat) draw** → ditandai **"skip, or PDH/PDL is the only target"**.
`[?]` **"dekat"** draw — berapa jauh? Tidak terdefinisi.

### Correlated asset (opsional)
`[E]` Aset korelasi dicek dengan aturan yang sama (contoh: DXY untuk EURUSD, ES untuk NQ).
`[E]` Kalau keduanya **tidak sepakat** → bias jadi **netral**.

### Flip intraday
`[E]` 4H C2/C3 closure **melawan bias** di daily key level → bisa **flip bias di tengah hari**.

---

## 3. 4H Confirmation (low / high of the day)

`[E]` Pemicu: **4H C2 atau C3 closure searah bias** yang **menyentuh 4H key level**.

### Jendela waktu — KERAS
`[E]` Hanya **4 candle 4H pertama** hari itu yang dihitung:

| Jenis | Jam NY |
|---|---|
| CFD / forex | 17, 21, 01, 05 |
| Futures | 18, 22, 02, 06 |

`[E]` Tidak ada closure sampai **09:00 NY** (10:00 untuk futures) → tabel menampilkan
**ABANDON DAY**. Hari itu tidak ditradingkan.

### Aturan key level
`[E]` Prioritas pertama: **4H swing** yang berada **di dalam**, **di atas** (bullish) /
**di bawah** (bearish), atau **mewick melewati** FVG terdekat **selama body-nya menahan**.
`[E]` Kalau tidak ada yang memenuhi → **FVG** yang dipakai.
`[E]` Swing yang **tidak punya FVG di dekatnya juga dihitung**.
`[E]` Begitu closure terbentuk → **tidak ada key level baru** yang dilacak hari itu.

`[?]` Definisi "swing" — berapa bar lookback kiri/kanan? Tidak disebut.
`[?]` "FVG terdekat" — radius maksimum? Tidak disebut.
`[?]` "body menahan" — presisinya?

---

## 4. 15m CISD

`[E]` Change in State of Delivery di timeframe 15m yang **mengkonfirmasi 4H closure**.
`[E]` Digambar sebagai garis, dengan **proyeksi standard-deviation**.

`[?]` Definisi operasional CISD tidak dijabarkan sama sekali di deskripsi.
Di literatur ICT umumnya: close menembus open dari rangkaian candle lawan.
Implementasi persisnya bervariasi. **Ini lubang terbesar di dokumen ini.**

---

## 5. IC-CISD (pemicu entry)

`[E]` Dipantau mulai dari **4H candle berikutnya**:
- C3 setelah C2 closure
- C4 setelah C3 closure

`[E]` Tampil **garis putus-putus** saat *armed*.
`[E]` Berubah jadi **garis solid** saat **confirm**, dengan **titik di protected swing**.

`[?]` Kepanjangan "IC" dan definisi operasionalnya — tidak dijelaskan.
`[?]` Definisi "protected swing" — tidak dijelaskan.

---

## 6. Spesifikasi Trade (position tool)

Ini bagian paling berharga — trade-nya **terdefinisi penuh**, bukan sekadar sinyal.

| Komponen | Aturan | Label |
|---|---|---|
| **Pemicu** | IC-CISD confirm | `[E]` |
| **Entry** | **open candle berikutnya** | `[E]` |
| **Stop loss** | **di protected swing** | `[E]` |
| **Take profit** | **R pilihan, default 2R** | `[E]` |
| **Durasi** | box memanjang sampai stop atau target tersentuh | `[E]` |

`[T]` Implikasi: maksimal **1 trade per hari** (model ini mencari "low/high of the day",
dan ada status ABANDON DAY). Ini penting untuk perhitungan sample size backtest.

---

## 7. Yang digambar di chart

`[E]` Label C2 / C3 / C4, candle-1 sweep line, T-Spot box, candle equilibrium
`[E]` Garis CISD dan IC-CISD, titik protected-swing, proyeksi
`[E]` 4H key level yang sedang berlaku
`[E]` **Satu liquidity target pada satu waktu** (PDH/PDL, 4H swing, atau daily swing) —
begitu tersentuh, target berikutnya digambar
`[E]` Garis SMT terhadap aset korelasi, plus deteksi PSP

`[?]` **T-Spot** — tidak didefinisikan di mana pun.
`[?]` **PSP** — tidak didefinisikan. (Umumnya: Precision Swing Point)
`[?]` **candle equilibrium** — kemungkinan 50% range candle, tapi tidak dinyatakan.
`[?]` **SMT** — aturan presisinya tidak dijabarkan.

---

## 8. Isi tabel di chart

`[E]` Bias · status · langkah terakhir yang selesai · daily bias dengan C-count ·
weekly draw (open / hit / flipped) · trust (reversal / continuation / trending) ·
4H key level · 4H closure · SMT · 15m CISD · IC-CISD · detail trade · target berikutnya ·
grade progres 5 langkah

---

## 9. Alerts — relevan untuk otomasi

`[E]` Satu alert dengan kondisi **"Any alert() function call"**.
`[E]` Tiap pesan bisa dinyalakan/dimatikan di settings:

1. Daily bias at the start of the day
2. Low / high of the day (4H C2 / C3 closure)
3. IC-CISD armed
4. **Entry taken**
5. **Stop / take-profit hit**
6. Abandon day

`[T]` Nomor 4 dan 5 membuka jalur otomasi **tanpa perlu menulis ulang logika**:
alert → webhook → bot di VPS → API broker. Lihat catatan di bagian Rencana.

---

## 10. Settings yang tersedia

`[E]` Bias (Auto / Manual) · trading-day end time · history · recap mode (untuk screenshot
bersih) · warna & style tiap gambar · SMT pairs (Auto atau Manual dengan invert) ·
key levels & targets · position tool (R target, warna, label) · posisi & ukuran tabel

`[?]` **Setting apa yang dipakai Fractal_Charts sendiri** — belum diketahui.
Ini target screenshot prioritas tinggi saat memproses video.

---

## 11. Klaim repaint — belum terverifikasi

`[E]` Pernyataan author:
> "Signals are calculated on closed candles; the current candle can still change until it closes."

**Penilaian:** ini pernyataan non-repaint yang eksplisit dan benar bentuknya.
Author yang repaint jarang menulis kalimat ini. Sinyal positif.

**Tapi tetap klaim, bukan bukti.** Yang perlu diuji:

Script ini menarik data **4H dan daily secara otomatis dari chart 15m**. Di Pine Script,
`request.security()` ke timeframe lebih tinggi adalah tempat bug lookahead paling sering
bersembunyi. Elemen yang berisiko: daily bias, 4H key level, 4H closure.

**Rencana uji (butuh akses browser):** Bar Replay di TradingView, maju bar demi bar,
amati apakah label C2/C3/C4, key level, dan garis CISD yang sudah lewat **bergeser atau
hilang**. Kalau diam → non-repaint terkonfirmasi. Kalau bergeser → seluruh proyek berhenti
di sini.

---

## 12. Daftar lubang yang harus ditutup

Diurutkan dari paling memblokir:

| # | Lubang | Dampak kalau salah | Sumber jawaban |
|---|---|---|---|
| 1 | Definisi operasional **CISD 15m** | Fatal — ini pemicu inti | Video |
| 2 | Definisi operasional **IC-CISD** | Fatal — ini pemicu entry | Video |
| 3 | Definisi **protected swing** | Fatal — ini letak stop loss | Video |
| 4 | Definisi **swing** (lookback) | Besar — mempengaruhi semua key level | Video / observasi |
| 5 | **"dalam 10%"** weekly draw | Sedang — menggeser bias | Video / observasi |
| 6 | **T-Spot** | Belum jelas perannya | Video |
| 7 | **PSP** | Belum jelas perannya | Video |
| 8 | Aturan **SMT** presisi | Sedang — filter bias | Video |
| 9 | **"dekat"** draw untuk flag skip | Kecil | Video |
| 10 | **candle equilibrium** | Kecil | Observasi chart |
| 11 | **Setting yang dia pakai** | Besar | Screenshot video |
| 12 | **Sinyal mana yang dia skip** (diskresi) | Besar | Video |

Nomor 1–3 memblokir implementasi ulang. Tanpa itu, backtest tidak bisa dimulai.

---

## 13. Konsekuensi untuk rencana

**Script ini `indicator()`, bukan `strategy()`.** Strategy Tester TradingView tidak bisa
dijalankan padanya. Dan source-nya tertutup, jadi tidak bisa dikonversi.

Artinya untuk backtest, logikanya **harus ditulis ulang dari nol** berdasarkan dokumen ini.

**Masalahnya:** tulisan ulang saya belum tentu setia ke aslinya.

**Solusinya — indikator dia jadi alat ukur kesetiaan:**

1. Tulis ulang sebagai `strategy()` Pine berdasarkan dokumen ini
2. Pasang **indikator asli dia** dan **strategy saya** di chart yang sama
3. Bandingkan: apakah sinyal saya jatuh di candle yang **persis sama** dengan dia?
4. Tidak sama → perbaiki tulisan ulang saya, ulangi dari 2
5. Sama → tulisan ulang terbukti setia → **baru** backtest-nya bermakna

Ini menyelesaikan masalah "backtest menguji kode saya, bukan metode dia" — karena
indikator aslinya jadi ground truth yang bisa dibandingkan candle per candle.

**Catatan sample size:** model ini maksimal 1 trade/hari, dan sering ABANDON DAY.
Data 15m di paket TradingView gratis terbatas (~beberapa ribu bar ≈ 2–3 bulan).
Perkiraan hasil: **40–60 trade**. Itu tipis. 100+ trade butuh paket berbayar.
