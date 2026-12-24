# Glossary of the option Greeks

Two kinds of number share the names. An exposure sums the open interest of a ticker into dollars. A contract Greek describes one option. Never read one as the other: vanna exposure is not an option's vanna.

## Dealer exposures

From `get_greek_exposure` and `get_greek_history`. All are in dollars.

| Field | Name | Unit and sign | What it means |
| --- | --- | --- | --- |
| `gex` | Gamma exposure (GEX) | Dollars of dealer delta per $1 rise of the underlying. Calls positive, puts negative. | Positive: hedging tends to damp moves, selling rallies and buying dips. Negative: it tends to chase them. |
| `dex` | Delta exposure (DEX) | Dollars of delta in the open interest, in each option's own sign. | How much delta the options carry, not who holds it. Not a dealer position. |
| `vex` | Vanna exposure (VEX) | Dollars of dealer delta per 1 percentage point rise of implied volatility. Calls positive, puts negative. | Dealers trade the opposite of the change. Positive: volatility down 1 percentage point has them buy, volatility up has them sell. Negative: the other way round. |
| `cex` | Charm exposure (CEX) | Dollars of dealer delta change by the next session's close, or by expiry if sooner. A Friday covers the weekend. Calls positive, puts negative. | With price and volatility held, time alone has dealers sell when it is positive and buy when it is negative. |
| `speedEx` | Speed exposure | Change of GEX for a 1% rise of spot, each strike's implied volatility held. | A slope: near expiry the curve bends far more than a slope shows. |
| `zommaEx` | Zomma exposure | Change of GEX per 1 percentage point rise of implied volatility. | A slope with spot and time held. |
| `colorEx` | Color exposure | Change of GEX by the next session's close, or by expiry if sooner. | Revalued with price and volatility held. |

"Calls positive, puts negative" is the dealer sign: a call's Greek is added and a put's is subtracted. The vanna and charm of one option can have either sign, so the `call` side of `vex` or `cex` can be negative and the `put` side positive. Net is call plus put.

**The dealer assumption.** Every exposure but DEX assumes dealers are long every call and short every put. Open interest does not show who holds each side, so this is a model, not an observation.

**`iv30`.** The implied volatility of the listed expiry nearest 30 trading days, a yearly fraction. `get_volatility` and `compare_volatility` have another `iv30`, interpolated to 30 calendar days. The two differ, so never give one for the other.

**Sums.** `otherStrikes` sums the strikes not listed and can hold most of the exposure. Its `vex` and `cex` leave out strikes far from spot that lack a call or put value. `later` is null when no expiry is left out.

## Contract Greeks

From `get_contract_greeks`, and one Greek at a time from `get_greek_term`. Each value is of one contract per share of the underlying, not multiplied by the contract size, and not a dealer exposure. `mark` is the option's price per share and `oi` its open interest in contracts.

| Field | Unit | What it means |
| --- | --- | --- |
| `delta` | Price per $1 move | How much the option's price changes when the underlying rises $1. |
| `gamma` | Delta per $1 move | How much delta changes when the underlying rises $1. |
| `vega` | Price per volatility point | How much the price changes when implied volatility rises 1 percentage point. |
| `theta` | Price per calendar day | The rate at which the price changes as time passes. |
| `rho` | Price per rate point | How much the price changes when the interest rate rises 1 percentage point. |
| `epsilon` | Price per dividend point | How much the price changes when the dividend yield rises 1 percentage point. |
| `lambda` | Percent per 1% move | The percent change of the option's price for a 1% move of the underlying: delta times the forward (spot without one) over the mark. It is null when the mark is $0.01 or less, or delta is under 0.001 in size. |
| `vanna` | Delta per volatility point | How much delta changes when implied volatility rises 1 percentage point. |
| `charm` | Delta per calendar day | The rate at which delta changes as time passes. |
| `vomma` | Vega per volatility point | How much vega changes when implied volatility rises 1 percentage point. |
| `veta` | Vega per calendar day | The rate at which vega changes as time passes. |
| `ultima` | Vomma per volatility point | How much vomma changes when implied volatility rises 1 percentage point. |

- **Rates per day.** Theta, charm and veta are rates at this instant, not the change by tomorrow. In the last days before expiry the price cannot fall by a whole day of theta, and veta can be larger than the vega itself. Never multiply one over several days or a weekend.
- **An index** (SPX, NDX, RUT, VIX). Its options are valued on each expiration's forward, the price put-call parity implies.
  - Delta and gamma are per 1 point of that forward, not of spot, and vanna is how much that delta changes when implied volatility rises 1 percentage point.
  - Epsilon is per 1 percentage point of the yield that put-call parity implies, not of a dividend yield.
  - Theta and charm hold the forward as time passes, so they differ from a broker's figures, and charm can have the other sign.
- **`forward` is null** when none is stored for the expiration, and spot stands in for it.
- **`atm`** is the call and the put at the strike nearest the forward, or nearest spot without one. `atm` and `delta25` are read over every stored strike, so they can lie outside `lo` and `hi`.
- **`delta25`** is the call at a delta of 0.25 and the put at -0.25, read between the two listed strikes around it, so its strike can lie between two listed ones. A side is null when those strikes are more than 0.2 of delta apart. Vanna, charm, vomma and ultima cross zero next to the forward, so read them here and not at the money.
- **`listed` and `listedLater`.** `listed` has the first 80 expirations, nearest first, and `listedLater` counts the ones after them. An expiration in `listed` has its contracts in `chains` only when the call asked for it or the server picked it.

## Open interest

From `get_open_interest`, in contracts, on the latest valued session.

| Field | What it means |
| --- | --- |
| `callOI`, `putOI` | The open calls and puts, of one strike, one expiration or the ticker. |
| `putCallRatio` | `putOI` over `callOI`. Null without calls. Sites that divide volumes show another number. |
| `maxPain` | The listed strike where the options of that expiration would be worth the least in total at expiration, from open interest alone. A tie gives the lower strike. |
| `missing` | Open interest figures the chain lacks for that expiration. With any, its `putCallRatio` and `maxPain` are null. In `totals`, the contracts that the sums and the ratio leave out, so both are partial. |
| `root` | SPX and SPXW are apart, also on the same date. |

Open interest does not show who bought and who sold, so a high ratio does not say the market is bearish, and price need not move toward max pain.

## Missing numbers

- With `available: false`, `chains`, `listed` and `term` of the contract tools are empty.
- `get_greek_history` has no such flag. Its totals are null on a session without them, and a session without options data has no row, so there can be fewer rows than the period.

## Limits to carry into an answer

- Open interest is counted once a day, so same-day positions never appear in it.
- Every Greek changes as price, time to expiry and implied volatility change. An exposure at the close can differ the next session.
- Hedging is one force among many. No exposure says where price will go.
