//+------------------------------------------------------------------+
//|                                        XAUUSD_MartingaleGrid.mq5 |
//|  Hybrid Martingale + Grid Expert Advisor for XAUUSD (MetaTrader 5)|
//|                                                                  |
//|  Logic summary                                                   |
//|   - Entry  : immediate, or EMA(fast/slow) trend state on a bar    |
//|   - Grid   : add a position every time price moves against the   |
//|              last entry by InpGridStep (grows by InpGridStepMult)|
//|   - Lots   : each new position = previous base * InpLotMultiplier|
//|   - Exit   : whole basket closed at a money profit target, or at |
//|              a money loss limit (protection)                     |
//|                                                                  |
//|  WARNING: Martingale + grid can lose a lot in a strong trend.    |
//|  Test on a demo account / Strategy Tester first.                 |
//+------------------------------------------------------------------+
#property copyright "jurnal-trading"
#property version   "1.00"
#property strict

#include <Trade/Trade.mqh>
#include <Trade/PositionInfo.mqh>

enum ENUM_EA_DIRECTION
  {
   DIR_BUY  = 0,   // Buy basket only
   DIR_SELL = 1    // Sell basket only
  };

enum ENUM_ENTRY_MODE
  {
   ENTRY_IMMEDIATE = 0,  // Open first position on next bar (no filter)
   ENTRY_EMA_TREND = 1   // Open only when EMA fast/slow trend matches direction
  };

//--- Inputs -------------------------------------------------------------
input group "=== Strategy ==="
input ENUM_EA_DIRECTION InpDirection   = DIR_BUY;
input ENUM_ENTRY_MODE   InpEntryMode   = ENTRY_EMA_TREND;
input ENUM_TIMEFRAMES   InpSignalTF    = PERIOD_H1;   // timeframe for EMA + new-bar entries
input int               InpFastEMA     = 20;
input int               InpSlowEMA     = 50;

input group "=== Lots / Martingale ==="
input double InpBaseLot        = 0.01;  // lot of the first position
input double InpLotMultiplier  = 1.5;   // lot multiplier per grid level (1.0 = no martingale)
input int    InpMaxLevels      = 6;     // max positions in the basket

input group "=== Grid ==="
input double InpGridStep       = 3.0;   // first grid distance in PRICE units (3.0 = $3.00)
input double InpGridStepMult   = 1.2;   // distance multiplier per level (1.0 = fixed spacing)

input group "=== Exit / Risk ==="
input double InpBasketTPMoney  = 5.0;   // close basket when floating profit >= this (account ccy)
input double InpMaxBasketLoss  = 150.0; // close basket when floating loss <= -this (0 = disabled)
input int    InpMaxSpreadPts   = 60;    // no new orders when spread (points) is above this

input group "=== Misc ==="
input ulong  InpMagic          = 20261115;
input int    InpSlippage       = 30;    // points
input string InpComment        = "XAU_MG_GRID";

//--- Globals ------------------------------------------------------------
CTrade         m_trade;
CPositionInfo  m_pos;
int            g_fastHandle = INVALID_HANDLE;
int            g_slowHandle = INVALID_HANDLE;
datetime       g_lastBar    = 0;

struct Basket
  {
   int    count;       // open positions of our side
   double lots;        // total volume
   double profit;      // floating P/L incl. swap & commission
   double lastPrice;   // open price of the most recent (deepest) grid entry
  };

//+------------------------------------------------------------------+
//| Expert initialization                                            |
//+------------------------------------------------------------------+
int OnInit()
  {
   if(InpBaseLot <= 0.0 || InpLotMultiplier < 1.0 || InpMaxLevels < 1 ||
      InpGridStep <= 0.0 || InpGridStepMult < 1.0)
     {
      Print("Invalid input parameters.");
      return INIT_PARAMETERS_INCORRECT;
     }
   if(InpFastEMA >= InpSlowEMA)
     {
      Print("InpFastEMA must be smaller than InpSlowEMA.");
      return INIT_PARAMETERS_INCORRECT;
     }

   m_trade.SetExpertMagicNumber(InpMagic);
   m_trade.SetDeviationInPoints(InpSlippage);
   m_trade.SetTypeFillingBySymbol(_Symbol);
   m_trade.SetAsyncMode(false);

   g_fastHandle = iMA(_Symbol, InpSignalTF, InpFastEMA, 0, MODE_EMA, PRICE_CLOSE);
   g_slowHandle = iMA(_Symbol, InpSignalTF, InpSlowEMA, 0, MODE_EMA, PRICE_CLOSE);
   if(g_fastHandle == INVALID_HANDLE || g_slowHandle == INVALID_HANDLE)
     {
      Print("Failed to create EMA handles.");
      return INIT_FAILED;
     }

   Print("XAUUSD Martingale-Grid EA initialised on ", _Symbol);
   return INIT_SUCCEEDED;
  }

