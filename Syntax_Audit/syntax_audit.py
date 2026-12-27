#!/usr/bin/env python3
"""syntax_audit.py - counts what the LIB_ARRAY is written with, and writes one plain report and its tables.

    python3 -I syntax_audit.py [--list audit_list.txt] [--date 2026-12-26] [--out FOLDER]

Reads   audit_list.txt        what to look at (the Syntax Audit stack edits it)
        physics_table.txt     what a physics engine would replace: judged by a reader, names checked here
        py_equivalents.txt    each xTalk word in plain Python: written by hand, libraries checked here
Writes  LIB_DEV/Syntax_Audit_<date>.txt           the directive (kept if the stack wrote it) and the status, in plain words
        LIB_DEV/Syntax_Audit_<date>_data/*.tsv    the tables; summary.json the totals
It changes no script. Nothing is sent anywhere.
"""
import ast, collections, datetime, json, os, re, sys, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from xtalk_count import P, ENGINE, Counter, Dictionary, Manifest, Use, digest, git_files, handler_names, read   # noqa: E402
from xtalk.parser import parse_script                                                                          # noqa: E402

CALLS = 'LIB_ig3d/livecode/contract_calls.livecodescript'
ALIASES = 'LIB_ig3d/livecode/contract_aliases.livecodescript'
BRIDGE = 'xt3D_Raylib_Livecode_Bridge'
XTPY = P + '/xtalk_py/xtalk'
# not counted: generated copies, stand-ins for tests, near-copies of a game kept for a comparison
#   (LIB_COMFY/games are generated from LIB_COMFY/parts; the five small Sonnet games from SonnetArcade's parts;
#   Data/Core is an older engine; LIB_SPARK .../out are a small model's raw drafts, some do not compile)
SKIP = re.compile(r'/tests/|vibe_engine_xt3d|engine_stubs|/stubs\.|uDead_CullTest|DotMaze/step\d|LIB_ig3d/Data/Core/|LIB_SPARK/.*\bout/|LIB_COMFY/games/|'
                  r'Play_Sonnet(Glaze|Password|Rain|Runtime|Squad)\.|Play_demo\.|iGame3D_XT/Tools/window_shape\.', re.I)
SKIP_REPOS = {'LIB_LLMIN', 'LIB_LLMOUT', 'xtalk_py'}      # passing through; xtalk_py's scripts are copies of the others
CALLBACKS = ('Game.OnStart Game.OnUpdate Game.OnStop Game.OnPause Game.OnResume Game.OnClick Game.OnMenuAim Game.OnMenuShot '
             'Game.OnKill Collision.Hit').split()
KINDS = {'language', 'raylib', 'engine', 'python', 'physics'}      # any other kind is a question for Claude, in words
DIRECTIVE_END = '==== END OF THE DIRECTIVE ===='


def rows(path, n):
    """the lines of one of our tables, without comments; ' | ' between the parts"""
    for i, l in enumerate(open(path, encoding='utf-8'), 1):
        l = l.rstrip('\r\n')
        if not l.strip() or l.startswith('#'):
            continue
        r = [x.strip() for x in re.split(r'\s\|(?=\s|$)', l)]
        if len(r) < n:
            sys.exit('%s line %d: %d parts, wanted %d' % (os.path.basename(path), i, len(r), n))
        yield r


def table(folder, name, head, body):
    with open(os.path.join(folder, name), 'w', encoding='utf-8', newline='\n') as f:
        f.write('\t'.join(head) + '\n')
        for r in body:
            f.write('\t'.join(re.sub(r'[\t\r\n]+', ' ', str(x)) for x in r) + '\n')


