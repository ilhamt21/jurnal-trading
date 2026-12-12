# SOP Fractal Charts — "Weekly Draw to Entry"

**Sumber:** aplikasi checklist resmi penulisnya, `fractalchartsspace.com/checklist/`
Diekstrak dari struktur `STEPS` dan `DAILY` di source halaman — ini aturan yang
dia jalankan sendiri, bukan tafsiran dari video.

**Status:** `[RESMI]` — dari penulis langsung. Tingkat kepercayaan tertinggi
dari semua sumber yang kita punya.

Enam langkah. **Jawaban "ya" membuka langkah berikutnya. Jawaban "tidak" memberi
tahu persis apa yang harus ditunggu.**

> Prinsip yang dia tekankan sendiri: *"Waiting is part of the process. No trade is
> also a decision."*

---

## Langkah 1 — Weekly Draw

**Pertanyaan:** Di mana Weekly Draw minggu ini?

Bandingkan **open minggu ini** dengan **PWH** dan **PWL** minggu lalu.

| Kondisi | Hasil |
|---|---|
| Open dekat **PWH** | Draw = **PWH** |
| Open dekat **PWL** | Draw = **PWL** |
| Open di **tengah range** | **Tidak ada draw** → tidak ada trade |
| Draw **sudah tersentuh** minggu ini | Draw sudah selesai tugasnya → langsung ke daily closure, satu hari per satu hari |

Kalau tidak ada draw: *"Without a Weekly Draw there is nothing to aim at."*
Tunggu minggu yang membuka dekat PWH atau PWL.

---

## Langkah 2 — Daily Bias

**Dibaca saat daily close, untuk hari berikutnya.** Tiga sub-pertanyaan berurutan.

### 2.1 — Bagaimana hari itu close?

| Jenis | Definisi |
|---|---|
| **C2 closure** | Menyapu PDH/PDL, lalu **close kembali ke dalam** |
| **C3 closure** | Sweep **gagal close kembali**, lalu hari berikutnya close melewati candle itu |
| **PDH / PDL** | Close **di atas PDH** (bullish) atau **di bawah PDL** (bearish) |
| **Inside** | Close **di dalam** range hari sebelumnya → **PAUSE**, bukan bias |

Inside day → tunggu daily close berikutnya, ulangi.

### 2.2 — Apakah closure itu searah weekly draw?

| Jawaban | Aksi |
|---|---|
| **Ya, mengarah ke draw** | Lanjut ke 2.3 |
| **Tidak, menjauh dari draw** | **TUNGGU.** Cari daily key level tempat harga bisa bereaksi, tunggu C2/C3 closure di sana yang mengarah balik ke draw |
| **Harga sudah mencapai draw** | Masuk ke **flip check** — pakai closure berikutnya untuk lanjut atau balik arah |

Closure hanya dihitung kalau **menunjuk ke arah draw**: closure bullish dengan draw
di atas, atau closure bearish dengan draw di bawah.

### 2.3 — Bisakah dipercaya?

| Jawaban | Hasil |
|---|---|
| Closure ini **sendiri adalah reversal** (C2/C3) di daily key level | ✅ Bias ke arah draw |
| **Reversal sebelumnya** di key level yang memulai gerakan ini | ✅ Close ini melanjutkannya |
| Tidak ada reversal, hari-hari **trending** ke draw → **tunggu pullback** | ⏸ **Disarankan** |
| Tidak ada reversal, **ikut trend closes** saja | ⚠️ Boleh, tapi **confidence rendah** |

Aturan lanjutan: *"After a trusted reversal, each day that closes above (bullish)
or below (bearish) keeps the bias until the draw is reached. An inside close is a pause."*

---

## Langkah 3 — 4H Confirmation

**Pertanyaan:** Sudahkah ada 4H candle yang close di key level searah bias Anda?

Hanya pada **empat 4H candle pertama** hari itu.

**Definisi 4H key level:** swing high/low yang **belum tersentuh**, atau **4H FVG**.
> *"A closure in the middle of nowhere does not count."*

| Jenis closure | Definisi | **Entry window** |
|---|---|---|
| **C2 closure** | C2 menyapu C1 masuk ke key level, lalu close kembali | **C3 dan C4** |
| **C3 closure** | Candle berikutnya close melewati **opening price** dari candle yang mencapai key level | **C4 dan C5** |

Syarat mutlak: harus searah bias, dan **hanya closure yang dihitung — wick saja tidak.**

**Tidak ada closure dalam empat 4H candle pertama → ABANDON THE DAY.**
Tidak ada trade hari itu. Mulai lagi dari Daily Bias di daily close berikutnya.

---

## Langkah 4 — 15m CISD

**Pertanyaan:** Sudahkah 15m mengkonfirmasi closure itu dengan CISD?