//+------------------------------------------------------------------+
//| Expert deinitialization                                          |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
  {
   IndicatorRelease(g_fastHandle);
   IndicatorRelease(g_slowHandle);
   Comment("");
  }

//+------------------------------------------------------------------+
//| Main loop                                                        |
//+------------------------------------------------------------------+
void OnTick()
  {
   Basket b;
   GetBasket(b);

   if(b.count > 0)
     {
      // 1) Basket take profit
      if(b.profit >= InpBasketTPMoney)
        {
         CloseBasket("Basket TP hit");
         return;
        }

      // 2) Basket stop loss (protection against runaway martingale)
      if(InpMaxBasketLoss > 0.0 && b.profit <= -InpMaxBasketLoss)
        {
         CloseBasket("Basket max loss hit");
         return;
        }

      // 3) Grid: add next martingale level if price moved against us
      if(b.count < InpMaxLevels)
         TryAddGridLevel(b);
     }
   else
     {
      // No basket: look for a new entry once per bar
      if(!IsNewBar())
         return;

      int sig = GetSignal();
      if(sig == 0 || !SpreadOK())
         return;

      OpenPosition(sig, LotForLevel(0), InpComment + "_L0");
     }

   ShowInfo(b);
  }

//+------------------------------------------------------------------+
//| Returns true once per new bar of the signal timeframe            |
//+------------------------------------------------------------------+
bool IsNewBar()
  {
   datetime t = iTime(_Symbol, InpSignalTF, 0);
   if(t == 0)
      return false;
   if(t != g_lastBar)
     {
      g_lastBar = t;
      return true;
     }
   return false;
  }

//+------------------------------------------------------------------+
//| +1 = buy, -1 = sell, 0 = no signal                               |
//+------------------------------------------------------------------+
int GetSignal()
  {
   int sig = 0;

   if(InpEntryMode == ENTRY_IMMEDIATE)
     {
      sig = (InpDirection == DIR_BUY) ? 1 : -1;
     }
   else
     {
      double f[1], s[1];
      // shift 1 = last closed bar, avoids repainting
      if(CopyBuffer(g_fastHandle, 0, 1, 1, f) != 1 ||
         CopyBuffer(g_slowHandle, 0, 1, 1, s) != 1)
         return 0;

      if(f[0] > s[0])      sig = 1;
      else if(f[0] < s[0]) sig = -1;
     }

   // Respect the chosen direction
   if(InpDirection == DIR_BUY  && sig < 0) return 0;
   if(InpDirection == DIR_SELL && sig > 0) return 0;

   return sig;
  }

//+------------------------------------------------------------------+
//| Collect statistics of our basket (this symbol + magic + side)    |
//+------------------------------------------------------------------+
void GetBasket(Basket &b)
  {
   b.count     = 0;
   b.lots      = 0.0;
   b.profit    = 0.0;
   b.lastPrice = 0.0;

   ENUM_POSITION_TYPE want = (InpDirection == DIR_BUY) ? POSITION_TYPE_BUY : POSITION_TYPE_SELL;

   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      if(!m_pos.SelectByIndex(i))                continue;
      if(m_pos.Symbol() != _Symbol)              continue;
      if(m_pos.Magic()  != InpMagic)             continue;
      if(m_pos.PositionType() != want)           continue;

      double p = m_pos.PriceOpen();
      b.count++;
      b.lots   += m_pos.Volume();
      b.profit += m_pos.Profit() + m_pos.Swap() + m_pos.Commission();

      if(b.count == 1)
         b.lastPrice = p;
      else if(want == POSITION_TYPE_BUY)
         b.lastPrice = MathMin(b.lastPrice, p);   // deepest buy = lowest price
      else
         b.lastPrice = MathMax(b.lastPrice, p);   // deepest sell = highest price
     }
  }

