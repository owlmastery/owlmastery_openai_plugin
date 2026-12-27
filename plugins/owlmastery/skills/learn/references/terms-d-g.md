# Terms: D to G

Owl Mastery's own definitions, from https://owlmastery.com/learn. This file is generated: change the site, not the file.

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
