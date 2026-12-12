# Definisi Operasional — v1

Menutup lubang #1, #2, #3 dari `model-v0.md`.

## Asal sumber & peringatan penting

Model Entry Tracker ternyata bukan ciptaan orisinal — ini turunan **TTrades Fractal
Model**, metodologi ICT yang terdokumentasi publik. Istilah CISD, IC-CISD, T-Spot, PSP,
SMT semuanya berasal dari sana.

Definisi di bawah diekstrak dari **source Pine open-source** implementasi model yang sama:

| Repo | File | Baris |
|---|---|---|
| `github.com/DeolinNaidoo/crt` | `fractal_clean_single_entry.pine` | 4.172 |
| `github.com/AlphaCoreICT/Fractal-ultra-pro-` | `Fractal Ultra Pro` | 4.074 |

> ⚠️ **Ini BUKAN source Entry Tracker.** Ini implementasi lain dari model yang sama
> keluarga. Kosakata dan struktur cocok, tapi detailnya bisa berbeda. Perlakukan sebagai
> **hipotesis kuat yang harus divalidasi**, bukan kebenaran final. Validasinya tetap
> lewat perbandingan candle-per-candle dengan indikator Fractal_Charts di chart.
>
> Catatan lisensi: kalau nanti ada kode yang dipakai ulang, cek lisensi repo asalnya dulu.

---

## 1. CISD — Change in State of Delivery `[KODE]`

Dari fungsi `FindCISDLevel(extreme_bar_idx, bias)` (`crt`, baris 1248):

**Cara menghitung level-nya:**

1. Mulai dari **candle extreme** (titik manipulasi — low dari sweep untuk setup bullish,
   high untuk bearish)
2. Jalan **mundur** ke belakang, maksimal 500 bar
3. Tentukan warna tiap candle: `close > open` → bullish (+1), `close < open` → bearish (−1),
   `close == open` → doji (0, **dilewati**)
4. Cari candle pertama yang warnanya **sama dengan arah lawan** (`bias` yang dicari)
5. Setelah ketemu, terus mundur **selama warnanya masih sama**; tiap langkah, simpan
   **`open` candle itu**
6. **Berhenti** begitu ketemu candle warna berbeda

**Hasilnya:** level CISD = **`open` dari candle PALING AWAL dalam rangkaian berurutan
candle sewarna, dihitung mundur dari titik extreme.**

**Pemicunya:** harga **close menembus** level itu.

Contoh bullish: ada 4 candle merah berturut-turut lalu low tercapai. Level CISD = open
candle merah **pertama** dari empat itu. Saat ada close di atasnya → CISD terpicu.

Dikonfirmasi oleh komentar di baris 2003:
> "MOST RECENT contiguous opposite-colored run (mirrors FindCISDLevel's backward walk)"

---

## 2. IC-CISD — Intracandle CISD `[KODE]`

Dari tooltip input (`crt`, baris 902):
> "Same-side IC-CISD after main CISD confirm through C5 (stops on setup or C4 invalid).
> Extreme marked with a dot."

**Bedanya dengan CISD biasa:**

| | CISD | IC-CISD |
|---|---|---|
| Arah | reversal (melawan run) | **same-side** (searah bias) |
| Kapan | di titik manipulasi | **setelah CISD utama confirm** |
| Jendela | — | sampai **C5**, berhenti kalau C4 invalid |

Jadi IC-CISD bukan sinyal mandiri — dia **pemicu entry lanjutan** setelah CISD utama
mengkonfirmasi arah. Mekanismenya sama (close menembus open dari rangkaian sewarna),
tapi dicari **searah bias**, bukan melawan.

**Penandaan stage** (baris 207, 2508):
- `ic_current_stage` = 3, 4, atau 5 — menandai IC-CISD ini muncul di continuation candle mana
- Bisa di-filter per stage lewat setting (`ic_show_c3` / `c4` / `c5`)

**Invalidasi C4** (baris 2496–2503):
- Setup bullish: `low < c3_extreme` → zona entry gugur
- Setup bearish: `high > c3_extreme` → zona entry gugur

Catatan: deskripsi Entry Tracker menyebut C3/C4 saja, sementara kode ini sampai C5.
**Perbedaan yang harus dicek saat validasi.**

---

## 3. Protected Swing `[KODE]`

Ini letak stop loss. Dari `DirectionalProtectedSwing()` (baris 1385) dan komentar
baris 2008–2030:

**Pembentukannya:**
> "every new opposing run may form the next protected swing"

Setiap rangkaian candle berlawanan arah yang baru **berpotensi** jadi protected swing
berikutnya.

**Penyaringannya** (komentar baris 1383–1384):
> "Bullish setups keep only higher/equal protected lows. Bearish setups keep only
> lower/equal protected highs. A taken level is no longer protection."

| Setup | Yang disimpan | Yang dibuang |
|---|---|---|
| Bullish | protected **low** yang lebih tinggi/sama | yang lebih rendah |
| Bearish | protected **high** yang lebih rendah/sama | yang lebih tinggi |

**Invalidasi:** level yang sudah **ditembus wick** (`wick beyond the dot`) berhenti jadi
proteksi — di chart jadi abu-abu (baris 905).

**Jendela berlaku:** `ProtectedSwingWindowActive()` — hanya selama setup CRT induknya
masih aktif (baris 1370–1373).

Di chart ditandai **titik (dot)** di ujung garis IC-CISD.

---

## Status lubang setelah v1

| # | Lubang | Status |
|---|---|---|
| 1 | CISD 15m | ✅ **Tertutup** (perlu validasi) |
| 2 | IC-CISD | ✅ **Tertutup** (perlu validasi; beda C4 vs C5) |
| 3 | Protected swing | ✅ **Tertutup** (perlu validasi) |
| 4 | Definisi swing (lookback) | 🔶 Sebagian — ada di kode, belum diekstrak |
| 5 | "dalam 10%" weekly draw | ❌ Khas Entry Tracker, tidak ada di repo ini |
| 6 | T-Spot | 🔶 Ada 35 kemunculan di repo AlphaCore, belum diekstrak |
| 7 | PSP | 🔶 Ada 140 kemunculan di `crt`, belum diekstrak |
| 8 | SMT presisi | 🔶 Ada 342 kemunculan di AlphaCore, belum diekstrak |
| 9 | "dekat" draw | ❌ Khas Entry Tracker |
| 10 | candle equilibrium | 🔶 Ada layer EQ di kode (baris 3493) |
| 11 | Setting yang dia pakai | ❌ Butuh screenshot video |
| 12 | Sinyal mana yang dia skip | ❌ Butuh video |

**Tiga lubang yang memblokir implementasi sudah tertutup.** Sisanya bisa dikerjakan
paralel atau ditunda.

Yang tersisa dan hanya bisa dari video/chart: #5, #9, #11, #12 — semuanya khas
Entry Tracker, bukan bagian dari model generik.