//+------------------------------------------------------------------+
//| Add a grid / martingale level when price moved far enough        |
//+------------------------------------------------------------------+
void TryAddGridLevel(const Basket &b)
  {
   if(!SpreadOK())
      return;

   // distance grows with each level: step * mult^(count-1)
   double step = InpGridStep * MathPow(InpGridStepMult, b.count - 1);
   double lot  = LotForLevel(b.count);

   if(InpDirection == DIR_BUY)
     {
      double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
      if(ask <= b.lastPrice - step)
         OpenPosition(1, lot, InpComment + "_G" + IntegerToString(b.count));
     }
   else
     {
      double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
      if(bid >= b.lastPrice + step)
         OpenPosition(-1, lot, InpComment + "_G" + IntegerToString(b.count));
     }
  }

//+------------------------------------------------------------------+
//| Martingale lot for a given level (0 = first position)            |
//+------------------------------------------------------------------+
double LotForLevel(const int level)
  {
   return NormalizeLot(InpBaseLot * MathPow(InpLotMultiplier, level));
  }

//+------------------------------------------------------------------+
//| Round lot to broker volume rules                                 |
//+------------------------------------------------------------------+
double NormalizeLot(double lot)
  {
   double minL = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
   double maxL = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX);
   double stp  = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);

   if(stp <= 0.0) stp = minL;
   lot = MathMin(lot, maxL);
   lot = MathFloor(lot / stp + 1e-9) * stp;
   lot = MathMax(lot, minL);

   int digits = (int)MathRound(-MathLog10(stp));
   return NormalizeDouble(lot, MathMax(digits, 0));
  }

//+------------------------------------------------------------------+
//| Spread filter                                                    |
//+------------------------------------------------------------------+
bool SpreadOK()
  {
   return SymbolInfoInteger(_Symbol, SYMBOL_SPREAD) <= InpMaxSpreadPts;
  }

//+------------------------------------------------------------------+
//| Send a market order after a margin check                         |
//+------------------------------------------------------------------+
bool OpenPosition(const int sig, const double lot, const string cmt)
  {
   if(lot <= 0.0)
      return false;

   ENUM_ORDER_TYPE type  = (sig > 0) ? ORDER_TYPE_BUY : ORDER_TYPE_SELL;
   double          price = (sig > 0) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK)
                                     : SymbolInfoDouble(_Symbol, SYMBOL_BID);

   double margin = 0.0;
   if(!OrderCalcMargin(type, _Symbol, lot, price, margin))
     {
      Print("OrderCalcMargin failed, error ", GetLastError());
      return false;
     }
   if(margin > AccountInfoDouble(ACCOUNT_MARGIN_FREE))
     {
      Print("Not enough free margin for lot ", lot);
      return false;
     }

   bool ok = (sig > 0) ? m_trade.Buy (lot, _Symbol, 0.0, 0.0, 0.0, cmt)
                       : m_trade.Sell(lot, _Symbol, 0.0, 0.0, 0.0, cmt);
   if(!ok)
      Print("Order failed: ", m_trade.ResultRetcode(), " ", m_trade.ResultRetcodeDescription());
   return ok;
  }

//+------------------------------------------------------------------+
//| Close every position of this EA on this symbol                   |
//+------------------------------------------------------------------+
void CloseBasket(const string reason)
  {
   for(int i = PositionsTotal() - 1; i >= 0; i--)
     {
      if(!m_pos.SelectByIndex(i))     continue;
      if(m_pos.Symbol() != _Symbol)   continue;
      if(m_pos.Magic()  != InpMagic)  continue;

      if(!m_trade.PositionClose(m_pos.Ticket()))
         Print("Close failed for ticket ", m_pos.Ticket(), ": ", m_trade.ResultRetcodeDescription());
     }
   Print(reason, " - basket closed.");
  }

//+------------------------------------------------------------------+
//| On-chart info panel                                              |
//+------------------------------------------------------------------+
void ShowInfo(const Basket &b)
  {
   Comment(StringFormat(
      "XAUUSD Martingale-Grid\n"
      "Positions : %d / %d\n"
      "Total lots: %.2f\n"
      "Basket P/L: %.2f\n"
      "Next lot  : %.2f\n"
      "Spread    : %d pts",
      b.count, InpMaxLevels, b.lots, b.profit,
      LotForLevel(b.count),
      (int)SymbolInfoInteger(_Symbol, SYMBOL_SPREAD)));
  }
//+------------------------------------------------------------------+
