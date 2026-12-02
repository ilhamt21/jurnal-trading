# Uji metode "MA + Stochastic" (EMA 20/50/70 + Stochastic 15,9,9)

Sumber: posting X @sonotukimo (1 Des 2026). Klaim: ikut arah MA, Stochastic untuk waktu entry, "kerugian kecil keuntungan besar", "ada peluang setiap hari", "cocok semua timeframe dan pair".

## Aturan yang diuji
- Tren: EMA20 > EMA50 > EMA70 (BUY) atau EMA20 < EMA50 < EMA70 (SELL). Harus berurutan.
- Pemicu: Stochastic (%K 15, slowing 9, %D 9) main cross di atas signal saat salah satunya di bawah ambang oversold (BUY); kebalikannya untuk SELL.
- Entry open candle berikutnya. SL di luar swing low/high 10 candle terakhir. TP = kelipatan R.
- Satu posisi, tanpa overlap, maksimal tahan 48 candle. Spread asli broker (Exness/FundedNext) atau spread tipikal (Dukascopy).

## Hasil per time frame (data broker Exness, GBPUSD/USDJPY)

| TF | RR 1 | RR 2 | RR 3 | RR 4 | Trade/thn |
|---|---|---|---|---|---|
| M5 | −0,08R | −0,11R | −0,09R | −0,10R | 583 |
| M15 | −0,07R | −0,12R | −0,11R | −0,16R | 196 |
| H1 | −0,10R | −0,15R | −0,14R | −0,21R | 46 |
| H4 | +0,05R | +0,06R | ±0R | −0,15R | 13 |

**Klaim "cocok semua timeframe" salah.** Di M5–H1 metode ini rugi besar: risiko median hanya 8 pip (M5) sedangkan spread 1 pip = 12% dari risiko. Hanya H4 ke atas yang layak.

## Portofolio 9 instrumen (Dukascopy H1 → H4, 2007–2023)
Latih ≤2015, validasi ≥2016. Ambang oversold/overbought diuji:

| Ambang | Trade/thn | Semua | Latih | Validasi | DD |
|---|---|---|---|---|---|
| 10 | 2 | +0,10R | −0,06R | +0,24R | −5R |
| 15 | 12 | +0,19R | +0,27R | +0,11R | −13R |
| **20** | **29** | **+0,15R** | **+0,17R** | **+0,12R** | **−21R** |
| 25 | 57 | +0,11R | +0,11R | +0,11R | −38R |
| 30 | 83 | +0,05R | +0,06R | +0,04R | −50R |

Makin ketat ambangnya, makin tinggi R per trade: pola konsisten, bukan satu titik kebetulan. RR: 1 → +0,04R; 2 → +0,14R; 3 → +0,15R; 4 → +0,16R; 5 → +0,18R. "Kerugian kecil keuntungan besar" terbukti benar: RR rendah justru merusak.

**Terbaik: H4, ambang 20, RR 3–4 → +0,15R/trade, 29 trade/tahun, 11 dari 17 tahun positif.**

## Masalah yang ditemukan
1. **t-stat 1,89** (< 2): belum meyakinkan secara statistik meski 490 trade.
2. **Per instrumen tidak stabil.** Positif di latih DAN validasi: EURUSD, USDJPY, XAUUSD. Negatif: GBPUSD (−0,24R di validasi), USDCHF. AUDUSD +0,74R latih → −0,05R validasi, XAGUSD +0,71R → +0,08R.
3. **Di data broker sendiri lemah.** GBPUSD Exness H4 th20: −0,16R (n=36). JP225 FundedNext: n hanya 9–19. Hanya th25 yang positif tipis (GBPUSD +0,11R, JP225 +0,13R, USDJPY +0,89R tapi n=13).
4. **50% bulan negatif**, median R/bulan −0,05, bulan terburuk −6R. "Ada peluang setiap hari" salah: 2,5 trade/bulan.
5. Daily: rugi (−0,02 s/d −0,05R).

Tahan terhadap biaya: spread digandakan 2× tetap +0,12R.

## Kesimpulan
Logika dasarnya sehat (ikut tren besar, masuk saat koreksi dalam, biarkan profit besar) dan **hasilnya positif tapi kecil: ±+0,12 s/d +0,15R per trade di H4 dengan ambang 20–25 dan RR 3–4**. Bukan sistem "untung besar": 2–3 trade/bulan, separuh bulan merah, drawdown −21R.
Jangan dipakai di M5/M15/H1 (rugi pasti karena spread), jangan di satu pair saja (GBPUSD rugi), jangan RR 1:1.