# ---------------------------------------------------------------- how it runs in Python
class PythonSide:
    """what xtalk_py's own source says: which libraries a function uses, by reading the source"""
    def __init__(self):
        self.files, self.words, self.listed = {}, set(), set()    # words: acted on; listed: only known by name
        for root, _, names in os.walk(XTPY):
            for n in names:
                if n.endswith('.py') and n != 'reserved_names.py':
                    f = os.path.join(root, n)
                    self.files[os.path.relpath(f, XTPY)] = ast.parse(open(f, encoding='utf-8').read())
        self.modules = {f: self.imports(t) for f, t in self.files.items()}
        self.libs_all = collections.Counter(m for d in self.modules.values() for m in set(d.values()))
        for file, t in self.files.items():
            notes = {id(x.value) for x in ast.walk(t) if isinstance(x, ast.Expr)}                   # the texts that only explain
            for x in ast.walk(t):
                if isinstance(x, ast.Constant) and isinstance(x.value, str) and id(x) not in notes:
                    w = re.findall(r'[a-z_$][\w.$]*', x.value.lower())
                    (self.words if len(w) < 4 and file != 'parser.py' else self.listed).update(w)      # a long text of words is a list of names
                elif isinstance(x, ast.FunctionDef) and re.match(r'(c|x|st)_', x.name):             # c_split runs split
                    self.words.add(x.name.split('_', 1)[1])
        self.builtins = {}
        for x in ast.walk(self.files['interp.py']):
            if isinstance(x, ast.Assign) and getattr(x.targets[0], 'id', '') == 'BUILTINS':
                for k, v in zip(x.value.keys, x.value.values):
                    self.builtins[k.value] = v
        self.interp_defs = self.defs('interp.py')

    def defs(self, file):
        """the file's own names: functions, and names given a value (xt3d_SetLineWidth = _gl(...), _cos = math.cos)"""
        out = {}
        for x in self.files[file].body:
            if isinstance(x, ast.FunctionDef):
                out[x.name] = x
            elif isinstance(x, ast.Assign) and isinstance(x.targets[0], ast.Name):
                out[x.targets[0].id] = x.value
        return out

    @staticmethod
    def imports(tree):
        out = {}
        for x in ast.walk(tree):
            if isinstance(x, ast.Import):
                for a in x.names:
                    out[a.asname or a.name.split('.')[0]] = a.name.split('.')[0]
            elif isinstance(x, ast.ImportFrom) and x.level == 0 and x.module:
                for a in x.names:
                    out[a.asname or a.name] = x.module.split('.')[0]
        return {k: ('raylib' if v == 'pyray' else v) for k, v in out.items()}

    def uses(self, node, file, defs=None, deep=3):
        """the libraries a piece of source names, also through the small functions it calls"""
        mods, found = self.modules[file], set()
        for x in ast.walk(node):
            if isinstance(x, ast.Name):
                if x.id in mods:
                    found.add(mods[x.id])
                elif deep and defs and x.id in defs and defs[x.id] is not node:
                    found |= self.uses(defs[x.id], file, defs, deep - 1)
        return found

    def of_builtin(self, name):
        return self.uses(self.builtins[name], 'interp.py', self.interp_defs) if name in self.builtins else None

    def raylib(self):
        """xt3d name -> (where, raylib C functions it calls, other libraries)"""
        out = {}
        for file in ('xt3d/generated.py', 'xt3d/helpers.py'):
            defs = self.defs(file)
            for n, d in defs.items():
                if not n.startswith('xt3d_'):
                    continue
                rl = {x.attr for x in ast.walk(d) if isinstance(x, ast.Attribute) and isinstance(x.value, ast.Name) and x.value.id == 'rl'}
                libs = self.uses(d, file, defs) | ({'raylib'} if rl else set())
                out[n.lower()] = (os.path.basename(file), sorted(rl), libs - {'xtalk'})
        return out

    def native(self):
        """engine handlers written by hand in Python: lower name -> libraries"""
        file, out = 'native/vibe_engine_xt3d.py', {}
        tree = self.files[file]
        defs = self.defs(file)
        for x in ast.walk(tree):
            if isinstance(x, ast.Assign) and getattr(x.targets[0], 'id', '') == 'HANDLERS':
                for k, v in zip(x.value.keys, x.value.values):
                    out[k.value] = self.uses(defs[v.id], file, defs) if isinstance(v, ast.Name) and v.id in defs else set()
        return out

    def plain(self):
        """the Python xtalk_py itself is written with: keywords, built-in functions, library functions"""
        import builtins
        kw, fn, lib = collections.Counter(), collections.Counter(), collections.Counter()
        names = {'If': 'if', 'For': 'for', 'While': 'while', 'Try': 'try', 'With': 'with', 'Return': 'return', 'FunctionDef': 'def',
                 'ClassDef': 'class', 'Lambda': 'lambda', 'Raise': 'raise', 'Continue': 'continue', 'Break': 'break', 'Pass': 'pass',
                 'Global': 'global', 'Nonlocal': 'nonlocal', 'Import': 'import', 'ImportFrom': 'from ... import', 'Delete': 'del',
                 'Assert': 'assert', 'Yield': 'yield', 'YieldFrom': 'yield from', 'IfExp': 'a if c else b', 'ListComp': 'list comprehension',
                 'DictComp': 'dict comprehension', 'SetComp': 'set comprehension', 'GeneratorExp': 'generator', 'Match': 'match'}
        for f, t in self.files.items():
            mods = self.modules[f]
            for x in ast.walk(t):
                k = names.get(type(x).__name__)
                if k:
                    kw[k] += 1
                if isinstance(x, ast.Call) and isinstance(x.func, ast.Name) and x.func.id in vars(builtins):
                    fn[x.func.id] += 1
                if isinstance(x, ast.Attribute) and isinstance(x.value, ast.Name) and x.value.id in mods and mods[x.value.id] != 'xtalk':
                    lib[(mods[x.value.id], x.attr)] += 1
        return kw, fn, lib


