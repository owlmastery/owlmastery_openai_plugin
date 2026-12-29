# Terms: N to P

Owl Mastery's own definitions, from https://owlmastery.com/learn. This file is generated: change the site, not the file.

## Negative (short) gamma

Negative gamma describes a market where dealers are assumed to be net short gamma. Their hedging goes with price moves, buying as price rises and selling as it falls, which can make moves larger and faster. It does not say which way price will go. Owl Mastery counts a ticker in negative gamma when it closes below its HVL. The strikes up to the HVL add up to negative net gamma exposure, but the total of all strikes can still be positive.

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

Pinning is a tendency for price to stay near a strike with heavy open interest as expiry nears. When dealers are long options at that strike, their hedging sells above it and buys below it. When they are short options there, their hedging can push price away from the strike instead. Open interest does not show who is long, so Owl Mastery cannot confirm pinning, and price can still move away.

Guide: [What is OPEX? Options expiration and gamma](https://owlmastery.com/learn/opex-options-expiration)

## Positive (long) gamma

Positive gamma describes a market where dealers are assumed to be net long gamma. Their hedging leans against price moves, selling as price rises and buying as it falls, so it can come with smaller daily ranges. It does not say which way price will go. Owl Mastery counts a ticker in positive gamma when it closes above its HVL. The strikes above the HVL add up to positive net gamma exposure, but the total of all strikes can still be negative.

Guide: [Positive vs negative gamma and dealer hedging](https://owlmastery.com/learn/positive-vs-negative-gamma)

## Put support

Put support is the strike with the most negative net gamma exposure, computed by Owl Mastery over every strike and summed across expiries. Traders watch it as a level where declines may slow. The model does not explain that: dealers are assumed short gamma there, so their hedging tends to add to moves. The put wall is a similar level that traders name.

Guide: [Call wall and put wall explained](https://owlmastery.com/learn/call-wall-put-wall)

## Put wall

Put wall is a common trader name for the strike with the most put gamma or put open interest, read as a floor where declines may slow. Other providers may compute it differently. The matching Owl Mastery level is put support, the strike with the most negative net gamma exposure.

Guide: [Call wall and put wall explained](https://owlmastery.com/learn/call-wall-put-wall)

## Put/call ratio

The put/call ratio divides the puts traded in a session by the calls traded, or put open interest by call open interest. A reading above 1 means more puts than calls. Traders often read a high ratio as hedging or bearish bets. Volume and open interest do not show who bought and who sold, so each put in the count can be a purchase or a sale. Owl Mastery's site does not show a put/call ratio; its gamma exposure weights each strike's open interest by gamma instead. An AI app connected to Owl Mastery can read the open interest ratio of a ticker and of each expiration, with the tool get_open_interest.

Guide: [What is the put/call ratio in options?](https://owlmastery.com/learn/put-call-ratio)