Definisi persisnya, dikutip langsung:

> *"price runs into the 4H key level. Mark the open of the **last candle of that run**
> (bearish: the last up-close candle; bullish: the last down-close candle).
> A 15m candle that closes beyond that open is the CISD."*

- CISD harus **searah arah 4H closure**
- Kalau 4H closure gagal sebelum CISD muncul → **ide itu batal**

---

## Langkah 5 — IC-CISD (pemicu entry)

**Pertanyaan:** Sudahkah IC-CISD terkonfirmasi?
> *"This is the entry trigger. Do not act before it confirms."*

| Setelah 4H closure | IC-CISD dicari di dalam |
|---|---|
| **C2 closure** | 4H candle **C3** |
| **C3 closure** | 4H candle **C4** |

**Aturannya sama dengan CISD:** setelah pullback, tandai **open dari candle pullback
terakhir**, tunggu **15m close melewatinya**, searah bias.

> **Entry = CLOSE dari candle yang mengkonfirmasi IC-CISD. Target 2R.**

---

## Langkah 6 — Sizing

Ukuran posisi dihitung **sebelum klik**. Dia menyediakan kalkulator sendiri
(akun, risk %, instrumen, entry, stop → lot/kontrak + target 2R).

---

## Kesalahan umum — daftarnya sendiri

1. Entry **sebelum** IC-CISD confirm
2. Mempertahankan bias yang **sudah dibatalkan** hari itu
3. **Melewati satu langkah** karena chart kelihatan bagus
4. **Menggeser stop atau memperbesar size setelah rugi.** *"A -1R is part of the process."*

---

# ⚠️ Empat pertentangan antar sumber — harus diselesaikan

Ini bagian paling penting dari dokumen ini. Tiga sumber kita **tidak sepakat** di
empat titik, dan semuanya berdampak langsung ke kode.

### 1. Level CISD: candle pertama atau terakhir dari run? `[KRITIS]`

| Sumber | Aturan |
|---|---|
| **Checklist resmi** | open dari candle **TERAKHIR** dari run |
| **Kode `crt`** | open dari candle **PALING AWAL** dalam run berurutan |

Dua-duanya menghasilkan **level yang berbeda**, yang berarti entry dan stop berbeda.
Ini pertentangan paling serius. **Checklist resmi menang** sampai terbukti sebaliknya,
tapi wajib dicek di chart.

### 2. Harga entry `[PENTING]`

| Sumber | Aturan |
|---|---|
| **Deskripsi TradingView** | box digambar dari **open candle berikutnya** |
| **Checklist resmi** | **close dari candle yang mengkonfirmasi** IC-CISD |

Beda satu candle. Berdampak nyata ke hasil backtest.

### 3. C5 — deskripsi indikatornya tidak lengkap `[TERSELESAIKAN]`

Deskripsi TradingView hanya menyebut C3/C4. Checklist menegaskan **C5 ada**
(C3 closure → entry window C4 **dan C5**). Kode `crt` juga punya C5.

**Kesimpulan: deskripsi indikatornya yang kurang lengkap, bukan kodenya.**

### 4. Letak stop loss `[BELUM JELAS]`

| Sumber | Aturan |
|---|---|
| **Deskripsi TradingView** | di **protected swing** |
| **Panduan AlphaCore** | *"strictly at the C2 extreme"* |
| **Checklist resmi** | belum terekstrak — ada di layar sizing |

Perlu dipastikan. Ini menentukan ukuran risiko tiap trade.

---

## Status lubang

| # | Lubang | Status |
|---|---|---|
| 1 | CISD | ⚠️ Definisi resmi ada, tapi **bertentangan dengan kode** |
| 2 | IC-CISD | ✅ **Tertutup** — definisi resmi, jelas |
| 3 | Protected swing / stop | ⚠️ **Tiga sumber, tiga jawaban** |
| 4 | Definisi swing | ✅ "untapped swing high/low, atau 4H FVG" |
| 5 | Weekly draw "10%" | ✅ "dekat PWH/PWL" vs "di tengah"; 10% = implementasi indikatornya |
| 6 | T-Spot | ✅ Tertutup (dari kode) |
| 7 | PSP | ✅ Tertutup (dari kode) |
| 8 | SMT | ✅ Tertutup (dari kode) |
| 9 | "dekat" draw | ✅ Terjawab lewat flip check |
| 10 | candle equilibrium | ✅ Tertutup |
| 11 | Setting yang dia pakai | ❌ Masih butuh screenshot |
| 12 | Sinyal mana yang dia skip | ✅ **Tertutup** — aturan "wait" di tiap langkah adalah diskresinya, dan sudah mekanis |

**10 dari 12 tertutup.** Sisanya: satu butuh screenshot, dan tiga pertentangan di atas
butuh observasi chart untuk diputuskan.