# ---------------------------------------------------------------- the audit
class Audit:
    def __init__(self, listfile):
        self.t0 = time.time()
        self.plan = [r for r in rows(listfile, 4)]
        self.on = [r for r in self.plan if r[0].lower() == 'on']
        self.dic, self.man, self.py = Dictionary(), Manifest(), PythonSide()
        self.problems, self.skipped, self.copies = [], [], 0
        self.load_engine()
        self.libs = {}
        self.scripts = self.collect()
        self.c = Counter(self.dic, self.man, self.engine, self.libs)
        self.uses = {}

    def want(self, kind):
        return [r for r in self.on if r[1].lower() == kind]

    # ---- the engine: three scripts make what a game sees
    def load_engine(self):
        self.engine, self.alias = {}, {}
        for layer, path in (('core', ENGINE), ('contract call', CALLS), ('alias', ALIASES)):
            text = read(P + '/' + path)
            tree = {k.lower(): v for k, v in parse_script(text).items() if isinstance(v, tuple)}
            for n, shown in handler_names(text).items():
                if self.dic.has(n, 'message') or n not in tree:
                    continue                                           # openCard, mouseUp: the language's own messages
                if n in self.engine:
                    self.engine[n]['layer'] += ' + ' + layer           # the contract call takes the core one's place in the raylib edition
                    continue
                self.engine[n] = {'name': shown, 'layer': layer, 'kind': 'function' if tree[n][0] == 'function' else 'command'}
                if layer == 'alias':
                    called = re.search(r'(?im)^\s*(?:on|command|function)\s+%s\b.*\n\s*(?:return\s+)?([\w.]+)' % re.escape(shown), text)
                    if called:
                        self.alias[n] = called.group(1).lower()

    def repos(self, where):
        if where.upper() == 'THE REST':
            named = {r[2] for r in self.plan if r[1].lower() == 'language'}
            return sorted(d for d in os.listdir(P) if os.path.isdir(P + '/' + d + '/.git') and d not in named and d not in SKIP_REPOS)
        return [where]

    def collect(self):
        """every script once: the same text in two places counts in the first"""
        out, seen = {}, {}
        for r in self.want('language'):
            out[r[2]] = []
            for repo in self.repos(r[2]):
                if not os.path.isdir(P + '/' + repo):
                    self.problems.append('%s: no such project' % repo)
                    continue
                for f in git_files(repo, '*.livecodescript'):
                    path = repo + '/' + f
                    if SKIP.search(path):
                        self.skipped.append(path)
                        continue
                    text = read(P + '/' + path)
                    d = digest(text)
                    if d in seen:
                        self.copies += 1
                        continue
                    seen[d] = path
                    out[r[2]].append((path, text))
                    if path not in (ENGINE, CALLS, ALIASES):
                        for n, shown in handler_names(text).items():
                            self.libs.setdefault(n, path)
        return out

    def count(self):
        for where, files in self.scripts.items():
            u = self.uses[where] = Use()
            for path, text in files:
                self.c.in_engine = path in (ENGINE, CALLS, ALIASES)
                try:
                    self.c.script(text, path, u)
                except Exception as e:                                    # noqa: BLE001  (say it, go on)
                    self.problems.append('could not be read: %s (%s)' % (path, str(e)[:80]))

    def total(self, bucket, wheres=None):
        """kind -> name -> uses over several places"""
        out = collections.defaultdict(collections.Counter)
        for w, u in self.uses.items():
            if wheres is None or w in wheres:
                for k, c in u.n[bucket].items():
                    out[k].update(c)
        return out

    def files_of(self, bucket, kind, name):
        s = set()
        for u in self.uses.values():
            s |= u.files.get((bucket, kind, name), set())
        return s


