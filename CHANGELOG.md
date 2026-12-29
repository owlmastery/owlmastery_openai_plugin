# Changelog

## 0.23.3 (2026-12-30)

- When the net gamma exposure and the side of the HVL disagree, an answer says so and no longer claims that hedging damps or adds to moves.
- Put support above the close, or call resistance below it, is named as already behind the price. A distance is always given from the close to the level.
- "What range until Friday the 11th?" gives the expected range for that day, and an IV question opens the chart that shows it.
- "This week" gives the last week with its dates. Only the week or month to date is said not to exist.
- "Always show me SPX like this" is kept: the next chats show SPX that way.
- An SPX date that a monthly and a weekly option share gives the figures of both, each named, instead of a question.
- Charts of vanna, charm and gamma take a past date. Changes in charm around a weekend or holiday are not read as a trend.
- A walk-through or a story is kept out of your own report when it is saved from the memory skill too.
- Private companies, crypto and currencies get a plain "not covered", with no ticket.
- The glossary is corrected on theta near expiry, put support, the delta of a put, the gamma regimes, and vanna and charm exposure.
- Rules that were wrong are put right: which figures are already in percent, touch odds against close odds, and when a missing figure is worth a word.

## 0.23.2 (2026-12-29)

- Odds by a day the market is closed use the next session, not the one a week later.
- For "show me vanna" without a stock, the rule to read your saved notes before asking which one now stands first.
- An IV rank says how many sessions it covers: at most 92, not the 52 weeks other sites often use. A missing total is not read as zero.
- "This week" and "this month" keep their own name and dates, and a week is not called week to date.
- A walk-through or a story is never saved over your own report, and another file never opens in place of the one you asked for.
- "Which version is it?" is answered at once. Gamma flip, zero gamma, call wall and put wall are explained by their own name, then by Owl Mastery's level.
- A support ticket has the right kind and a subject that can be read by itself, and the answer says where your tickets are listed.
- Rules that contradicted each other are cleared up.

## 0.23.1 (2026-12-27)

- "How was the market this week?" gives the market's own count of stocks above and below their HVL again, not a sum of the sectors, and looks it up once.
- A question about your list no longer looks up the same levels twice.
- "What is its status?" names only what the connection can really change.

## 0.23.0 (2026-12-27)

- Answers cost fewer tokens: the skills, their descriptions and the tools' own texts are shorter, and looking up a term reads one small file instead of the whole glossary.
- "Always open X" and other saved notes are read before a question about which stock you mean, and before a page opens.
- "Explain this point" uses only the numbers of the point, with no made-up example prices.
- When data is not available for a moment, the answer says to try again later.
- With suggestions turned off, the side panel no longer lists suggested questions.
- The skills hold no rules for older servers any more.

## 0.22.2 (2026-12-26)

- "Always open X when I ask for Y" now works for more than GEX: after "always open the Greeks explorer for vanna", "show me vanna of NVDA" opens it.
- In Claude in Chrome's side panel: "where is NVDA against its call resistance?" is answered in text and your tab stays where it is. Calls against puts and the daily change open on the Ticker page. Gamma over time opens one graph, for the period you named. For three or more stocks you get all the numbers, and the Compare page opens with the first two. If a page needs you to sign in, the answer says so. "Where is the glossary?" opens the Learn page.
- A question about odds without a price uses the nearest level, and says which. Greeks questions without a stock use the one you saved in a note.
- "Write my AMD story" no longer opens another saved story in its place.
- The first time you pick a list for your brief, the answer offers to keep it as your default. The `config` skill shows which page you chose for a topic.
- Notes on the page work with more browser tools. A story page shows bold words as bold, and no longer says that levels are upside down when one of them is missing.

## 0.22.1 (2026-12-26)

- Short questions such as "nvda gex", "show me Nvidia" or "what are the levels?" start the right skill more often, also on smaller models and in other languages.
- With charts turned off, a stock screen answers in text, without its card.
- In Claude in Chrome's side panel: a graph of the GEX explorer opens by its name, such as "Pin check", and with no stock in your question or your tab, the stock you saved in a note is used.
- Fixes to rules that contradicted each other, in briefs, reports, lists, memory and the first steps.

