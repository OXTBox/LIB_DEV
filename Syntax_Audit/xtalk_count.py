"""xtalk_count.py - reads xTalk scripts with xtalk_py's real parser and puts every word used in one bucket.

Used by syntax_audit.py. Not a text search: each script becomes a tree of statements, so comments, the text
inside quotes and variable names are never counted by mistake.

A name that is called goes in the FIRST bucket that knows it:
  raylib    xt3d_Something                    (looked up in the raylib bridge's manifest)
  own       a handler of the same file
  xtalk     the language's Dictionary         (as a command, function, property ...)
  engine    a handler of the Vibecode3D engine script
  lib       a handler of any other project of ours
  unknown   none of them: always listed, never dropped
"""
import collections, hashlib, json, os, re, subprocess, sys

P = os.environ.get('SYNTAX_AUDIT_PROJECTS') or os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))      # the projects folder (the test names another)
sys.path.insert(0, os.path.join(P, 'xtalk_py'))
from xtalk.parser import OBJTYPES, parse_script                                                  # noqa: E402

ENGINE = 'Vibecode3D/livecode/VIBECODE3D_LIB_MCP_11_11_2026_647PM.livecodescript'
MANIFEST = P + '/xt3D_Raylib_Livecode_Bridge/xt3d_raylib_manifest.json'
DICT = P + '/xtalk_py/data/lc_dictionary/decoded/lc963.json'
ADJ = {'short', 'long', 'abbreviated', 'abbrev', 'effective', 'english', 'system', 'internet', 'detailed', 'working'}
# one name for words the language treats as the same
SAME = {'grc': 'graphic', 'btn': 'button', 'fld': 'field', 'cd': 'card', 'img': 'image', 'grp': 'group', 'bg': 'background',
        'bkgnd': 'background', 'wd': 'stack', 'window': 'stack', 'location': 'loc', 'rectangle': 'rect', 'itemdel': 'itemdelimiter',
        'linedel': 'linedelimiter', 'backcolor': 'backgroundcolor', 'forecolor': 'foregroundcolor', 'textcolor': 'foregroundcolor',
        'cr': 'return', 'lf': 'linefeed', 'millisecs': 'milliseconds', 'ticks': 'ticks', 'secs': 'seconds', 'highlite': 'hilite',
        'highlight': 'hilite', 'hilight': 'hilite', 'hilited': 'hilite', 'numtochar': 'numtochar', 'vis': 'visible', 'filled': 'opaque',
        'width': 'width', 'botright': 'bottomright', 'colour': 'color', 'penwidth': 'linesize', 'lineinc': 'lineinc'}

OBJECTS = set(OBJTYPES) | {'file', 'folder', 'process', 'socket', 'variable'}


def git_files(repo, *patterns):
    r = subprocess.run(['git', '-C', os.path.join(P, repo), 'ls-files', '-z', *patterns], capture_output=True, text=True)
    return [f for f in r.stdout.split('\0') if f]


def read(path):
    return open(path, encoding='utf-8-sig', errors='replace').read()


class Dictionary:
    """the language's own words, by what they are"""
    def __init__(self):
        self.kinds = collections.defaultdict(set)
        self.shown = {}
        self.complete = os.path.exists(DICT)
        if not self.complete:
            raise SystemExit('missing the decoded Dictionary: run xtalk_py/tools/lc_dictionary_decode.py first')
        for e in json.load(open(DICT)):
            if e['api'] != 'livecode_script' or e['library'] != 'LiveCode Script' or e['type'] in ('glossary', 'library'):
                continue
            for n in [e['name']] + list(e['data'].get('Synonyms') or []):
                n = re.sub(r'\s*\(.*\)$', '', str(n)).strip()
                self.kinds[n.lower()].add(e['type'])
                self.shown.setdefault(n.lower(), n)
                if e['type'] == 'command' and ' ' in n:                  # "lock screen", "read from file": the command is lock, read
                    self.kinds[n.lower().split()[0]].add('command')

    def has(self, name, *kinds):
        return bool(self.kinds.get(name.lower(), set()) & set(kinds))


class Manifest:
    def __init__(self):
        m = json.load(open(MANIFEST))
        self.version, self.counts = m['raylib_version'], m['counts']
        self.f = {f['xt3d'].lower(): f for f in m['functions'] if f.get('xt3d')}
        self.all = m['functions']
        # a few helpers are written by hand in the extension itself and are not in the manifest
        lcb = open(P + '/xt3D_Raylib_Livecode_Bridge/xt3d.lcb', encoding='utf-8').read()
        for n in re.findall(r'(?m)^public handler (xt3d_\w+)', lcb):
            if n.lower() not in self.f:
                f = {'xt3d': n, 'raylib': '', 'module': 'helper', 'status': 'helper', 'description': 'helper written in the extension itself'}
                self.f[n.lower()] = f
                self.all.append(f)


