# Terms and guides

Owl Mastery's own definitions, from https://owlmastery.com/learn. This file is generated: change the site, not the file.

The terms: 0DTE options; 25 delta; 25-delta risk reversal; 52-week high; Annualizing volatility (252 vs 365 days); At the money (ATM); Call resistance; Call wall; Charm; Charm exposure (CEX); Dealer hedging; Dealer positioning; Delta; Delta exposure (DEX); Delta hedging; Expected move; Expiration (expiry); Forward price; Gamma (option greek); Gamma exposure (GEX); Gamma flip; Gamma regime; Gamma scalping; Gamma squeeze; Gamma wall; Historical (realized) volatility; HVL (high volatility level); Implied volatility (IV); In the money (ITM); IV crush; IV percentile; IV rank; IV30; Lambda (leverage); Max pain; Negative (short) gamma; Notional value; Open interest; Open interest change; OPEX (options expiration day); Options dealer (market maker); Options volume; Out of the money (OTM); Overbought and oversold; Pinning; Positive (long) gamma; Put support; Put wall; Put/call ratio; Relative volume; Rho; RSI (relative strength index); Simple moving average (SMA); Strike price; Theta; Triple witching; Vanna; Vanna exposure (VEX); Vega; VIX (Cboe Volatility Index); Volatility risk premium (VRP); Volatility skew; Volatility term structure; Zero gamma level.

The guides on other subjects, at the end: How to read gamma levels on a chart.

## 0DTE options

0DTE options are options with zero days to expiration, traded on the day they expire. A position opened and closed within that day never appears in open interest, which is counted once a day. Owl Mastery builds its levels from open interest, so its levels do not reflect that same-day activity.

