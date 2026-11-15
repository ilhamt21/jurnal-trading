import json, sys, math
import pandas as pd

def load(path):
    d = json.load(open(path))["chart"]["result"][0]
    q = d["indicators"]["quote"][0]
    df = pd.DataFrame({"open":q["open"],"high":q["high"],"low":q["low"],"close":q["close"]},
                      index=pd.to_datetime(d["timestamp"], unit="s", utc=True))
    return df.dropna()

def backtest(df, direction="BUY", entry="EMA", fast=20, slow=50,
             base=0.01, mult=1.5, maxlev=6, step=3.0, stepmult=1.2,
             tp=5.0, maxloss=150.0, spread=0.30, balance=10000.0, leverage=100):
    ef = df["close"].ewm(span=fast, adjust=False).mean().shift(1)  # closed-bar value
    es = df["close"].ewm(span=slow, adjust=False).mean().shift(1)
    sgn = 1 if direction == "BUY" else -1
    pos = []            # list of (price_open_incl_spread, lots)
    bal = balance
    peak = balance; maxdd = 0.0; maxlots = 0.0; maxmargin_use = 0.0
    trades = 0; wins = 0; closes = {"TP":0,"SL":0,"END":0}; cycle_pnl = []
    margin_calls = 0; max_levels = 0
    half = spread/2

    def pnl_at(price_exit_side):
        # price_exit_side = price used for closing (bid for buys, ask for sells) already adjusted
        tot = 0.0
        for p, l in pos:
            tot += (price_exit_side - p) * sgn * l * 100
        return tot

    def close_all(price, reason):
        nonlocal bal, pos, wins, trades
        pl = pnl_at(price)
        bal += pl; trades += 1; wins += pl > 0
        closes[reason] += 1; cycle_pnl.append(pl); pos = []
        return pl

    idx = df.index
    for i in range(1, len(df)):
        bar = df.iloc[i]; t = idx[i]
        o, h, l, c = bar.open, bar.high, bar.low, bar.close
        # Entry side prices (ask for buy, bid for sell) -> adverse for grid
        if pos:
            # 1) worst-case intrabar: adverse extreme (low for buy)
            adv = l if sgn > 0 else h
            def level_for(target):
                L = sum(l for _,l in pos); avg = sum(p*l for p,l in pos)/L
                return avg + target/(sgn*L*100)
            # SL: price where basket loss == maxloss (fills at that level if adverse extreme reaches it)
            sl_px = level_for(-maxloss) if maxloss > 0 else None
            hit_sl = maxloss > 0 and ((sgn>0 and adv <= sl_px + half) or (sgn<0 and adv >= sl_px - half))
            if hit_sl:
                close_all(sl_px - half if sgn>0 else sl_px + half, "SL")
            else:
                # 2) grid adds at adverse extremes (sequentially)
                while pos and len(pos) < maxlev:
                    last = min(p for p,_ in pos) if sgn > 0 else max(p for p,_ in pos)
                    dist = step * (stepmult ** (len(pos)-1))
                    trig = (adv + half if sgn>0 else adv - half)  # ask for buy, bid for sell
                    if (sgn>0 and trig <= last - dist) or (sgn<0 and trig >= last + dist):
                        fill = (last - dist) if sgn>0 else (last + dist)  # filled at level
                        pos.append((fill + (half if sgn>0 else -half), base * mult**len(pos)))
                    else:
                        break
                max_levels = max(max_levels, len(pos))
                # 3) take profit on favourable extreme
                if pos:
                    tp_px = level_for(tp)
                    fav = h if sgn > 0 else l
                    hit_tp = (sgn>0 and fav >= tp_px + half) or (sgn<0 and fav <= tp_px - half)
                    if hit_tp:
                        close_all(tp_px - half if sgn>0 else tp_px + half, "TP")
        # Entry at open of bar i, based on closed bar i-1
        if not pos:
            sig = 0
            if entry == "IMMEDIATE":
                sig = sgn
            else:
                if pd.notna(ef.iloc[i]) and pd.notna(es.iloc[i]):
                    sig = 1 if ef.iloc[i] > es.iloc[i] else (-1 if ef.iloc[i] < es.iloc[i] else 0)
                    if sig != sgn: sig = 0
            if sig == sgn:
                fill = o + half if sgn > 0 else o - half
                pos.append((fill, base))
        # Mark-to-market equity at bar close
        if pos:
            eq = bal + pnl_at(c - half if sgn>0 else c + half)
            notional = sum(l*100*c for _,l in pos)
            maxlots = max(maxlots, sum(l for _,l in pos))
            used = notional / leverage
            maxmargin_use = max(maxmargin_use, used)
            if eq <= 0 or eq < used * 0.5:  # stop-out approx (50%)
                margin_calls += 1
                close_all(c, "END"); bal = max(bal, 0)
        else:
            eq = bal
        peak = max(peak, eq)
        maxdd = max(maxdd, (peak - eq) / peak if peak>0 else 0)
        if bal <= 0: break
    if pos:
        close_all(df.close.iloc[-1] - half if sgn>0 else df.close.iloc[-1]+half, "END")
    net = bal - balance
    return dict(final=round(bal,2), net=round(net,2), net_pct=round(net/balance*100,1),
                cycles=trades, win_rate=round(100*wins/trades,1) if trades else 0,
                closes=closes, max_dd_pct=round(maxdd*100,1), max_levels=max_levels,
                max_lots=round(maxlots,2), max_margin_pct=round(100*maxmargin_use/balance,1),
                margin_stopouts=margin_calls)

if __name__ == "__main__":
    df = load(sys.argv[1])
    print("bars", len(df), df.index[0], "->", df.index[-1], "close", round(df.close.iloc[0],1), "->", round(df.close.iloc[-1],1))
    configs = [
     dict(name="A default EMA BUY", direction="BUY", entry="EMA"),
     dict(name="B immediate BUY", direction="BUY", entry="IMMEDIATE"),
     dict(name="C EMA SELL", direction="SELL", entry="EMA"),
     dict(name="D no martingale (mult 1.0) EMA BUY", direction="BUY", entry="EMA", mult=1.0),
     dict(name="E default, SL disabled", direction="BUY", entry="EMA", maxloss=0),
     dict(name="F default, spread 0.5", direction="BUY", entry="EMA", spread=0.5),
    ]
    for cfg in configs:
        name = cfg.pop("name")
        print(name, backtest(df, **cfg))
