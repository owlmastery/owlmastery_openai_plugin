# Terms: H to M

Owl Mastery's own definitions, from https://owlmastery.com/learn. This file is generated: change the site, not the file.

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

A call is in the money when the underlying trades above its strike, and a put when the underlying trades below its strike. The difference is the option's intrinsic value, what it would be worth if exercised now, and the rest of its price is time value. A deep in-the-money call has a delta near 1, and a deep in-the-money put near -1, so a $1 rise in the underlying adds almost $1 to the call and takes almost $1 off the put.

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