class Use:
    """what one target uses: bucket -> kind -> name -> [uses, files]"""
    def __init__(self):
        self.n = collections.defaultdict(lambda: collections.defaultdict(collections.Counter))
        self.files = collections.defaultdict(set)
        self.lines = self.scripts = self.handlers = 0
        self.bad = []

    def add(self, bucket, kind, name, f, k=1):
        self.n[bucket][kind][name] += k
        self.files[(bucket, kind, name)].add(f)

    def distinct(self, bucket):
        return sum(len(c) for c in self.n[bucket].values())

    def total(self, bucket):
        return sum(sum(c.values()) for c in self.n[bucket].values())


class Counter:
    def __init__(self, dic, man, engine, libs):
        self.d, self.m, self.engine, self.libs = dic, man, engine, libs
        self.in_engine = False                # reading one of the engine's own scripts: its handlers are engine names

    # ---- which bucket
    def called(self, name, kind, own):
        """a name used as a command or a function"""
        n = name.lower()
        if n.startswith('xt3d_'):
            return ('raylib', 'helper' if self.m.f.get(n, {}).get('status') == 'helper' else 'function') if n in self.m.f else ('unknown', 'xt3d name not in the manifest')
        if n == '$env':
            return 'xtalk', 'keyword'
        if n == 'elements':
            return 'xtalk', 'function'
        if n.startswith('xtsfx_'):
            return 'lib', 'handler'                   # our sound extension, LIB_SFX
        if n.startswith('vibe.orig.'):
            return 'engine', 'handler'                # the raylib edition's word for the engine's first version of a handler
        if kind == 'function' and n in ('file', 'process', 'folder'):
            return 'xtalk', 'object'                  # open file (tPath & ".txt"): the brackets are not a call
        if n in own:
            return ('engine' if n in self.engine and own is not None and self.in_engine else 'own'), 'handler'
        other = 'function' if kind == 'command' else 'command'
        if self.d.has(n, kind) or (kind == 'function' and self.d.has(n, 'property', 'keyword')):
            return 'xtalk', kind
        if n in self.engine:
            return 'engine', 'handler'
        if n in self.libs:
            return 'lib', 'handler'
        if self.d.has(n, other):
            return 'xtalk', other
        if self.d.has(n, 'message'):
            return 'xtalk', 'message'
        return 'unknown', kind

    def prop(self, words, own, setting=False):
        """`the short name of x`: the property without its form"""
        ws = [w for w in words.lower().split() if w not in ADJ] or [words.lower().split()[-1]]
        n = SAME.get(ws[-1], ws[-1])
        if self.d.has(n, 'property'):
            return 'xtalk', 'property', n
        if self.d.has(n, 'function') and not setting:
            return 'xtalk', 'function', n
        if self.d.has(n, 'keyword', 'object', 'message', 'constant'):
            return 'xtalk', 'property', n
        return 'custom', 'property', n

    # ---- one script
    def script(self, text, f, use):
        tree = parse_script(text)
        own = {k.lower() for k in tree}
        use.scripts += 1
        use.lines += text.count('\n') + 1
        use.handlers += sum(isinstance(v, tuple) for v in tree.values())
        use.bad += ['%s, %s' % (f, e) for e in tree.get('#errors') or []]          # a handler the reader could not read
        A = lambda b, k, n, c=1: use.add(b, k, n, f, c)                        # noqa: E731

        def called(name, kind):
            b, k = self.called(name, kind, own)
            n = name.lower()
            if b == 'engine' and n.startswith('vibe.orig.'):
                n = n[10:]
            A(b, k, SAME.get(n, n) if b == 'xtalk' else n)

        def message_text(e):
            """send "frame" to me / dispatch "Game.OnUpdate": the name inside the quotes is a call too"""
            if isinstance(e, tuple) and e and e[0] == 'str':
                w = e[1].split()
                if w and re.match(r'^[A-Za-z_][\w.]*$', w[0]):
                    b, k = self.called(w[0], 'command', own)
                    if b != 'xtalk':
                        A(b if b != 'unknown' else 'message', k if b != 'unknown' else 'sent by name', w[0].lower())
                    elif self.d.has(w[0], 'message'):
                        A('xtalk', 'message', w[0].lower())

        def walk(x):
            if isinstance(x, list):
                for y in x:
                    walk(y)
                return
            if not isinstance(x, tuple) or not x:
                return
            t = x[0]
            if not isinstance(t, str):
                for y in x:
                    walk(y)
                return
            if t in ('str', 'num', 'w', 'local', 'global'):
                if t in ('local', 'global'):
                    A('xtalk', 'declaration', t)
                    if t == 'local':
                        walk(x[2])
                return
            if t == 'var':
                if str(x[1]).lower() in ('me', 'it'):
                    A('xtalk', 'keyword', x[1].lower())
                return
            if t == 'const':
                A('xtalk', 'constant', SAME.get(x[1].lower(), x[1].lower()))
            elif t == 'constant':
                A('xtalk', 'declaration', 'constant')
            elif t == 'put' or t == 'print':
                A('xtalk', 'command', 'put')
            elif t == 'arith':
                A('xtalk', 'command', x[1])
                walk(x[2:])
                return
            elif t == 'cmd':
                called(x[1], 'command')
                if x[1].lower() in ('send', 'dispatch'):
                    for part in x[2][:1]:
                        if part[0] == 'e':
                            message_text(part[1])
                for part in x[2]:
                    walk(part[1] if part[0] == 'e' else ())
                return
            elif t == 'call':
                called(x[1].replace('the number of elements', 'elements') if ' ' in x[1] else x[1], 'function')
                walk(x[2])
                return
            elif t in ('setprop', 'propof', 'prop', 'propkey'):
                b, k, n = self.prop(x[1], own, t == 'setprop')
                A(b, k, n)
                if t == 'setprop':
                    A('xtalk', 'command', 'set')
                walk(x[2:])
                return
            elif t in ('if', 'switch', 'try', 'repeat'):
                A('xtalk', 'control', {'repeat': 'repeat ' + str(x[1])}.get(t, t) if t == 'repeat' else t)
            elif t in ('exit', 'next', 'break', 'pass', 'throw', 'return'):
                A('xtalk', 'control', t)
                if t in ('exit', 'pass'):
                    return
            elif t in ('replace', 'delete', 'create', 'sort'):
                A('xtalk', 'command', t)
                if t == 'create':
                    A('xtalk', 'object', SAME.get(x[1].lower(), x[1].lower()))
                    walk(x[2:])
                    return
                if t == 'sort':
                    walk(x[2:])
                    return
            elif t == 'dialog':
                A('xtalk', 'command', x[1])
                walk(x[4:])
                return
            elif t == 'bin' or t == 'un':
                A('xtalk', 'operator', x[1] if t == 'bin' else {'-': 'minus sign'}.get(x[1], x[1]))
                walk(x[2:])
                return
            elif t == 'isa':
                A('xtalk', 'operator', re.sub(r'^is a (?=[aeiou])', 'is an ', 'is a ' + str(x[2]).lstrip('!')))
                walk(x[1])
                return
            elif t == 'exists':
                A('xtalk', 'operator', 'there is a')
            elif t == 'chunk':
                A('xtalk', 'chunk', x[1])
            elif t == 'count':
                A('xtalk', 'chunk', 'the number of ' + x[1] + 's')
            elif t == 'countobj':
                A('xtalk', 'chunk', 'the number of ' + str(x[1]))
            elif t == 'obj':
                if x[1].lower() in OBJECTS:
                    A('xtalk', 'object', SAME.get(x[1].lower(), x[1].lower()))
                walk(x[2:])
                return
            elif t == 'url':
                A('xtalk', 'keyword', 'url')
            elif t == 'idx':
                walk(x[2])
                return
            for y in x[1:]:
                walk(y)

        for name, h in tree.items():
            if not isinstance(h, tuple):
                continue
            if self.d.has(name, 'message'):
                A('xtalk', 'message', name.lower())
            A('xtalk', 'declaration', str(h[0]))
            walk(h[3])
        return tree


def handler_names(text):
    """name in lower case -> the way it is written"""
    out = {}
    for m in re.finditer(r'(?im)^[ \t]*(?:private[ \t]+)?(?:on|command|function|getprop|setprop)[ \t]+([A-Za-z_][\w.]*)', text):
        out.setdefault(m.group(1).lower(), m.group(1))
    return out


def digest(text):
    return hashlib.sha1(text.replace('\r\n', '\n').encode()).hexdigest()
