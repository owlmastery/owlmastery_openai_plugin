# Glossary of levels, signals and volatility

Definitions follow the Owl Mastery methodology page. Every level is a strike price, computed over all strikes and summed across expiries, from open interest. The levels are dated with the options data they come from.

## Gamma exposure (GEX)

Dollars of delta (hedging) exposure per $1 move in the underlying. Calls count as positive and puts as negative, and net exposure is call plus put. It rests on a common simplification: dealers are long the calls and short the puts their customers trade. Open interest does not show who holds each side, so real dealer positioning can differ. A null total means the session has no strike data. It is not zero.

## Levels

| Level | Definition |
| --- | --- |
| Call resistance | The strike with the largest net exposure. Rallies may slow there. |
| Put support | The strike with the most negative net exposure. Declines may slow there, or speed up once price breaks through it. |
| HVL (high volatility level) | The strike where the running sum of net exposure, from the lowest strike up, is lowest. It may mark the line between gamma regimes: price above it is on the calmer side, price below it on the more volatile side. Other sites publish a gamma flip or a zero gamma level for a similar boundary and may compute it differently, so the prices can differ. Owl Mastery publishes neither. The HVL is its closest level. |
| Gamma wall | The strike with the largest signed gamma times open interest, puts counted as negative. It is normally the same strike as call resistance, so it is no second confirmation of it. |
| 1-day range (`oneDayMin`, `oneDayMax`) | `spot ± spot × IV30 / √252`. An estimate of a typical day, not a limit. Price can close outside it. |
| Front levels | Call resistance, gamma wall, HVL and put support for the nearest expiry alone. |
| Top strikes | Strikes that are not already a level, ranked by `|net GEX × net DEX|`, with five strikes inside the 1-day range first. |

"Call wall" and "put wall" are trader names for the strikes with the most call or put gamma or open interest. Other providers compute them differently. The matching Owl Mastery levels are call resistance and put support.

## Regimes

- **Positive gamma** (close above HVL). Dealers are assumed net long gamma. Their hedging leans against moves, selling as price rises and buying as it falls. It can come with smaller daily ranges.
- **Negative gamma** (close below HVL). Dealers are assumed net short gamma. Their hedging goes with moves, which can make them larger and faster.

The site names the regime by the close against the HVL alone, and `gamma.regime` does the same. Net GEX can have the other sign, such as a close above the HVL with negative net GEX. Then give the regime by the HVL and say the net exposure has the other sign.

Neither regime says which way price will go.

## Signals

Computed from one year of daily bars. A signal is null when the stock has too few bars.

| Signal | Result `id` | Formula | Label |
| --- | --- | --- | --- |
| RSI (14) | `rsi` | Wilder's RSI over 14 bars | Overbought at 70 or more, Oversold at 30 or less, otherwise Neutral |
| vs 50D average | `sma50` | `(close / mean of the last 50 closes - 1) × 100` | Above, Below or At |
| Volatility (20D) | `volatility` | Sample standard deviation of the last 20 daily log returns, times `√252 × 100` | None |
| From 52W high | `high52` | `(close / highest high of the last 252 bars - 1) × 100` | None |

## Implied volatility

The volatility that option prices imply. It reflects what the market prices in, not what has happened.

- **IV30** is the implied volatility of the listed expiry closest to 30 trading days out. It sets the 1-day range.
- **The 30-day figure** is `implied.iv30` in the `get_volatility` result: the at-the-money implied volatility interpolated to 30 calendar days. Despite its field name it differs from IV30. Do not use one for the other. Call it the 30-day implied volatility, never IV30. `iv7`, `iv60` and `iv91` are the same figure at 7, 60 and 91 days.
- **The 21-session and 5-session figures** (`h21` and `h5`) come from the options surface, over the next 21 and 5 US trading sessions.
- **The 68% and 95% ranges** (`ranges`) are the prices one and 1.96 standard deviations either side of the median close that the implied volatility prices for each horizon. The spread is on a log scale, so each range reaches a little further above the close than below it.
- **IV percentile** is the share of past sessions whose 21-session implied volatility was below today's. **IV rank** is where today's value sits between the lowest and highest of those sessions, from 0 to 100. Both use at most the last 92 sessions, not the 52 weeks other sites often use: `rank.sessions` counts them, from `rank.from` to `rank.to`. They are different numbers and can lie far apart: one session with very high volatility pulls the rank down and leaves the percentile where it was. `rank.percentile` is the percentile and `rank.ivRank` the rank, which is 50 when the lowest and the highest are equal. When the rank is null, say so, and do not give the percentile in its place.
- **Range track record.** A session's window counts as inside when the close 21 sessions later stayed within the 68% range that session priced. `rank.inside` of `rank.rangeScored` windows were inside, which is `rank.insidePct` percent. `rank.scored` counts another thing: the sessions behind `rank.miss`. Windows overlap and are not independent, so read the count beside every share.

## Limits to carry into an answer

- Open interest is counted once a day, so same-day positions never appear in it.
- Gamma changes as price, time to expiry and implied volatility change. The exposure at the close can differ from the exposure the next session.
- A failed update keeps the previous figures. Check the date.
- Hedging is one force among many. No level or signal says where price will go.
