#!/usr/bin/env python3
"""examples_python.py - tg-01: every xTalk raylib example (x1-16) run hidden in the Python engine, one process each.

    ~/projects/xtalk_py/.venv/bin/python -I examples_python.py [--jobs 3] [--frames 60] [--timeout 120] [NAME...]
    ... --one PATH          (one example, one JSON line: what the others run)

Uses xtalk_py/tools/run_example_xt.py run() as it is (hidden window, silent audio, the example's writes in
xtalk_py/run_files/examples_xt/<name>/). A hang loses only its own example. Out: one JSON line an example in
xtalk_py/run_files/engine_table/python_examples.jsonl {"example", "result": ok|error|hang|no-start, "where",
"frames", "ms_median"}.
"""
import glob, json, os, subprocess, sys, time
from concurrent.futures import ThreadPoolExecutor

PROJ = os.path.expanduser('~/projects')
XP = os.path.join(PROJ, 'xtalk_py')
EXAMPLES = os.path.join(PROJ, 'xt3D_Raylib_Livecode_Bridge', 'examples_xt')
OUT = os.path.join(XP, 'run_files', 'engine_table', 'python_examples.jsonl')
PY = os.path.join(XP, '.venv', 'bin', 'python')


def opt(a, k, d):
    return a[a.index(k) + 1] if k in a else d


def one(src, frames):
    os.chdir(XP)
    sys.path.insert(0, XP)
    sys.path.insert(0, os.path.join(XP, 'tools'))
    os.environ.setdefault('WAYLAND_DISPLAY', 'no-wayland')
    import run_example_xt
    r = run_example_xt.run(src, frames, {frames - 1}, quiet=True)
    err = r['errors'][0] if r['errors'] else None
    print('ENGINE_TABLE ' + json.dumps({'frames': r['frames'], 'ms_median': r['ms_median'],
                                        'errors': len(r['errors']), 'where': ' | '.join(map(str, err))[:300] if err else ''}))


def run(src, frames, timeout):
    name = os.path.relpath(src, EXAMPLES)[:-len('.livecodescript')]
    t0 = time.time()
    rec = {'example': name}
    try:
        p = subprocess.run([PY, '-I', os.path.abspath(__file__), '--one', src, '--frames', str(frames)],
                           capture_output=True, text=True, timeout=timeout)
        line = [l for l in p.stdout.splitlines() if l.startswith('ENGINE_TABLE ')]
        if line:
            d = json.loads(line[-1][13:])
            rec.update(result='error' if d['errors'] else 'ok', where=d['where'], frames=d['frames'], ms_median=d['ms_median'])
        else:
            tail = (p.stderr or p.stdout).strip().splitlines()[-3:]
            rec.update(result='no-start', where=' | '.join(tail)[:300])
    except subprocess.TimeoutExpired:
        rec.update(result='hang', where='over %d s' % timeout)
    rec['seconds'] = round(time.time() - t0, 1)
    return rec


def main(a):
    frames = int(opt(a, '--frames', '60'))
    if '--one' in a:
        return one(opt(a, '--one', ''), frames)
    jobs, timeout = int(opt(a, '--jobs', '3')), int(opt(a, '--timeout', '120'))
    names = [x for x in a if not x.startswith('--') and not x.isdigit()]
    files = sorted(glob.glob(os.path.join(EXAMPLES, '*', '*.livecodescript')))
    if names:
        files = [f for f in files if os.path.basename(f)[:-15] in names]
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, 'a') as fh, ThreadPoolExecutor(jobs) as ex:
        for rec in ex.map(lambda f: run(f, frames, timeout), files):
            fh.write(json.dumps(rec) + '\n'); fh.flush()
            print('%-45s %-8s %s' % (rec['example'], rec['result'], rec.get('where', '')[:90]), flush=True)


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
