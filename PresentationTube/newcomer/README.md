# A small local model as a newcomer: first try, 23 Dec 2026

The owner's idea: let a low powered model in LM Studio read our first pages and see where it gets stuck. Model: Spark (spark-x2.6-4b), no window, no tools. It reads one page and
answers five questions as "Sam", who likes games and has never used Git. `newcomer.py OUTPUT PAGE ...` asks; `control.py` asks again in four ways.

- **The yes or no ("would you try it?") means nothing.** Sam said no to the LIB_GAMES page once and yes the next time. In the control run all six finished answers were yes.
- **Where it gets stuck is worth more.** Told that it never used Git, it got stuck at `git clone` both times it answered; with nothing said about Git, nowhere; with a page that says
  "download the zip, double-click", nowhere. A user of Git got stuck at the developer step: the page names an xTalk IDE and does not say how to get one.
- **It often gives no answer:** 7 of the 10 pages tried, and 2 of the 8 control questions. It thinks until its room or the time is gone (two runs at once made that worse).
- Next time: a model that does not think aloud, one run at a time, several answers a page, and only the "stuck" line counted.