## 0.22.0 (2026-12-26)

- In Claude in Chrome's side panel, "show me GEX of Apple" now always opens the same place: the Ticker page, at its gamma graph. Before, it was sometimes the GEX explorer.
- You can choose another page. Name it in your message ("in the GEX explorer"), or say it once for good: "always open the GEX explorer when I ask for GEX". Forget that note, or all your memory, and Ticker is the default again.
- GEX by expiry opens on Ticker too. What Ticker cannot show, such as gamma over time or vanna, opens in the right explorer, on the Greek you asked for. A question about a graph is answered in text, and your tab stays where it is.

## 0.21.0 (2026-12-26)

- New skill `open`: "open my portfolio", "go to my lists" or "where is the volatility graph?" takes you to that page of owlmastery.com, or to one graph on it. It also tells you the site's new keyboard shortcuts and where to turn them off.
- In Claude in Chrome's side panel the answer is text about the page you have open, with no cards beside it. Claude moves your tab only when you ask to see something. A change to a list is made on the Lists page, only after you say yes.
- "Show me why" and "walk me through it" put short notes on the page, one after the other, each beside a level, a day or a graph. This needs a browser tool that can run a script on the page; anywhere else you get the same as text. "Take the notes away" removes them, and a switch on your profile page turns them off.
- Save a walk-through once, such as "do my morning walk-through", and ask for it again: the numbers are looked up fresh each time.
- A report can also be a story page: one HTML file on your computer, where the app can run a command. Claude Code asks before it writes the file. The Windows script for it has not been tried on a Windows computer yet.

## 0.20.0 (2026-12-26)

- Ask "what have I saved about NVDA?" or "where did I write about earnings?", and the app searches all your notes and longer texts at once. It also finds a text that says Nvidia instead of NVDA.
- A longer text can be about several stocks. Its short note now names them, such as "My plan for NVDA, AMD and TSM", so every chat knows the plan is there.
- "How is NVDA against its levels?" now also says what your saved plan for NVDA says about it, never as advice.

## 0.19.0 (2026-12-26)

- When you say that something changed, such as "now NDX, not SPX", the app also looks at the longer texts you saved. If your morning report still has SPX, it asks in one friendly question whether to keep it, switch it or take it out. Your answer goes into the note, so no app asks again.
- After a change in a saved text you see only what changed, before and after.
- "Remember that I hold NVDA" tells you when the stock is already in a portfolio or list. If not, it suggests your portfolio, or a list. It becomes a note only when neither can take it, or when you still want one.
- Your own levels count: with a note such as "I sell half NVDA at 150", an answer about NVDA says how far the close is from 150.
- A note about a date that has passed, such as an expired option, is no longer used as if it were still true. The app offers to forget it.
- Say "tidy up my Owl Mastery memory" to merge notes that say the same and forget old ones. Nothing changes before you say yes.
- Passwords, keys, web links and prices of the day are refused, with the reason.
- "Forget everything" asks again if another app saved something after the question.
- If your report names a list you deleted, the app says so and asks which list to use.

## 0.18.0 (2026-12-26)

- Say "remember that…" twice, in the same or in other words, and it is saved once. If a note already says it, the answer names that note.
- "I don't trade SPX anymore, now mostly NDX" replaces the SPX note. If your report still says SPX, the app asks before it changes the report. When you say it in passing, it offers once.
- A text too long for a note becomes a file, with a short note that points to it.
- A replaced or forgotten note or file waits 30 days under Recently deleted on your Profile page, where you can restore it.
- "Is NVDA in any of my lists?" also finds it in a portfolio you hid from the Ticker page, and says that the portfolio is hidden.

## 0.17.0 (2026-12-25)

- "Is NVDA in any of my lists?" looks in all your lists and portfolios at once and says where it is.
- "Add AMD to my list" picks the right list itself when it is clear: the one you just used, your default list, or the one you added to last. Otherwise it asks once, and names only lists you have.
- After an answer about a stock that is in none of your lists, it may offer in one sentence to add it to one. It stops after two you do not take, and "stop suggesting" turns it off.
- "Remember that I hold SHOP" suggests your portfolio or a list instead of a note, because a list also works in cards and briefs.
- "Make a list of the 100 biggest companies" works in one go, also with exceptions or for one sector. Answers about a stock know its market cap.