def run(listfile, date, outdir):
    a = Audit(listfile)
    a.count()
    base = os.path.join(outdir, 'Syntax_Audit_' + date)
    data = base + '_data'
    os.makedirs(data, exist_ok=True)
    say, tell = [], lambda *x: say.append(' '.join(str(y) for y in x))
    s = {'date': date, 'places': {}}
    wheres = list(a.uses)
    names = {'Vibecode3D': 'Vibecode3D', BRIDGE: 'raylib-xtalk', 'LIB_GAMES': 'LIB_GAMES', 'THE REST': 'the rest'}

    tell('SYNTAX AUDIT of the LIB_ARRAY, ' + date)
    tell('Tables: ' + os.path.basename(data) + ' (open the .tsv files in any spreadsheet)')
    tell('')
    summary_at = len(say)

    # ---- 1 language
    if wheres:
        x = a.total('xtalk')
        body, eq = [], {(r[0], r[1].lower()): (r[2] if len(r) == 4 else ' | '.join(r[2:-1]), r[-1]) for r in rows(HERE + '/py_equivalents.txt', 4)}
        known = {re.split(r'\.', l)[0] for l in a.py.libs_all} | {'-'}
        for k, v in eq.items():
            for l in v[1].split(', '):
                if l not in known:
                    a.problems.append('py_equivalents.txt: %s names the library %s, which xtalk_py does not import' % (k[1], l))
        missing = []
        for kind in x:
            for n, c in x[kind].most_common():
                py, lib, how = '', '', 'by hand'
                if (kind, n) in eq:
                    py, lib = eq[(kind, n)]
                elif kind == 'property':
                    py, lib = 'an attribute of the object: obj.' + n, 'raylib draws it' if n in a.py.words else '-'
                elif kind == 'message':
                    py, lib = 'a method the window calls: def %s(self)' % n, '-'
                elif kind == 'object' or n.startswith('the number of'):
                    py, lib = 'a class of our stack model, or len(list of them)', '-'
                derived = a.py.of_builtin(n) if kind == 'function' else None
                if derived is not None:
                    lib, how = ', '.join(sorted(derived)) or '-', 'read from the source'
                end = n.split()[-1]
                run_ = ('yes' if {n, end, end.rstrip('s')} & a.py.words or kind in ('operator', 'control', 'declaration', 'chunk')
                        else 'by name only' if {n, end, end.rstrip('s')} & a.py.listed else 'no')
                if run_ != 'yes' and kind != 'message':
                    missing.append((kind, n, c, run_))
                if not py:
                    a.problems.append('no Python equivalent written for the %s "%s"' % (kind, n))
                body.append([kind, a.dic.shown.get(n, n) if ' ' not in n else n, c, len(a.files_of('xtalk', kind, n))] +
                            [a.uses[w].n['xtalk'][kind][n] for w in wheres] + [py, lib, how, run_])
        order = ['command', 'function', 'control', 'operator', 'chunk', 'property', 'object', 'constant', 'keyword', 'declaration', 'message']
        body.sort(key=lambda r: (order.index(r[0]), -r[2]))
        table(data, '1_xtalk_words.tsv', ['kind', 'word', 'uses', 'scripts'] + [names.get(w, w) for w in wheres] +
              ['plain Python', 'library in xtalk_py', 'library known', 'in xtalk_py'], body)
        s['xtalk'] = {k: {'different': len(x[k]), 'uses': sum(x[k].values())} for k in order if k in x}
        s['missing_in_python'] = missing
        tell('1. THE xTALK LANGUAGE ITSELF (our own functions and handlers not counted)')
        tell('')
        tell('   ' + ' ' * 26 + ''.join('%15s' % names.get(w, w)[:14] for w in wheres) + '%15s' % 'ALL')

        def line(label, f, last):
            tell('   %-26s' % label + ''.join('%15s' % format(f(a.uses[w]), ',') for w in wheres) + '%15s' % format(last, ','))
        U = list(a.uses.values())
        line('scripts read', lambda u: u.scripts, sum(u.scripts for u in U))
        line('lines', lambda u: u.lines, sum(u.lines for u in U))
        line('handlers we wrote', lambda u: u.handlers, sum(u.handlers for u in U))
        line('different xTalk words', lambda u: u.distinct('xtalk'), sum(len(c) for c in x.values()))
        for k in order:
            if k in x:
                line({'command': '  commands', 'function': '  functions', 'control': '  if, repeat, switch ...', 'operator': '  operators', 'chunk': '  chunks (word, item ...)',
                      'property': '  properties', 'object': '  object kinds', 'constant': '  constants', 'keyword': '  me, it, url', 'declaration': '  on, local, global ...',
                      'message': '  system messages'}[k], lambda u, k=k: len(u.n['xtalk'][k]), len(x[k]))
        line('times used, together', lambda u: u.total('xtalk'), sum(sum(c.values()) for c in x.values()))
        tell('')
        for k, label in (('command', 'Commands'), ('function', 'Functions'), ('property', 'Properties')):
            tell('   %s used most: ' % label + ', '.join('%s %s' % (a.dic.shown.get(n, n), format(c, ',')) for n, c in x[k].most_common(12)))
        words = sum(len(c) for c in x.values())
        tell('')
        for w in wheres:
            s['places'][w] = {'scripts': a.uses[w].scripts, 'lines': a.uses[w].lines, 'handlers': a.uses[w].handlers, 'different': a.uses[w].distinct('xtalk'), 'uses': a.uses[w].total('xtalk')}

    # ---- 2 engine
    if a.want('engine'):
        native = a.py.native()
        games = [w for w in wheres if w == 'LIB_GAMES']
        rest = [w for w in wheres if w not in ('LIB_GAMES', 'Vibecode3D')]
        g, e, r_ = (a.total('engine', ws)['handler'] for ws in (games, ['Vibecode3D'], rest))
        reached = set(g)
        reached |= {a.alias[n] for n in g if n in a.alias}
        body = []
        for n, d in sorted(a.engine.items(), key=lambda k: -g[k[0]]):
            files = [f for f in a.files_of('engine', 'handler', n) if f.startswith('LIB_GAMES/')]
            t = a.alias.get(n, n)
            how = 'written by hand in Python' if t in native else 'translated from the xTalk by xtalk_py'
            lib = ', '.join(sorted(native[t])) or '-' if t in native else 'none of its own'
            body.append([d['name'], d['kind'], d['name'].split('.')[0] if '.' in d['name'] else '(old name)', d['layer'], a.engine[t]['name'] if n in a.alias and t in a.engine else '',
                         g[n], len(files), e[n], r_[n], how, lib])
        table(data, '2_engine_names.tsv', ['name', 'kind', 'group', 'written in', 'passes on to', 'uses in games', 'games', 'uses in the engine', 'uses elsewhere', 'in Python', 'library'], body)
        core = [n for n, d in a.engine.items() if d['layer'] != 'alias']
        fns = sum(a.engine[n]['kind'] == 'function' for n in core)
        nowhere = [n for n in core if not g[n] and not e[n] and not r_[n] and not any(t == n for t in a.alias.values())]
        layers = collections.Counter(d['layer'] for d in a.engine.values())
        s['engine'] = {'written': len(core), 'functions': fns, 'commands': len(core) - fns, 'aliases': len(a.alias), 'names': len(a.engine), 'used_by_games': len(g),
                       'uses_in_games': sum(g.values()), 'native_in_python': len(set(native) & set(a.engine)), 'never_called': len(nowhere), 'layers': dict(layers)}
        answered = {}
        for path, text in a.scripts.get('LIB_GAMES', []):
            for n in handler_names(text):
                answered.setdefault(n, set()).add(path)
        table(data, '2_engine_messages.tsv', ['message to the game', 'games that answer it'], [[c, len(answered.get(c.lower(), ()))] for c in CALLBACKS])
        table(data, '2_engine_never_called.tsv', ['name', 'kind', 'written in'], [[a.engine[n]['name'], a.engine[n]['kind'], a.engine[n]['layer']] for n in sorted(nowhere)])
        tell('2. VIBECODE3D, OUR GAME ENGINE')
        tell('')
        tell('   %d functions and commands are written in it: %d functions, %d commands.' % (len(core), fns, len(core) - fns))
        tell('   %d more are new names that pass on to an old one (Rename Day: Entity.SetPosition is SetObjectPosition).' % len(a.alias))
        tell('   The games use %d different ones, %s times. The rest is the engine at work inside, and the editor.' % (len(g), format(sum(g.values()), ',')))
        tell('   Used most by the games: ' + ', '.join('%s %s' % (a.engine[n]['name'], format(c, ',')) for n, c in g.most_common(12)))
        tell('   Messages the engine sends to a game: %d, answered most: ' % len(CALLBACKS) +
             ', '.join('%s (%d scripts)' % (c, k) for k, c in sorted(((len(answered.get(c.lower(), ())), c) for c in CALLBACKS), reverse=True)[:4]))
        tell('   %d are not called by name in any script read: old tests, mouse and menu handlers, or called in a way a count cannot see. A list to look at, not to delete.' % len(nowhere))
        tell('')

    # ---- 3 raylib
    if a.want('raylib'):
        pr = a.py.raylib()
        use = a.total('raylib')
        flat = collections.Counter()
        for c in use.values():
            flat.update(c)
        body, mod = [], collections.defaultdict(lambda: [0, 0, 0])
        ours = collections.Counter()
        for n, f in a.man.f.items():
            fs = a.files_of('raylib', 'function', n) | a.files_of('raylib', 'helper', n)
            out = [x for x in fs if '/examples_xt/' not in x]
            helper = f['status'] == 'helper'
            ours[n] = len(out)
            py = pr.get(n)
            libs = ', '.join(sorted(py[2])) if py else ''
            m = 'our helpers' if helper else str(f.get('module') or '?')
            mod[m][0] += 1
            mod[m][1] += bool(flat[n])
            mod[m][2] += bool(out)
            body.append([f['xt3d'], f.get('raylib') or '(our helper)', m, 'helper' if helper else 'raylib', flat[n], len(fs), len(out),
                         ('raylib.' + ', raylib.'.join(py[1][:4]) if py and py[1] else 'plain Python') if py else 'not in xtalk_py', libs or '-', f.get('description', '')])
        body.sort(key=lambda r: (r[3] != 'raylib', -r[4]))
        table(data, '3_raylib_functions.tsv', ['xTalk name', 'raylib name', 'group', 'kind', 'uses', 'scripts', 'scripts outside the examples', 'in Python', 'library', 'what it does'], body)
        left = [f for f in a.man.all if f.get('status') == 'skipped']
        table(data, '3_raylib_not_wrapped.tsv', ['raylib name', 'group', 'why'], [[f.get('raylib'), f.get('module'), f.get('reason') or f.get('skip_reason') or ''] for f in left])
        w = [r for r in body if r[3] == 'raylib']
        h = [r for r in body if r[3] == 'helper']
        s['raylib'] = {'version': a.man.version, 'all': len(w) + len(left), 'wrapped': len(w), 'used': sum(r[4] > 0 for r in w), 'used_outside_examples': sum(r[6] > 0 for r in w),
                       'helpers': len(h), 'helpers_used': sum(r[4] > 0 for r in h), 'uses': sum(flat.values()), 'not_in_python': [r[0] for r in body if r[7] == 'not in xtalk_py'],
                       'groups': {k: v for k, v in mod.items()}, 'python_libs': dict(collections.Counter(l for r in body if r[4] for l in r[8].split(', ')))}
        q = s['raylib']
        tell('3. RAYLIB %s' % a.man.version)
        tell('')
        rlgl = mod['rlgl'][0]
        tell('   raylib has %d functions. xTalk can call %d of them, and %d more of its low-level layer (rlgl).' % (q['all'] - rlgl, q['wrapped'] - rlgl, rlgl))
        tell('   Of those %d we use %d. Take away the raylib examples and our own programs use %d.' % (q['wrapped'], q['used'], q['used_outside_examples']))
        tell('   Our bridge adds %d helpers of its own; we use %d.' % (q['helpers'], q['helpers_used']))
        tell('   Called %s times altogether. Used most: ' % format(q['uses'], ',') + ', '.join('%s %d' % (r[0], r[4]) for r in sorted(body, key=lambda r: -r[4])[:10]))
        tell('   By group, used of callable: ' + ', '.join('%s %d of %d' % (k, v[1], v[0]) for k, v in sorted(mod.items())))
        tell('')

    # ---- 4 python
    if a.want('python'):
        kw, fn, lib = a.py.plain()
        table(data, '4_python_of_xtalk_py.tsv', ['kind', 'library', 'name', 'uses'],
              [['keyword', '-', k, c] for k, c in kw.most_common()] + [['built-in function', '-', k, c] for k, c in fn.most_common()] +
              [['library', m, k, c] for (m, k), c in sorted(lib.items(), key=lambda t: (t[0][0], -t[1]))])
        per = collections.defaultdict(lambda: [0, 0])
        for (m, k), c in lib.items():
            per[m][0] += 1
            per[m][1] += c
        extra = {'raylib', 'imgui_bundle', 'numpy', 'cffi'}               # cffi arrives with raylib
        s['python'] = {'keywords': len(kw), 'builtins': len(fn), 'libraries': {m: v for m, v in per.items()}}
        tell('4. THE SAME IN PLAIN PYTHON (xtalk_py)')
        tell('')
        tell('   xtalk_py itself is written with %d kinds of Python statement, %d built-in functions, and these libraries' % (len(kw), len(fn)))
        tell('   (different functions of each / times named):')
        std = sorted((m for m in per if m not in extra), key=lambda m: -per[m][1])
        tell('     come with Python: ' + ', '.join('%s %d/%d' % (m, *per[m]) for m in std))
        tell('     to install:       ' + ', '.join('%s %d/%d' % (m, *per[m]) for m in sorted(extra) if m in per))
        tell('   What each does for us:')
        for m, what in (('math', 'sin, cos, sqrt, round, trunc and the other sums'), ('random', 'random() and the randomSeed'), ('re', 'replaceText, matchText, filter, format'),
                        ('hashlib', 'md5Digest, sha1Digest'), ('base64', 'base64Encode, base64Decode'), ('datetime', 'the date, the time, convert'), ('time', 'the milliseconds, the seconds, timers'),
                        ('subprocess', 'shell(), launch'), ('os', 'files, folders, reading and writing'), ('raylib', 'the window, all drawing, keys, mouse, clipboard, sound of the raylib examples, and every xt3d_ call'),
                        ('imgui_bundle', 'menus, dialogs and tabs (Dear ImGui)'), ('numpy', 'only inside a few raylib helpers, for picture and sample data')):
            if m in per:
                tell('     %-13s %s' % (m, what))
        if a.want('engine'):
            tell('   The engine: %d handlers are written by hand in Python for speed (one, Vibe.Color, is of the raylib edition), with %s, all part of Python.' % (len(native), ', '.join(sorted({l for v in native.values() for l in v} - {'xtalk'})) or 'no library'))
            tell('     The others are translated from the xTalk each time, so there is no second copy to keep.')
        if a.want('raylib'):
            bad = s['raylib']['not_in_python']
            tell('   raylib: every xt3d_ name has its twin in Python%s.' % ('' if not bad else ', but for ' + ', '.join(bad)))
        if wheres:
            for state, words_ in (('by name only', 'known by name, but no code that acts on them was found'), ('no', 'not known at all')):
                for ks, label in ((('command', 'function'), 'commands and functions'), (('property', 'constant', 'object', 'keyword'), 'properties and the like')):
                    m = sorted((z for z in s['missing_in_python'] if z[3] == state and z[0] in ks), key=lambda z: -z[2])
                    if m:
                        tell('   xTalk %s %s in xtalk_py (%d): ' % (label, words_, len(m)) + ', '.join('%s %d' % (a.dic.shown.get(z[1], z[1]), z[2]) for z in m[:25]) + (' ...' if len(m) > 25 else ''))
        tell('   Word by word: 1_xtalk_words.tsv, column "plain Python".')
        tell('')

    # ---- 5 physics
    if a.want('physics'):
        cache, body, stale, big = {}, [], [], []
        lines_of = collections.Counter()
        for r in rows(HERE + '/physics_table.txt', 2):
            if r[0] == 'keep':
                s['physics_keep'] = r[1].split()
                continue
            if r[0] == 'most':
                big = r[1].split()
                continue
            kind, where, handlers, share, plane, now, then = (r + [''] * 7)[:7]
            f = ENGINE if where == 'ENGINE' else 'LIB_RAYCAST/livecode/lib_raycast.livecodescript' if where == 'LIB_RAYCAST' else 'LIB_GAMES/Vibecode3D_Games/Vibecode3D_Play_%s.livecodescript' % where
            if f not in cache:
                try:
                    cache[f] = read(P + '/' + f)
                except OSError:
                    stale.append(where + ': the script is gone')
                    cache[f] = ''
            n = 0
            at = []
            for hn in handlers.split():
                m = re.search(r'(?ims)^[ \t]*(?:private[ \t]+)?(?:on|command|function)[ \t]+%s\b.*?^[ \t]*end[ \t]+%s\b' % (re.escape(hn), re.escape(hn)), cache[f])
                if not m:
                    stale.append('%s: no handler %s any more' % (where, hn))
                    continue
                k = m.group(0).count('\n') + 1
                n += k
                at.append(cache[f].count('\n', 0, m.start()) + 1)
            lines_of[share] += n
            body.append([kind, where, handlers, share, plane, now, then, n, ' '.join(map(str, at)), f])
        table(data, '5_physics.tsv', ['kind', 'where', 'handlers', 'share', 'plane', 'now', 'with a physics engine', 'lines', 'at line', 'script'], body)
        rules = []
        for path, text in a.scripts.get('LIB_GAMES', []):
            for i, l in enumerate(text.split('\n'), 1):
                m = re.match(r'\s*Collision\.(AddRule|SetGroup)\s+(.*?)\s*(?:--.*)?$', l)
                if m:
                    rules.append([path.split('Play_')[-1][:-15], 'rule' if m.group(1) == 'AddRule' else 'group', m.group(2).replace('"', ''), '', i])
                for m in re.finditer(r'\b(k(?:\w*(?:Grav\w*|Friction|Drag|Bounce|BackLoss|Thrust|Kick|Flap|MaxPower|JumpV?|RollV|BallRoll|BallHop)))\s*=\s*(-?[\d.]+)', l) if re.match(r'\s*constant\b', l, re.I) else ():
                    rules.append([path.split('Play_')[-1][:-15], 'number', m.group(1), m.group(2), i])
        table(data, '5_physics_rules_and_numbers.tsv', ['game', 'kind', 'name', 'value', 'at line'], rules)
        kinds = collections.Counter(r[0] for r in body)
        gms = sorted({r[1] for r in body if r[1] not in ('ENGINE', 'LIB_RAYCAST')})
        covered = set(gms) | set(s.get('physics_keep', []))
        newer = sorted({p.split('Play_')[1][:-15] for p, _ in a.scripts.get('LIB_GAMES', []) if 'Play_' in p} - covered)
        s['physics'] = {'rows': dict(kinds), 'games_big': big, 'games_touched': len(gms), 'games_kept': len(s.get('physics_keep', [])), 'handlers': len({(r[1], h) for r in body for h in r[2].split()}),
                        'lines_whole': lines_of['whole'] + lines_of['helper'], 'lines_part': lines_of['part'], 'rules_found': len(rules), 'games_not_judged': newer, 'stale': stale}
        z = s['physics']
        plane = collections.Counter(r[4] for r in body if r[1] not in ('ENGINE', 'LIB_RAYCAST'))
        tell('5. WHAT A 2D OR 3D PHYSICS ENGINE WOULD REPLACE')
        tell('')
        tell('   This part is judgement, not counting: read by Claude, the handler names checked by the program.')
        tell('   Most handlers were judged from their motion and touch-test lines; only the biggest were read from start to end.')
        tell('   %d games have something for it; %d have nothing (boards, grids, timed games).' % (z['games_touched'], z['games_kept']))
        tell('   A lot to gain: %s. (Judged.) The others would swap smaller pieces.' % ', '.join(z['games_big']))
        tell('   %d entries: %s.' % (len(body), ', '.join('%d %s' % (c, k + ('s' if c > 1 else '')) for k, c in kinds.most_common())))
        tell('   2D is enough for %d of the game entries, %d want 3D, %d could be either.' % (plane['2D'], plane['3D'], plane['2D+h']))
        tell('   %d handlers named. About %s lines could go whole; another %s lines are in handlers where only a part would go.' % (z['handlers'], format(z['lines_whole'], ','), format(z['lines_part'], ',')))
        tell('')
        tell('   Where it pays most (whole pieces of motion and bounce code):')
        for r in body:
            if r[3] == 'whole':
                tell('     %-16s %-3s %s' % ('the engine' if r[1] == 'ENGINE' else r[1], r[4], r[5]))
        tell('   Things that would become bodies:')
        for r in body:
            if r[0] == 'instance':
                tell('     %-16s %-3s %s' % (r[1], r[4], r[6]))
        num = [r for r in rules if r[1] == 'number']
        tell('   Rules: %d collision rules and %d groups in the games (%s).' % (sum(r[1] == 'rule' for r in rules), sum(r[1] == 'group' for r in rules), ', '.join(sorted({r[0] for r in rules if r[1] != 'number'}))))
        tell('   Numbers a physics engine would be given (gravity, bounce, drag ...): %d, in %d games.' % (len(num), len({r[0] for r in num})))
        tell('   Look out: PhotonBall and VectorToss run the ball ahead of time to aim and to think. An engine must be able to do that too.')
        tell('   Small gain only: games with nothing but simple touch tests (last group of the table).')
        tell('   Nothing in the project uses a physics engine today. raylib has none: only touch and ray tests.')
        tell('')

    # ---- questions in words
    asks = [r for r in a.on if r[1].lower() not in KINDS]
    if asks:
        s['ask'] = [r[1:] for r in asks]
        tell('WAITING FOR CLAUDE: questions in words, no program can count these')
        tell('')
        for r in asks:
            tell('   - %s: %s' % (r[2], r[3]))
        tell('')

    # ---- what is left over
    unk = a.total('unknown')
    body = [[k, n, c, ', '.join(sorted(a.files_of('unknown', k, n))[:3])] for k in unk for n, c in unk[k].most_common()]
    cus = a.total('custom')['property']
    body += [['custom property', n, c, ', '.join(sorted(a.files_of('custom', 'property', n))[:3])] for n, c in cus.most_common()]
    table(data, '6_not_placed.tsv', ['kind', 'name', 'uses', 'where'], body)
    lib = a.total('lib')['handler']
    own = a.total('own')['handler']
    table(data, '6_our_own_handlers_across_projects.tsv', ['name', 'uses', 'written in'], [[n, c, a.libs.get(n, '')] for n, c in lib.most_common()])
    un = sum(sum(c.values()) for c in unk.values())
    s['left'] = {'unknown_names': sum(len(c) for c in unk.values()), 'unknown_uses': un, 'custom_properties': len(cus), 'own_uses': sum(own.values()), 'lib_uses': sum(lib.values())}
    s['skipped'], s['copies'], s['problems'] = a.skipped, a.copies, a.problems
    s['seconds'] = round(time.time() - a.t0, 1)

    tell('WHAT WAS CHECKED, AND WHAT WAS NOT')
    tell('')
    if wheres:
        tell('   Scripts were read by xtalk_py\'s own xTalk reader, so words in comments and in quotes are not counted.')
        tell('   Left out: %d scripts that are generated, stand-ins for tests, near-copies or raw drafts, and %d exact copies.' % (len(a.skipped), a.copies))
        bad = [b for u in a.uses.values() for b in u.bad]
        s['handlers_not_read'] = bad
        tell('   %d handlers could not be read and are not in the counts:' % len(bad))
        for b in bad:
            tell('     ' + b)
        tell('   xtalk_py\'s own scripts are copies of the others: they are not counted. Stacks saved as .livecode files are not read.')
        tell('   Linking words (to, into, of, the) are not counted. Code built as text and run with "do" or "value" is not seen.')
        tell('   Not placed: %d names used %d times, neither xTalk nor ours as far as the program can tell (6_not_placed.tsv), and %d custom properties.' % (s['left']['unknown_names'], un, len(cus)))
        tell('   The Python equivalents are written by hand; the library is read from the source for functions, raylib and the engine. "in xtalk_py: yes" means code there names the word, not that it was tested.')
    for z in a.problems + (s.get('physics') or {}).get('stale', []):
        tell('   TO LOOK AT: ' + z)
    for g in (s.get('physics') or {}).get('games_not_judged', []):
        tell('   TO LOOK AT: the game %s is new: no one has judged its physics yet (add it to Syntax_Audit/physics_table.txt).' % g)
    tell('   Time taken: %s seconds.' % s['seconds'])

    # ---- the short story, on top
    top = ['IN SHORT']
    if 'xtalk' in s:
        top.append('   xTalk words we use:            %5d different (%d commands, %d functions, %d properties, %d other)' % (
            words, s['xtalk']['command']['different'], s['xtalk']['function']['different'], s['xtalk']['property']['different'],
            words - sum(s['xtalk'][k]['different'] for k in ('command', 'function', 'property'))))
    if 'engine' in s:
        top.append('   Vibecode3D functions+commands: %5d written, %d names used by the games' % (s['engine']['written'], s['engine']['used_by_games']))
    if 'raylib' in s:
        top.append('   raylib functions:              %5d used, of %d xTalk can call; %d without the raylib examples (plus %d of our %d helpers)' % (s['raylib']['used'], s['raylib']['wrapped'], s['raylib']['used_outside_examples'], s['raylib']['helpers_used'], s['raylib']['helpers']))
    if 'python' in s:
        top.append('   Python libraries to install:   %5d (raylib, imgui-bundle, numpy); the rest comes with Python' % 3)
    if 'physics' in s:
        top.append('   Physics engine:                %5d games would gain a lot, %d a little, %d nothing' % (len(s['physics']['games_big']), s['physics']['games_touched'] - len(s['physics']['games_big']), s['physics']['games_kept']))
    n = len(a.problems) + len((s.get('physics') or {}).get('stale', [])) + len((s.get('physics') or {}).get('games_not_judged', []))
    if asks:
        top.append('   Questions for Claude:          %5d waiting' % len(asks))
    top.append('   Status: done. ' + ('Nothing needs a look.' if not n else '%d thing%s to look at, at the end.' % (n, '' if n == 1 else 's')))
    say[summary_at:summary_at] = top + ['']
    json.dump(s, open(data + '/summary.json', 'w', encoding='utf-8'), indent=1, sort_keys=True, default=list)

    report = base + '.txt'
    directive = ''
    if os.path.exists(report):
        old = open(report, encoding='utf-8-sig', errors='replace').read().replace('\r\n', '\n').replace('\r', '\n')
        if DIRECTIVE_END in old:
            directive = old.split(DIRECTIVE_END)[0]
    if not directive:
        directive = make_directive(a.plan, date)
    with open(report, 'w', encoding='utf-8', newline='\n') as f:
        f.write(directive.rstrip('\n') + '\n' + DIRECTIVE_END + '\n\n' + '\n'.join(say).rstrip('\n') + '\n')
    print('\n'.join(top))
    print('   Report: ' + report)


