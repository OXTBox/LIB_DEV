#!/usr/bin/env python3
"""engine_table.py - tg-01: write LIB_DEV/PresentationTube/ENGINE_TABLE.md from the measured runs (no running here).

    python3 -I engine_table.py [--out FILE]

Reads (the last line for a name wins, so a re-run of one row replaces it):
  games, Python:     xtalk_py/run_files/engine_table/python_games_all.jsonl (a copy of the survey's games_survey.jsonl)
  re-timed alone:    xtalk_py/run_files/engine_table/python_games_alone.jsonl, OXT-BEYOND/tests/engine_table/alone_{xt,xray}.jsonl
  games, XT / xRay:  OXT-BEYOND/tests/engine_table/xt_games.jsonl, xray_games.jsonl  (engine_table_games.py there)
  apps:              OXT-BEYOND/tests/engine_table/apps.jsonl
  examples, xRay:    xtalk_py/run_files/engine_table/xray_examples_check.log  (bridge tools/check_examples_xt.py)
  examples, Python:  xtalk_py/run_files/engine_table/python_examples.jsonl    (examples_python.py here)
How to measure again: RUN.md beside this script.
"""
import collections, datetime, json, os, re, sys

PROJ = os.path.expanduser('~/projects')
HERE = os.path.dirname(os.path.abspath(__file__))
P = lambda *a: os.path.join(PROJ, *a)        # noqa: E731
SRC = {
    'py_games': P('xtalk_py', 'run_files', 'engine_table', 'python_games_all.jsonl'),   # a copy of games_survey.jsonl (the survey overwrites it)
    'gp_py': P('xtalk_py', 'run_files', 'engine_table', 'gameplayer_py', 'summary.txt'),   # game|exit|seconds|errors (RUN.md)
    'py_alone': P('xtalk_py', 'run_files', 'engine_table', 'python_games_alone.jsonl'),
    'xt_alone': P('OXT-BEYOND', 'tests', 'engine_table', 'alone_xt.jsonl'),
    'xray_alone': P('OXT-BEYOND', 'tests', 'engine_table', 'alone_xray.jsonl'),
    'xt_games': P('OXT-BEYOND', 'tests', 'engine_table', 'xt_games.jsonl'),
    'xray_games': P('OXT-BEYOND', 'tests', 'engine_table', 'xray_games.jsonl'),
    'apps': P('OXT-BEYOND', 'tests', 'engine_table', 'apps.jsonl'),
    'xray_ex': P('xtalk_py', 'run_files', 'engine_table', 'xray_examples_check.log'),
    'py_ex': P('xtalk_py', 'run_files', 'engine_table', 'python_examples.jsonl'),
}
GAMES = P('LIB_GAMES', 'Vibecode3D_Games')


def jsonl(path, key):
    out = collections.OrderedDict()
    if os.path.isfile(path):
        for line in open(path, encoding='utf-8', errors='replace'):
            line = line.strip()
            if line.startswith('{'):
                try:
                    d = json.loads(line)
                except ValueError:
                    continue
                out[d.get(key, '?') if isinstance(key, str) else key(d)] = d
    return out


def stamp(path):
    if not os.path.isfile(path):
        return 'not measured'
    return datetime.datetime.fromtimestamp(os.path.getmtime(path)).strftime('%d %b %Y %H:%M')


def cell(result, where='', fps=None, ms=None):
    if result is None:
        return '-'
    r = result.lower()
    word = {'ok': 'ok', 'error': 'ERROR', 'errors': 'ERROR', 'hang': 'HANG', 'no-start': 'NO START',
            'crash': 'CRASH', 'black': 'BLACK', 'needs harvest': 'needs harvest'}.get(r, result)
    s = word
    if fps:
        s += ' %s fps' % fps
    if ms:
        s += ' %s ms' % round(ms)
    if where and r != 'ok':
        s += ': ' + clean(where, 70)
    return s


def clean(t, n):
    t = re.sub(r'\s+', ' ', str(t)).replace('|', '/').replace('/home/igame3d/projects/', '')
    return t if len(t) <= n else t[:n - 1] + '…'


def py_game(r):
    if r is None:
        return None, '', None
    if r.get('timeout'):
        return 'hang', r.get('where') or r.get('timeout'), None
    if r.get('crash'):
        return 'crash', r.get('crash'), None
    errs = (r.get('load_errors') or []) + (r.get('errors') or [])
    if errs:
        e = errs[0]
        return 'error', e if isinstance(e, str) else json.dumps(e), r.get('fps')
    if r.get('lit_pct') == 0 and not r.get('card_controls'):
        return 'black', 'nothing drawn at the end', r.get('fps')
    return 'ok', '', r.get('fps')


