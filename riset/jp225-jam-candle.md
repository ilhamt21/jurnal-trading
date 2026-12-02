# Uji JP225: candle bullish jam X → BUY jam X+1, SL di wick, TP 0,5R

Data: JP225 FundedNext M5+H1, 1 Jan 2024 – 10 Nov 2026 (16.759 candle H1). Jam New York. Spread median **16 poin** (dipakai di semua uji). Urutan SL/TP dihitung dari M5. Latih = s/d Jun 2025, uji = Jul 2025–Nov 2026.

## Aturan
Candle H1 jam X bullish (close > open) → BUY di open jam X+1, SL = low candle jam X, TP = 0,5 × risiko. Versi SELL = kebalikannya setelah candle bearish. Tutup paksa 6 jam.

## Hasil: semua 24 jam × 2 arah = RUGI

| Jam (NY) | Arah | n | Win | R/trade | Latih | Uji |
|---|---|---|---|---|---|---|
| 20 | BUY | 366 | 62,0% | −0,035 | −0,070 | +0,002 |
| 20 | SELL | 372 | 57,3% | −0,073 | −0,086 | −0,058 |
| 10 | SELL | 346 | 57,8% | −0,080 | −0,064 | −0,096 |
| 10 | BUY | 389 | 58,4% | −0,083 | −0,082 | −0,084 |
| **9** | **BUY** | **376** | **59,3%** | **−0,085** | −0,093 | −0,077 |
| 9 | SELL | 356 | 57,3% | −0,118 | −0,158 | −0,071 |

**45 kombinasi jam × arah: 0 yang positif.** Jam 9 BUY (yang ditanyakan) −0,085R.

Sweep TP (0,3 / 0,5 / 0,75 / 1 / 1,5 / 2 / 3) × 24 jam × 2 arah = 315 kombinasi: **0 positif di kedua periode**. Rata-rata semua TP −0,13 s/d −0,15R. Jadi bukan soal pemilihan TP.

## Sebab: break-even butuh 66,7%, yang tersedia 65,6%

TP 0,5R dengan SL 1R butuh win rate **66,7%** sekadar impas.

| | Dengan spread 16 poin | Tanpa biaya |
|---|---|---|
| Jam 9 BUY | 59,3% → −0,086R | 65,2% → −0,001R |
| Jam 20 BUY | 62,0% → −0,035R | 65,3% → +0,015R |
| Jam 10 SELL | 56,1% → −0,104R | 65,9% → +0,028R |

Win rate rata-rata 24 jam **tanpa biaya: 65,6%** — tepat di bawah ambang impas 66,7%.

**Kesimpulan: polanya hampir persis adil (fair game).** Harga memang lebih sering menyentuh +0,5R dulu daripada −1R, dengan proporsi yang hampir tepat sebanding. Tidak ada edge untuk dipanen, dan spread 16 poin (±10–15% dari risiko) mengubahnya jadi rugi pasti.

Ini contoh bagus kenapa "win rate tinggi" menyesatkan: 60% terdengar bagus, tapi pada TP 0,5R itu tetap rugi.

## Catatan
- Jam paling tidak buruk (20:00 NY = pembukaan Tokyo musim panas) tetap negatif.
- Membalik aturan (SL 0,5R, TP 1R) juga tidak menolong: setelah spread dihitung di kedua sisi, hasilnya ikut negatif.
