# Measuring the ENGINE TABLE again (tg-01, and at the end of Part 1)

Everything runs hidden. Clear the old results first (each runner appends), then run the parts at the same time where marked, then build.
Only 7 GB of memory: keep it to about 6 processes at once in total.

```sh
cd ~/projects
rm -f OXT-BEYOND/tests/engine_table/*.jsonl xtalk_py/run_files/engine_table/*.jsonl

# 1. games in Python (about 15 min, 4 at a time)        -> xtalk_py/run_files/games_survey.jsonl
(cd xtalk_py && .venv/bin/python -I tools/games_survey.py --jobs 4 --frames 600 --timeout 300)
cp xtalk_py/run_files/games_survey.jsonl xtalk_py/run_files/engine_table/python_games_all.jsonl   # the survey overwrites its file

# 2. games in XT and in xRay rules (OXT-Beyond Linux engine, no screen)   -> OXT-BEYOND/tests/engine_table/{xt,xray}_games.jsonl
(cd OXT-BEYOND/tests/engine_table && python3 -I engine_table_games.py --engine xt --jobs 3 && python3 -I engine_table_games.py --engine xray --jobs 3)   # 7-10 min each

# 3. our apps in XT and Python                                            -> OXT-BEYOND/tests/engine_table/apps.jsonl
(cd OXT-BEYOND/tests/engine_table && python3 -I apps_run.py)   # about 3 min, one app at a time

# 4. the 227 raylib examples
(cd xt3D_Raylib_Livecode_Bridge && python3 -I tools/check_examples_xt.py) > xtalk_py/run_files/engine_table/xray_examples_check.log 2>&1   # about 20 s
(cd xtalk_py && .venv/bin/python -I ../LIB_DEV/PresentationTube/tools/examples_python.py --jobs 3)

# 4b. the Game Player (GL.Open) in the Python window, hidden, 4 at a time (about 6 min)  -> .../gameplayer_py/summary.txt
(cd xtalk_py && O=run_files/engine_table/gameplayer_py && mkdir -p $O && ls ../LIB_GAMES/Vibecode3D_Games/Vibecode3D_Play_*.livecodescript \
  | sed 's/.*Vibecode3D_Play_//;s/\.livecodescript//' > $O/names && cat $O/names | WAYLAND_DISPLAY=no-wayland xargs -P4 -I{} sh -c \
  's=$(date +%s); timeout 150 .venv/bin/python -I tools/play_xt.py {} "frames 600" "key return" "frames 20" "key space" "frames 100" errors > '$O'/{}.out 2>'$O'/{}.err; echo "$? $(( $(date +%s) - s ))" > '$O'/{}.rc' \
  && cd $O && for g in $(cat names); do echo "$g|$(cut -d' ' -f1 $g.rc)|$(cut -d' ' -f2 $g.rc)|$(sed -n '/^errors$/,$p' $g.out | sed 1d | head -2 | tr '\n' ' ')"; done > summary.txt)

# 5. the table
python3 -I LIB_DEV/PresentationTube/tools/engine_table.py
```

Speeds: anything measured several at a time is rough. The "Re-timed one at a time" rows (nothing else running):
```sh
(cd xtalk_py && for g in DotMaze MeadowMarsh DeadDays SquadBuggy VectorToss BatDuel uDead StackDown; do
   .venv/bin/python -I tools/games_survey.py --one $g --frames 600 2>/dev/null | grep '^{'; done > run_files/engine_table/python_games_alone.jsonl)
(cd OXT-BEYOND/tests/engine_table && rm -f alone_*.jsonl && for e in xt xray; do python3 -I engine_table_games.py --engine $e --jobs 1 \
   --out alone_$e.jsonl MeadowMarsh DeadDays DotMaze EagleDive BlockCityHustle SquadBuggy uDead StackDown; done)
```
Stray writes: the XT runs write a little into ~/Documents (Linux home); next time give them their own HOME.
