# Terms: the basics

Owl Mastery's own definitions, from https://owlmastery.com/learn. This file is generated: change the site, not the file.

## Gamma exposure (GEX)

Gamma exposure (GEX) estimates how many dollars of the underlying options dealers may need to buy or sell, per $1 move, to keep their hedges in place. Owl Mastery computes it per strike from open interest, summed across expiries, with calls positive and puts negative. Net GEX is call GEX plus put GEX.

Guide: [What is gamma exposure (GEX)?](https://owlmastery.com/learn/gamma-exposure)

## Call resistance

Call resistance is the strike with the largest net gamma exposure, computed by Owl Mastery over every strike and summed across expiries. It is a level where rallies may slow, because dealer hedging there is assumed to lean against the move. The call wall is a similar level that traders name.

Guide: [Call wall and put wall explained](https://owlmastery.com/learn/call-wall-put-wall)

## Put support

Put support is the strike with the most negative net gamma exposure, computed by Owl Mastery over every strike and summed across expiries. Traders watch it as a level where declines may slow. The model does not explain that: dealers are assumed short gamma there, so their hedging tends to add to moves. The put wall is a similar level that traders name.

Guide: [Call wall and put wall explained](https://owlmastery.com/learn/call-wall-put-wall)

## HVL (high volatility level)

The HVL, or high volatility level, is the strike where the running sum of net gamma exposure, added up from the lowest strike, is lowest. Owl Mastery computes it over every strike. It may mark the line between the gamma regimes, with price above it on the calmer side and price below it on the more volatile side.

Guide: [Gamma flip, zero gamma and the HVL compared](https://owlmastery.com/learn/hvl-gamma-flip-zero-gamma)

## Gamma regime

The gamma regime says whether dealers are assumed to be net long or net short gamma near the current price. Owl Mastery reads it from the close against the HVL. A close above the HVL counts as positive gamma and a close below it as negative gamma. The daily screens list the tickers on each side, and the market gamma regime report counts them across the market and by sector.

Guide: [Positive vs negative gamma and dealer hedging](https://owlmastery.com/learn/positive-vs-negative-gamma)

## Implied volatility (IV)

Implied volatility (IV) is the volatility that option prices imply, worked back from those prices with an option pricing model. It is quoted as an annualized percentage and reflects what the market prices in, not what has happened. Higher IV means pricier options. Owl Mastery sets its 1-day range from IV30, the implied volatility of the listed expiry closest to 30 trading days out. Its implied volatility pages read 21-session and 5-session implied volatility from the options surface.

Guide: [What is implied volatility (IV) and IV30?](https://owlmastery.com/learn/implied-volatility)

## Expected move

The expected move is the price range that options imply for a period, derived from implied volatility. Owl Mastery's 1-day range is spot plus or minus spot times IV30 divided by the square root of 252, a one-day move at IV30. It is an estimate, not a limit, and price can close outside it.

Guide: [Expected move and the implied one-day range](https://owlmastery.com/learn/expected-move)

## IV rank

IV rank places today's implied volatility between its lowest and highest reading over a look-back window, from 0 at the low to 100 at the high. Owl Mastery ranks each ticker's 21-session implied volatility over at most its last 92 sessions. One spike can hold it down until the spike leaves the window.

Guide: [What is IV rank? IV rank vs IV percentile](https://owlmastery.com/learn/iv-rank-iv-percentile)

## How to read gamma levels on a chart

Check the date of the levels, then whether the close is above or below the HVL. Hedging may damp moves above the HVL and add to them below it. Call resistance marks the strike with the largest positive net gamma exposure, and put support marks the strike with the most negative net gamma exposure. The one-day range is the move priced in by implied volatility for one day. Treat each level as a place where hedging flows may change, not a price that has to hold.

Guide: [How to read gamma levels on a chart](https://owlmastery.com/learn/how-to-read-gamma-levels)