def make_directive(plan, date):
    """the same text the stack writes"""
    out = ['DIRECTIVE: SYNTAX AUDIT, ' + date, 'For: Claude (or another AI working on the LIB_ARRAY)', '', 'Audit these:']
    out += ['  - %s: %s (%s)' % (r[1], r[2], r[3]) for r in plan if r[0].lower() == 'on']
    out += ['Do:', '  1. Run  python3 -I LIB_DEV/Syntax_Audit/syntax_audit.py  (the button has already run it if there are results below).',
            '  2. Look at every line that says TO LOOK AT and put it right: a new game goes into physics_table.txt after reading its script,',
            '     a new xTalk word into py_equivalents.txt. Then run it again.',
            '  3. A line of the kind "ask" is a question in words: answer it under the results, in this file.',
            '  4. Tell the owner the status in plain words.', '']
    return '\n'.join(out)


if __name__ == '__main__':
    arg = sys.argv[1:]
    if '-h' in arg or '--help' in arg:
        sys.exit(print(__doc__))
    opt = dict(zip(arg[::2], arg[1::2]))
    date_ = opt.get('--date', datetime.date.today().isoformat())
    if not re.fullmatch(r'[\w-]+', date_):
        sys.exit('--date: letters, digits and - only')
    out_ = opt.get('--out', os.path.dirname(HERE))
    try:
        run(opt.get('--list', HERE + '/audit_list.txt'), date_, out_)
    except BaseException as e:                                   # the stack waits for an answer: say what went wrong in the same file
        rep = os.path.join(out_, 'Syntax_Audit_%s.txt' % date_)
        old = open(rep, encoding='utf-8-sig', errors='replace').read().split(DIRECTIVE_END)[0] if os.path.exists(rep) else ''
        with open(rep, 'w', encoding='utf-8', newline='\n') as f:
            f.write(old + DIRECTIVE_END + '\n\nIN SHORT\n   Status: FAILED. %s: %s\n   Nothing was counted. Claude can look: the directive above is kept.\n' % (type(e).__name__, e))
        raise