## 0.16.0 (2026-12-25)

- "Who gained and lost most today?" opens a card with the logos, prices and moves of the top gainers and losers, the four indexes, and how many stocks rose and fell. Buttons on it switch the range, from a day to five years, and open the sectors, a heat map of every stock, and the closes against the HVL.
- Each mover says what it did to its levels: crossed its HVL, closed above call resistance or below put support, or reached a 52-week high or low.
- "Which of my stocks moved most?" gives the same card for one of your lists, or all of them.
- "Which stocks are near their HVL?" and "highest IV rank" open a card too, and so does "compare NVDA and AMD": their moves on one chart, over a table of volatility and levels.
- Press a stock on a card to ask for its levels.
- The daily brief comes with one picture of the market, the movers and your list.
- Beside a card, the answer says what stands out in two or three sentences and repeats no table. A terminal draws no cards, so the table stays there.

## 0.15.0 (2026-12-25)

- New skill `support` (`$owlmastery:support`): say what is wrong or what you miss, such as "NVDA's put support looks wrong, report it" or "please add Rocket Lab". It fills in a ticket to Owl Mastery Support from the chat, with the numbers, dates and error, and shows it. It is sent only after you say yes, and you can change it first. Support answers on owlmastery.com.
- Asked for a stock Owl Mastery does not have, the answer says so and shows a ticket that asks for it. When a call keeps failing, it offers to report that.
- The line for a mistyped ticker is shorter: "I think you meant AAPL."

## 0.14.4 (2026-12-25)

- A mistyped ticker gets a friendlier line: "I think you meant AAPL, so here are its numbers."

## 0.14.3 (2026-12-25)

- Answers call a stock what you called it: ask for Apple and it says Apple, ask for aapl and it says AAPL. A stock you did not name goes by its ticker, never by a cut company name.
- A mistyped ticker is said first: "I read APPL as AAPL."

## 0.14.2 (2026-12-25)

- Odds are never for a day that is over. When the day you name has no trading, the answer takes the session before it, or the one after it if that one has closed, and says which.
- "Which stocks crossed their HVL?" starts with those whose price crossed it, and how many they are. Those where only the HVL moved come after.
- "What changed in SPX's gamma since last Friday?" also gives the old and the new call resistance, HVL and put support.
- "Remember that I like short answers", or "always short answers", saves that setting for every app you connect, instead of sending you to the settings.
- When a newer plugin is out, the answer says so, once in a conversation.
- Asked for the status, `start` gives the date of the prices and the date of the volatility.
- With a claude.ai connection in an app that draws no cards, such as a terminal, the answer lists the questions to ask next itself.
- Skills load faster: what to do on an older server is in a file of its own, opened only when needed.

## 0.14.1 (2026-12-25)

- "Run my checklist on NVDA" works: save a checklist once ("remember my checklist before a trade: …"), then name a ticker and each point is answered with the latest data.
- "Undo that" brings back the report, note or file from before the last change.
- "Send me my report every morning" gives the text to paste into a scheduled task.
- What was saved or forgotten is said in your language, with your saved words unchanged.

## 0.14.0 (2026-12-25)

- Answers say when an HVL moved over the price rather than the price through the HVL, and when put support sits at or above call resistance, so that the two do not work as walls.
- Suggested questions follow the answer: its own tickers, levels and dates, and never an ETF, earnings or a trade. None follows a request for trade advice.
- The odds of touching a price come only from the server's own figure, never from a rule of thumb.
- `levels`, `greeks`, `market` and `screen` are shorter, so they cost fewer tokens.
- New answers, with the server that has them: how often a ticker's call resistance and put support held, what changed by strike since a date, and which stocks hit a 52-week high or low.
- `learn` has a learning path for beginners: five terms in order, then a quiz.
- `start` answers "status": the plugin's version, the date of the data and what the connection may change.
- The skill picker shows a name and one line for each skill, the plugin has its logo, and `start` is the skill that Codex offers after you install.
- Codex knows from the plugin that the server uses OAuth. You stay signed in after this update.
- The README names the right command for a setting, `$owlmastery:config`, says how to update, and has steps for ChatGPT, not confirmed yet.
- A script builds the package for OpenAI's public plugin directory. Nothing is submitted.

