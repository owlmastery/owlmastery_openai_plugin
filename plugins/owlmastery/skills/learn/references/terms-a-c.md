# Terms: numbers, and A to C

Owl Mastery's own definitions, from https://owlmastery.com/learn. This file is generated: change the site, not the file.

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

Charm exposure (CEX) estimates how many dollars of delta options dealers gain or lose by the next session's close from time alone, with dealers assumed long the calls and short the puts. Dealers trade the opposite of that change, so negative CEX points to dealer buying as time passes.

Guide: [What is charm exposure (CEX)? Charm flows](https://owlmastery.com/learn/charm-exposure)