Guide: [0DTE options and gamma exposure explained](https://owlmastery.com/learn/0dte-gamma-exposure)

## 25 delta

A 25-delta option is the call with a delta of 0.25, or the put with a delta of -0.25, of one expiry. Owl Mastery estimates it from the two listed strikes around that delta, and shows no value when those strikes lie more than 0.2 of delta apart.

Guide: [Option Greeks: delta, gamma, vega and theta](https://owlmastery.com/learn/options-greeks)

## 25-delta risk reversal

A 25-delta risk reversal is the implied volatility of the 25-delta call minus that of the 25-delta put of one expiry. A negative reading means puts carry more implied volatility than calls. Owl Mastery's app shows the same gap the other way round, as how many points puts cost more than calls.

Guide: [What is volatility skew in options?](https://owlmastery.com/learn/volatility-skew)

## 52-week high

The 52-week high is the highest price a stock traded at over the past year. Owl Mastery's From 52W high signal is the close divided by the highest high of the last 252 daily bars, minus 1, times 100. Zero means the close equals that high, and every other reading is negative.

Guide: [Distance from the 52-week high explained](https://owlmastery.com/learn/52-week-high)

## Annualizing volatility (252 vs 365 days)

Annualizing scales a daily volatility to a yearly one by multiplying it by the square root of the number of trading days in a year. US stocks use 252, about the number of US trading days. Crypto trades every day, so crypto volatility is usually annualized with 365. Owl Mastery covers US stocks and uses 252.

Guide: [Historical volatility and how to annualize it](https://owlmastery.com/learn/historical-volatility)

## At the money (ATM)

An option is at the money when its strike is at, or nearest to, the price of the underlying. An at-the-money call has a delta near 0.5, and gamma and vega are near their largest there. Owl Mastery reads most Greeks of an expiry at the money, at the strike nearest the forward, or nearest spot when there is no forward. Its implied volatility pages show each ticker's at-the-money implied volatility by expiry.

Guide: [What is moneyness? ITM, ATM and OTM options](https://owlmastery.com/learn/moneyness-itm-atm-otm)

## Call resistance

Call resistance is the strike with the largest net gamma exposure, computed by Owl Mastery over every strike and summed across expiries. It is a level where rallies may slow, because dealer hedging there is assumed to lean against the move. The call wall is a similar level that traders name.

Guide: [Call wall and put wall explained](https://owlmastery.com/learn/call-wall-put-wall)

## Call wall

Call wall is a common trader name for the strike with the most call gamma or call open interest, read as a ceiling where rallies may stall. Other providers may compute it differently. The matching Owl Mastery level is call resistance, the strike with the largest net gamma exposure.

Guide: [Call wall and put wall explained](https://owlmastery.com/learn/call-wall-put-wall)

## Charm

Charm is the rate at which an option's delta changes as time passes, per calendar day, with price and implied volatility held. It grows as expiry nears. It crosses zero near the money, so Owl Mastery reads each expiry's charm at 25 delta.

Guide: [What is charm exposure (CEX)? Charm flows](https://owlmastery.com/learn/charm-exposure)

## Charm exposure (CEX)

Charm exposure (CEX) estimates how many dollars of delta options dealers gain or lose by the next session's close from time alone, with calls positive and puts negative. Dealers trade the opposite of that change, so negative CEX points to dealer buying as time passes.

Guide: [What is charm exposure (CEX)? Charm flows](https://owlmastery.com/learn/charm-exposure)

## Dealer hedging

Dealer hedging is the trading options dealers do in the underlying to offset the delta of the options they hold. As price moves, gamma changes that delta, so the hedge has to be adjusted. Long-gamma dealers sell into rallies and buy dips. Short-gamma dealers buy as price rises and sell as it falls.

Guide: [Positive vs negative gamma and dealer hedging](https://owlmastery.com/learn/positive-vs-negative-gamma)

## Dealer positioning

Dealer positioning is the net options position of the market makers and dealers who take the other side of customer trades. Public data does not show it, so gamma models have to assume it. Owl Mastery uses a common simplification, that dealers are long the calls and short the puts their customers trade.

Guide: [Positive vs negative gamma and dealer hedging](https://owlmastery.com/learn/positive-vs-negative-gamma)

## Delta

Delta measures how much an option's price changes for a $1 move in the underlying. A call's delta runs from 0 to 1 and a put's from 0 to -1. Delta times the contract size, usually 100 shares, is the number of shares that offsets one contract, which is how dealers size their hedges.

Glossary: https://owlmastery.com/learn#delta

## Delta exposure (DEX)

Delta exposure (DEX) is the dollar delta held in a ticker's open options, with each contract's delta weighted by its open interest and summed over every strike and expiry. Each option keeps its own sign, calls positive and puts negative, so DEX is not a dealer position.

Guide: [What is delta exposure (DEX) in options?](https://owlmastery.com/learn/delta-exposure)

## Delta hedging

Delta hedging is trading the underlying so that a position's total delta is about zero, which traders call delta neutral. A trader short 10 calls with a delta of 0.40 each buys 400 shares, because each contract usually covers 100 shares. Price, time and implied volatility change delta, so the hedge has to be adjusted. Dealer hedging is delta hedging by options dealers, and gamma scalping is delta hedging a long option position.

Guide: [Positive vs negative gamma and dealer hedging](https://owlmastery.com/learn/positive-vs-negative-gamma)

## Expected move

The expected move is the price range that options imply for a period, derived from implied volatility. Owl Mastery's 1-day range is spot plus or minus spot times IV30 divided by the square root of 252, a one-day move at IV30. It is an estimate, not a limit, and price can close outside it.

Guide: [Expected move and the implied one-day range](https://owlmastery.com/learn/expected-move)

## Expiration (expiry)

Expiration, or expiry, is the date an option stops trading and is exercised, settled or left to expire worthless. One underlying can have options on many expiry dates at once. Owl Mastery sums gamma exposure across every expiry at each strike, and repeats its main levels for the nearest expiry alone for signed-in users.

Glossary: https://owlmastery.com/learn#expiration

## Forward price

The forward price is the price of the underlying at one expiry date that option prices imply. Put-call parity gives it from that expiry's own call and put quotes. Interest rates tend to lift it above spot, and dividends pull it below. Owl Mastery values index options on each expiry's forward, and reads at-the-money Greeks at the strike nearest it.

Glossary: https://owlmastery.com/learn#forward

## Gamma (option greek)

Gamma is the rate at which an option's delta changes when the underlying price moves by $1. It is highest for options near the money and close to expiry. Dealers who hedge options with the underlying use gamma to judge how much that hedge must change as price moves.

Guide: [What is gamma exposure (GEX)?](https://owlmastery.com/learn/gamma-exposure)

## Gamma exposure (GEX)

Gamma exposure (GEX) estimates how many dollars of the underlying options dealers may need to buy or sell, per $1 move, to keep their hedges in place. Owl Mastery computes it per strike from open interest, summed across expiries, with calls positive and puts negative. Net GEX is call GEX plus put GEX.

Guide: [What is gamma exposure (GEX)?](https://owlmastery.com/learn/gamma-exposure)

## Gamma flip

Gamma flip is a common trader name for the price where dealer gamma is said to change sign, negative below it and positive above it. Other providers may compute it differently. Owl Mastery does not publish a separate gamma flip. Its closest level is the HVL, the strike where the running sum of net gamma exposure is lowest.

Guide: [Gamma flip, zero gamma and the HVL compared](https://owlmastery.com/learn/hvl-gamma-flip-zero-gamma)

## Gamma regime

The gamma regime says whether dealers are assumed to be net long or net short gamma near the current price. Owl Mastery reads it from the close against the HVL. A close above the HVL counts as positive gamma and a close below it as negative gamma. The daily screens list the tickers on each side, and the market gamma regime report counts them across the market and by sector.

Guide: [Positive vs negative gamma and dealer hedging](https://owlmastery.com/learn/positive-vs-negative-gamma)

## Gamma scalping

Gamma scalping is delta hedging a long option position as the price moves, selling the underlying after a rise and buying after a fall. It gains when the stock moves more than its options priced and loses to time decay when it moves less.

Guide: [What is gamma scalping in options?](https://owlmastery.com/learn/gamma-scalping)

## Gamma squeeze

A gamma squeeze is a fast rally in which options dealers who are short calls buy the underlying to stay hedged as price rises, and that buying pushes price higher still. It needs dealers to be net short gamma, usually after heavy call buying. Open interest does not show who holds each side, so Owl Mastery's levels cannot confirm one.

Guide: [What is a gamma squeeze?](https://owlmastery.com/learn/gamma-squeeze)

## Gamma wall

The gamma wall is the strike with the largest signed gamma times open interest, with puts counted as negative, computed over every strike. By construction it is the same strike as call resistance. Both names are shown, and the levels table merges them into one row. It is a price where moves may stall.

Guide: [What is the gamma wall?](https://owlmastery.com/learn/gamma-wall)

## Historical (realized) volatility

Historical, or realized, volatility measures how much a price actually moved over a past window, as the annualized standard deviation of its returns. Owl Mastery's Volatility (20D) is the sample standard deviation of the last 20 daily log returns, times the square root of 252, times 100. It looks back, while implied volatility looks ahead.

Guide: [Historical volatility and how to annualize it](https://owlmastery.com/learn/historical-volatility)

## HVL (high volatility level)

The HVL, or high volatility level, is the strike where the running sum of net gamma exposure, added up from the lowest strike, is lowest. Owl Mastery computes it over every strike. It may mark the line between the gamma regimes, with price above it on the calmer side and price below it on the more volatile side.

Guide: [Gamma flip, zero gamma and the HVL compared](https://owlmastery.com/learn/hvl-gamma-flip-zero-gamma)

## Implied volatility (IV)

Implied volatility (IV) is the volatility that option prices imply, worked back from those prices with an option pricing model. It is quoted as an annualized percentage and reflects what the market prices in, not what has happened. Higher IV means pricier options. Owl Mastery sets its 1-day range from IV30, the implied volatility of the listed expiry closest to 30 trading days out. Its implied volatility pages read 21-session and 5-session implied volatility from the options surface.

Guide: [What is implied volatility (IV) and IV30?](https://owlmastery.com/learn/implied-volatility)

## In the money (ITM)

A call is in the money when the underlying trades above its strike, and a put when the underlying trades below its strike. The difference is the option's intrinsic value, what it would be worth if exercised now, and the rest of its price is time value. A deep in-the-money call has a delta near 1, and a deep in-the-money put near -1, so each moves almost like the underlying.

Guide: [What is moneyness? ITM, ATM and OTM options](https://owlmastery.com/learn/moneyness-itm-atm-otm)

## IV crush

IV crush is the sharp fall in implied volatility once a dated event, such as an earnings report, has passed. Options price the event's possible move into every expiry that spans it, and that part drops away once the news is out. The nearest expiries tend to fall most, and option prices fall with them.

Guide: [What is IV crush? Why IV falls after earnings](https://owlmastery.com/learn/iv-crush)

## IV percentile

IV percentile is the share of sessions in a look-back window whose implied volatility was below today's. Owl Mastery counts each ticker's 21-session implied volatility over at most its last 92 sessions. It counts every session, so one spike moves it less than it moves IV rank.

Guide: [What is IV rank? IV rank vs IV percentile](https://owlmastery.com/learn/iv-rank-iv-percentile)

## IV rank

IV rank places today's implied volatility between its lowest and highest reading over a look-back window, from 0 at the low to 100 at the high. Owl Mastery ranks each ticker's 21-session implied volatility over at most its last 92 sessions. One spike can hold it down until the spike leaves the window.

Guide: [What is IV rank? IV rank vs IV percentile](https://owlmastery.com/learn/iv-rank-iv-percentile)

## IV30

IV30 is the implied volatility of the listed expiry closest to 30 trading days out. It gives one comparable number each day while individual expiries roll closer. Owl Mastery's 1-day range is spot plus or minus spot times IV30 divided by the square root of 252.

Guide: [Expected move and the implied one-day range](https://owlmastery.com/learn/expected-move)

## Lambda (leverage)

Lambda is the percent change of an option's price for a 1% move of the underlying. It equals delta times the underlying price, divided by the option's price. Far out-of-the-money options have the largest lambda. Owl Mastery computes it on the expiration's forward where the chain has one, and on spot otherwise.

Guide: [Option Greeks: delta, gamma, vega and theta](https://owlmastery.com/learn/options-greeks)

## Max pain

Max pain is the strike at which the calls and puts of one expiry would be worth the least in total at expiration, computed from open interest and intrinsic value. Some traders expect price to drift toward it as expiry nears. Owl Mastery's site does not show max pain; its gamma levels weight open interest by gamma instead. An AI app connected to Owl Mastery can read the max pain of each expiration, with the tool get_open_interest.

Guide: [What is max pain in options?](https://owlmastery.com/learn/max-pain)

## Negative (short) gamma

Negative gamma describes a market where dealers are assumed to be net short gamma. Their hedging goes with price moves, buying as price rises and selling as it falls, which can make moves larger and faster. It does not say which way price will go. Owl Mastery counts a ticker in negative gamma when it closes below its HVL, where net gamma exposure is negative on balance.

Guide: [Positive vs negative gamma and dealer hedging](https://owlmastery.com/learn/positive-vs-negative-gamma)

## Notional value

Notional value is the dollar value of the underlying that an option position stands for. It is the number of contracts times the contract size, usually 100 shares, times the underlying price. Delta notional also multiplies by each option's delta, which gives the dollar amount of the underlying with the same exposure to a small price move. Owl Mastery states delta exposure (DEX) as a delta notional in dollars of the underlying.

Guide: [What is delta exposure (DEX) in options?](https://owlmastery.com/learn/delta-exposure)

## Open interest

Open interest is the number of option contracts at one strike and expiry that are still open at the end of a trading day. It rises when new positions open and falls when positions close or expire. It does not show who bought and who sold. Owl Mastery builds its gamma levels from it.

Guide: [What is open interest in options?](https://owlmastery.com/learn/open-interest)

## Open interest change

Open interest change is the difference between one day's open interest and the day before, at one strike and expiry or summed over a ticker. A rise means more contracts opened than closed, and a fall means more closed or expired than opened. Like open interest, it does not show who bought and who sold. Owl Mastery recomputes its gamma levels from each day's open interest, so a large change near the price can move them from one close to the next.

Guide: [What is open interest in options?](https://owlmastery.com/learn/open-interest)

## OPEX (options expiration day)

OPEX, short for options expiration, is the day a set of listed options expires. Standard monthly US equity options expire on the third Friday of the month. When a large block of open interest expires, its gamma goes with it, so the levels computed after OPEX can differ from the levels before it.

Guide: [What is OPEX? Options expiration and gamma](https://owlmastery.com/learn/opex-options-expiration)

## Options dealer (market maker)

An options dealer, or market maker, quotes prices at which it will buy and sell options and takes the other side of customer trades. Dealers commonly hedge the delta of what they hold by trading the underlying stock, index or futures, so a small price move leaves them about flat. Public data does not show what dealers hold, so every gamma model, Owl Mastery's included, has to assume it.

Guide: [Positive vs negative gamma and dealer hedging](https://owlmastery.com/learn/positive-vs-negative-gamma)

## Options volume

Options volume is the number of option contracts traded during one session, and it starts again at zero each day. A contract opened and closed on the same day adds to volume but never to open interest. Owl Mastery builds its levels from open interest and does not show options volume.

Guide: [What is open interest in options?](https://owlmastery.com/learn/open-interest)

## Out of the money (OTM)

A call is out of the money when the underlying trades below its strike, and a put when the underlying trades above its strike. It has no intrinsic value, so its whole price is time value, and it expires worthless unless price crosses the strike by expiry. A 25-delta call or put is out of the money. Owl Mastery takes each strike's implied volatility from its out-of-the-money option.

Guide: [What is moneyness? ITM, ATM and OTM options](https://owlmastery.com/learn/moneyness-itm-atm-otm)

## Overbought and oversold

Overbought and oversold describe an indicator at an extreme. On RSI, 70 or more is commonly called overbought and 30 or less oversold, the levels Wilder suggested, and Owl Mastery uses the same thresholds. Neither is a trade signal by itself, because RSI can stay above 70 through a strong uptrend or below 30 through a downtrend.

Guide: [What is RSI? Relative strength index explained](https://owlmastery.com/learn/rsi)

## Pinning

Pinning is a tendency for price to stay near a strike with heavy open interest as expiry nears. When dealers are long gamma at that strike, their hedging sells above it and buys below it. Open interest does not show who is long, so Owl Mastery cannot confirm pinning, and price can still move away.

Guide: [What is OPEX? Options expiration and gamma](https://owlmastery.com/learn/opex-options-expiration)

## Positive (long) gamma

Positive gamma describes a market where dealers are assumed to be net long gamma. Their hedging leans against price moves, selling as price rises and buying as it falls, so it can come with smaller daily ranges. It does not say which way price will go. Owl Mastery counts a ticker in positive gamma when it closes above its HVL, where net gamma exposure is positive on balance.

Guide: [Positive vs negative gamma and dealer hedging](https://owlmastery.com/learn/positive-vs-negative-gamma)

## Put support

Put support is the strike with the most negative net gamma exposure, computed by Owl Mastery over every strike and summed across expiries. It is a level where declines may slow, or speed up once price breaks through it. The put wall is a similar level that traders name.

Guide: [Call wall and put wall explained](https://owlmastery.com/learn/call-wall-put-wall)

## Put wall

Put wall is a common trader name for the strike with the most put gamma or put open interest, read as a floor where declines may slow. Other providers may compute it differently. The matching Owl Mastery level is put support, the strike with the most negative net gamma exposure.

Guide: [Call wall and put wall explained](https://owlmastery.com/learn/call-wall-put-wall)

## Put/call ratio

The put/call ratio divides the puts traded in a session by the calls traded, or put open interest by call open interest. A reading above 1 means more puts than calls. Traders often read a high ratio as hedging or bearish bets. Volume and open interest do not show who bought and who sold, so each put in the count can be a purchase or a sale. Owl Mastery's site does not show a put/call ratio; its gamma exposure weights each strike's open interest by gamma instead. An AI app connected to Owl Mastery can read the open interest ratio of a ticker and of each expiration, with the tool get_open_interest.

Guide: [What is the put/call ratio in options?](https://owlmastery.com/learn/put-call-ratio)

## Relative volume

Relative volume compares a session's trading volume with its average over recent sessions, as a ratio or as a percent above or below. A reading of 2, or 100% above, means twice the usual volume. It shows how active trading was, not which way it pushed price. Owl Mastery's stock pages state the latest volume against its 20-day average, the mean volume of the last 20 daily bars. An index has no volume of its own, so its page leaves it out.

Guide: [What is relative volume (RVOL) in stocks?](https://owlmastery.com/learn/relative-volume)

## Rho

Rho measures how much an option's price changes when the interest rate rises 1 point. Calls have positive rho and puts negative rho. It grows with time to expiry, so it matters most for long-dated options. Owl Mastery's Greeks explorer, with Pro, shows rho for every listed contract.

Guide: [Option Greeks: delta, gamma, vega and theta](https://owlmastery.com/learn/options-greeks)

## RSI (relative strength index)

The relative strength index (RSI) is a momentum indicator from 0 to 100 that compares the size of recent gains with recent losses. J. Welles Wilder Jr. introduced it in 1978. Owl Mastery computes Wilder's RSI over 14 daily closes and labels 70 or more Overbought and 30 or less Oversold.

Guide: [What is RSI? Relative strength index explained](https://owlmastery.com/learn/rsi)

## Simple moving average (SMA)

A simple moving average (SMA) is the mean of the last N closes, recalculated each day as the oldest close drops out. Owl Mastery's vs 50D average signal is the close divided by the mean of the last 50 closes, minus 1, times 100. A positive reading means the close sits above its 50-day average.

Guide: [50-day moving average explained](https://owlmastery.com/learn/50-day-moving-average)

## Strike price

The strike price is the price at which a call holder can buy, or a put holder can sell, the underlying. Listed options trade at a ladder of strikes around the current price. Owl Mastery's HVL, call resistance, put support and gamma wall are all strikes, so each one sits on that ladder.

Glossary: https://owlmastery.com/learn#strike

## Theta

Theta is the rate at which an option's price changes as time passes, per calendar day, with everything else held. Long options usually have negative theta, losing value each day. It is a rate at one instant, so in an option's last days the price cannot fall by a whole day of it.

Guide: [Option Greeks: delta, gamma, vega and theta](https://owlmastery.com/learn/options-greeks)

## Triple witching

Triple witching is the quarterly expiry on the third Friday of March, June, September and December, when stock options, stock index options and stock index futures expire on the same day. These expiries tend to carry more open interest than other months, so more gamma leaves the market with them.

Guide: [What is OPEX? Options expiration and gamma](https://owlmastery.com/learn/opex-options-expiration)

## Vanna

Vanna is how much an option's delta changes when implied volatility rises 1 point. It crosses zero near the money, so Owl Mastery reads each expiry's vanna at 25 delta. Dealers who hedge delta have to trade when implied volatility moves, by an amount vanna sets.

Guide: [What is vanna exposure (VEX)? Vanna flows](https://owlmastery.com/learn/vanna-exposure)

## Vanna exposure (VEX)

Vanna exposure (VEX) estimates how many dollars of delta options dealers gain or lose when implied volatility rises 1 point, with calls positive and puts negative. Dealers trade the opposite of that change, so positive VEX points to dealer buying when implied volatility falls.

Guide: [What is vanna exposure (VEX)? Vanna flows](https://owlmastery.com/learn/vanna-exposure)

## Vega

Vega measures how much an option's price changes when implied volatility rises 1 point, for example from 20% to 21%. It is largest for options near the money with a long time to expiry. Long options have positive vega, so they gain when implied volatility rises.

Guide: [Option Greeks: delta, gamma, vega and theta](https://owlmastery.com/learn/options-greeks)

## VIX (Cboe Volatility Index)

The VIX is Cboe's index of the 30-day expected volatility of the S&P 500. Cboe computes it from the prices of SPX options across many strikes in two expiries, weighted to a constant 30 calendar days. It is quoted in annualized volatility points and has tended to rise when the S&P 500 falls. Owl Mastery covers the VIX as one of its four indexes, and its most volatile screen leaves the indexes out, so the VIX does not top it.

Guide: [What is the VIX and how is it calculated?](https://owlmastery.com/learn/vix)

## Volatility risk premium (VRP)

The volatility risk premium is the implied volatility options price for a period minus the realized volatility that follows over the same period, in volatility points. It has tended to be positive on stock indexes, so option sellers earned it on average, but it turns negative when the market moves more than options priced.

Guide: [What is the volatility risk premium (VRP)?](https://owlmastery.com/learn/volatility-risk-premium)

## Volatility skew

Volatility skew is the difference in implied volatility between options of one expiry at different strikes. On stocks and indexes, out-of-the-money puts usually carry higher implied volatility than comparable calls, which traders call put skew. Owl Mastery's app shows a ticker's 30-day skew as 25-delta puts against 25-delta calls.

Guide: [What is volatility skew in options?](https://owlmastery.com/learn/volatility-skew)

## Volatility term structure

The volatility term structure is the implied volatility of each expiry of one underlying, ordered by time to expiry. It usually rises with time, a shape called normal or contango. An inverted curve, or backwardation, has near-term implied volatility above longer-term. Owl Mastery shows each ticker's at-the-money curve on its implied volatility pages.

Guide: [Volatility term structure, normal vs inverted](https://owlmastery.com/learn/volatility-term-structure)

## Zero gamma level

The zero gamma level is a common trader name for the price at which total dealer gamma exposure would net to zero. Other providers may compute it differently, and their numbers can disagree. Owl Mastery does not publish a zero gamma level. Its HVL is a related level, read from the running sum of net gamma exposure across strikes.

Guide: [Gamma flip, zero gamma and the HVL compared](https://owlmastery.com/learn/hvl-gamma-flip-zero-gamma)

# Guides on other subjects

## How to read gamma levels on a chart

Check the date of the levels, then whether the close is above or below the HVL. Hedging may damp moves above the HVL and add to them below it. Call resistance marks the strike with the largest positive net gamma exposure, and put support marks the strike with the most negative net gamma exposure. The one-day range is the move priced in by implied volatility for one day. Treat each level as a place where hedging flows may change, not a price that has to hold.

Guide: [How to read gamma levels on a chart](https://owlmastery.com/learn/how-to-read-gamma-levels)