def tally(results):
    c = collections.Counter(results)
    return ', '.join('%s %d' % (k, c[k]) for k in ('ok', 'error', 'hang', 'no-start', 'crash', 'black', 'needs harvest', None)
                     if c.get(k)) .replace('None', 'not measured') or 'not measured'


def main(a):
    out = a[a.index('--out') + 1] if '--out' in a else os.path.join(os.path.dirname(HERE), 'ENGINE_TABLE.md')
    py, xt, xr = jsonl(SRC['py_games'], 'game'), jsonl(SRC['xt_games'], 'game'), jsonl(SRC['xray_games'], 'game')
    games = sorted(f[len('Vibecode3D_Play_'):-len('.livecodescript')] for f in os.listdir(GAMES)
                   if f.startswith('Vibecode3D_Play_') and f.endswith('.livecodescript'))
    L = ['# ENGINE TABLE: what runs where (tg-01)', '',
         'Written by `tools/engine_table.py` on %s from the runs below; measured again with `tools/RUN.md`.' %
         datetime.datetime.now().strftime('%d %b %Y %H:%M'),
         'Every run is hidden (no window on the screen). Each later TOP GOAL step names its rows here.', '',
         '## What each column really ran', '',
         '| Column | Engine and host | Proves | Does not prove | Measured |', '|---|---|---|---|---|',
         '| **XT engine** | the Vibecode3D source + the contract names (LIB_ig3d contract_calls, contract_aliases) in memory, its own game.update / game.render, on the OXT-Beyond Linux engine, no screen | the game plays its frames on the xTalk engine | the Game Player\'s own setup; the look; speed on a real screen | %s |' % stamp(SRC['xt_games']),
         '| **Game Player** | the Game Player as he plays it (GL.Open: the generated engine library + game_player.livecodescript, loading screen, pause menu), in the Python window, hidden (tools/play_xt.py) | the game starts and plays in the real player setup, menus included | speed; LiveCode\'s own drawing | %s |' % stamp(SRC['gp_py']),
         '| **xRay rules** | the generated xRay engine (vibe_engine_xt3d) on the OXT-Beyond Linux engine, raylib left out (as OXT-BEYOND t60b) | the game and the xRay engine\'s scene building run | anything raylib does (the drawing, the DLL) | %s |' % stamp(SRC['xray_games']),
         '| **Python** | xtalk_py: the game through the xt3d test bench host, drawn by Python\'s raylib 6.2 (tools/games_survey.py) | the xTalk runs in Python and raylib draws it; fps | the LiveCode + xt3d.dll path | %s |' % stamp(SRC['py_games']),
         '', 'The real xRay (LiveCode + xt3d.dll on Windows) cannot run hidden from here: it needs the IDE. That is tg-04 (the owner plays three in a window).',
         'Speeds: runs went several at a time, so the numbers in the games table are NOT speeds; see "Re-timed one at a time".', '']
    gp = {}
    if os.path.isfile(SRC['gp_py']):
        for line in open(SRC['gp_py'], encoding='utf-8', errors='replace'):
            f = line.rstrip('\n').split('|', 3)
            if len(f) == 4:
                ok = f[1] == '0' and f[3].startswith('none')
                gp[f[0]] = ('ok' if ok else 'hang' if f[1] == '124' else 'error', '' if ok else f[3])
    rows, cols = [], {'xt': [], 'gp': [], 'xr': [], 'py': []}
    for g in games:
        p = py_game(py.get(g))
        x, r = xt.get(g), xr.get(g)
        q = gp.get(g, (None, ''))
        cols['gp'].append(q[0])
        cols['xt'].append(x and x.get('result')); cols['xr'].append(r and r.get('result')); cols['py'].append(p[0])
        rows.append('| %s | %s | %s | %s | %s |' % (g, cell(x and x.get('result'), x and x.get('where'), ms=x and x.get('ms_per_frame')), cell(q[0], q[1]),
                                               cell(r and r.get('result'), r and r.get('where'), ms=r and r.get('ms_per_frame')),
                                               cell(p[0], p[1], p[2])))
    L += ['## Games (%d)' % len(games), '',
          'XT engine and xRay rules: script ms a frame, no screen. Python: frames a second with raylib drawing. All taken 3-4 at a time: not speeds.', '',
          '| | XT engine | Game Player (Python window) | xRay rules | Python (xt3d bench) |', '|---|---|---|---|---|',
          '| **all** | %s | %s | %s | %s |' % (tally(cols['xt']), tally(cols['gp']), tally(cols['xr']), tally(cols['py']))] + rows + ['']
    pa, xa, ra = jsonl(SRC['py_alone'], 'game'), jsonl(SRC['xt_alone'], 'game'), jsonl(SRC['xray_alone'], 'game')
    alone = list(collections.OrderedDict.fromkeys(list(pa) + list(xa) + list(ra)))
    if alone:
        L += ['### Re-timed one at a time (a quiet machine, 600 frames)', '',
              '| Game | XT ms a frame (step + draw) | xRay rules ms a frame | Python fps (step / scene / draw ms) |', '|---|---|---|---|']
        for g in alone:
            x, r, p = xa.get(g), ra.get(g), pa.get(g)
            L.append('| %s | %s | %s | %s |' % (g,
                     '%s (%s + %s)' % (round(x['ms_per_frame'], 1), round(x.get('step_ms') or 0, 1), round(x.get('draw_ms') or 0, 1)) if x else '-',
                     round(r['ms_per_frame'], 1) if r else '-',
                     '%s (%s / %s / %s)' % (p['fps'], p.get('step_ms'), p.get('scene_ms'), p.get('draw_ms')) if p else '-'))
        L.append('')
    apps = jsonl(SRC['apps'], lambda d: (d.get('app'), d.get('engine')))
    names = list(collections.OrderedDict.fromkeys(k[0] for k in apps))
    L += ['## Our apps (%d)' % len(names), '']
    if names:
        L += ['| | XT (OXT-Beyond, no screen) | Python |', '|---|---|---|']
        for n in names:
            x, p = apps.get((n, 'xt')), apps.get((n, 'python'))
            L.append('| %s | %s | %s |' % (n, cell(x and x.get('result'), x and x.get('where')),
                                           cell(p and p.get('result'), p and p.get('where'))))
        notes = [(n, e, apps[(n, e)].get('notes')) for n in names for e in ('xt', 'python') if apps.get((n, e), {}).get('notes')]
        if notes:
            L += ['', 'Notes:'] + ['- %s, %s: %s' % (n, e, clean(t, 200)) for n, e, t in notes]
        L.append('')
    else:
        L += ['not measured', '']
    # the 227 examples
    xex = {}
    if os.path.isfile(SRC['xray_ex']):
        for line in open(SRC['xray_ex'], encoding='utf-8', errors='replace'):
            m = re.match(r'(\S+)\s+examples_xt/(\S+)\.livecodescript\s+\[(.*)\]', line.strip())
            if m:
                xex[m.group(2)] = ('ok' if m.group(1) == 'ok' else 'error', '' if m.group(1) == 'ok' else m.group(3))
    pex = jsonl(SRC['py_ex'], 'example')
    allex = sorted(set(xex) | set(pex))
    bycat = collections.OrderedDict()
    for e in allex:
        bycat.setdefault(e.split('/')[0], []).append(e)
    L += ['## The raylib examples (%d)' % len(allex), '',
          '- **xRay check** (bridge `tools/check_examples_xt.py`, %s): compiles on the 9.6.3 server, every xt3d_ call matches the bridge, six frames against stand-in xt3d_ handlers. Not raylib itself.' % stamp(SRC['xray_ex']),
          '- **Python** (`examples_python.py`, %s): 60 frames each through Python\'s raylib 6.2, hidden, one process each; ok = no script error (the look is not judged here).' % stamp(SRC['py_ex']), '',
          '| Category | xRay check | Python |', '|---|---|---|']
    for c, es in bycat.items():
        L.append('| %s (%d) | %s | %s |' % (c, len(es), tally([xex[e][0] if e in xex else None for e in es]),
                                            tally([pex[e]['result'] if e in pex else None for e in es])))
    L.append('| **all** | %s | %s |' % (tally([xex[e][0] if e in xex else None for e in allex]),
                                        tally([pex[e]['result'] if e in pex else None for e in allex])))
    bad = [e for e in allex if (e in xex and xex[e][0] != 'ok') or (e in pex and pex[e]['result'] != 'ok')]
    if bad:
        L += ['', '### Examples not ok', '', '| Example | xRay check | Python |', '|---|---|---|']
        for e in bad:
            L.append('| %s | %s | %s |' % (e, cell(*xex[e]) if e in xex else '-',
                                           cell(pex[e]['result'], pex[e].get('where')) if e in pex else '-'))
    L.append('')
    notes = os.path.join(HERE, 'engine_table_notes.md')
    if os.path.isfile(notes):
        L += [open(notes, encoding='utf-8').read()]
    open(out, 'w').write('\n'.join(L))
    print('wrote', out)


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