## 0.13.2 (2026-12-24)

- New skill `report`: say once what your report has, such as "I always want a report with SPX and NDX against their levels, my Semis list and the biggest movers". From then on "give me my report" writes it with the latest data, in any AI app you connect. Say "add…" or "leave out…" to change it.
- New skill `memory`: say "remember that I mostly trade weekly SPX options" and every AI app you connect can read it. Ask what Owl Mastery remembers about you, change a note, or forget one or all. Forgetting everything asks for a yes first.
- Longer texts are saved as files, in folders like `reports/weekly`, and can point to each other with `[[reports/semis]]`. A chat sees the names and opens a file only when needed.
- Memory holds 20 notes of 160 characters and 30 files of 4,000, and no passwords or links. See them on your profile page under **Memory in AI apps**.
- On an older server, the skills say what is not there yet.

## 0.13.1 (2026-12-24)

- "Shorter" or "no chart" changes only that answer. Say "always short" or "stop suggesting" to save it for every app.
- `config` lists every setting with its choices: reply "3 short" to change one.
- Suggested questions are left out after short answers, questions and failed calls. The first time, the answer says how to turn them off.
- With charts off, the `levels` skill names the tool that gives the same numbers for each chart.

## 0.13.0 (2026-12-24)

- The brief opens with SPX and NDX against their levels, and can cover the past week.
- The `brief` skill gives a text to paste into a scheduled task. A run that nobody can answer asks nothing and says which list it used: the one you named, else your default list, Favorites or the first list with tickers. If the list you named is not there, it covers the market alone.
- Ready for a newer server: a watchlist as one card with the names nearest a gamma level first, briefs of whole lists of up to 100 tickers, a card for the market over a day or a week, screens read in pages to their end, and the figure of each condition when a screen has two or three. On a server without one of these, the skills use what it has.
- With charts turned off, the `brief`, `market` and `start` skills read the numbers without a card, but for lists of more than 50 tickers.
- A reset of all your settings asks for a yes first.
- The `market` skill never recommends a trade, an entry, a stop or a target.
- Shorter `brief`, `market` and `screen` skills.

## 0.12.1 (2026-12-24)

- New skill `config`: shows your settings and changes them. You can also just ask, such as "stop suggesting" or "no charts".
- Answers on levels, Greeks, screens and the market can end with three numbered questions to ask next. Reply with a number, or turn them off.
- New settings: charts on or off, and how far ahead odds and expected moves look.
- "Should I buy?" gets the levels, without a list of what to weigh.
- Shorter skills with the same rules.

## 0.12.0 (2026-12-24)

- Questions about one option contract, its price, implied volatility or open interest, go to the `greeks` skill.
- Asked to delete or reorder a watchlist, the `lists` skill says where that is done.
- ETFs are not covered, and the skills say so. For SPY, QQQ and IWM they offer SPX, NDX and RUT, each as a different instrument.
- The `greeks` skill and its glossary tell the two 30-day implied volatilities apart.
- The skills are ready for a newer server: moves over 1 week, 2 weeks and 3 years for any ticker, implied moves over 1 and 10 sessions side by side, how many past 68% ranges broke on each side, what changed since the session before, screens on implied volatility, the share of the market below the HVL over time, open interest with the put/call ratio and max pain, and a Greeks chart. On a server without one of these, they use what it has or say that it is not there yet.

## 0.11.0 (2026-12-24)

- The plugin sends its version to the server, so an answer can say when a newer one is out and how to update.

## 0.10.0 (2026-12-24)

- New skills: `learn` explains a term on a real ticker, and `start` shows a new user around.
- Every skill follows the default list, answer length and wording saved on the Owl Mastery profile page.

## 0.9.0 (2026-12-24)

- New skill `lists`: creates or renames a watchlist, or adds or removes tickers, each change after your confirmation.

## 0.8.1 (2026-12-24)

- Shorter skills with the same rules.

## 0.8.0 (2026-12-22)

- New skill `greeks`: exposures beyond gamma, and the Greeks of single option contracts.
