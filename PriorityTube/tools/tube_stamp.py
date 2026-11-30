#!/usr/bin/env python3
"""tube_stamp: the Priority Tube's stamp, so the owner and Claude know they see the same tube.

    python3 -I tools/tube_stamp.py          the stamp of the order, and whether everything agrees

Every write of LIB_LLMIN/LIB_DEV/PRIORITY_ORDER.txt by the Tube app (every move, removal, reload) starts with
    # tube rev N | hash | YYYY-MM-DD HH:MM | who          who: owner, claude (files changed), start
and tube_items.py starts items.txt with
    # tube items rev N | hash | YYYY-MM-DD HH:MM | claude
The rev is one counter for both files: each write takes the larger rev of the two, plus one, and only when the
lines really changed. The hash: the first 8 hex digits of the SHA-1 of the file's lines after its "#" lines,
each line ending in a newline, UTF-8 (the app's ptHash makes the same).
Read it back as "rev 43 · 3f9c2d1a": the same words on both sides = the same tube.
"""
import hashlib
import os
import sys

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))          # LIB_DEV/PriorityTube
PROJECTS = os.path.dirname(os.path.dirname(HERE))
ORDER = os.path.join(PROJECTS, "LIB_LLMIN", "LIB_DEV", "PRIORITY_ORDER.txt")
ITEMS = os.path.join(HERE, "items.txt")


def data_lines(text):
    """the lines that are not "#" lines, each ending in a newline"""
    return "".join(l + "\n" for l in text.split("\n") if l and not l.startswith("#"))


def tube_hash(data):
    return hashlib.sha1(data.encode("utf-8")).hexdigest()[:8]


def read(path):
    try:
        return open(path, encoding="utf-8").read().replace("\r", "")
    except OSError:
        return ""


def stamp_of(text):
    """{"rev": int, "hash": str, "when": str, "who": str} from a file's first line (rev 0: no stamp)"""
    first = text.split("\n", 1)[0]
    out = {"rev": 0, "hash": "", "when": "", "who": ""}
    if not (first.startswith("# tube rev ") or first.startswith("# tube items rev ")):
        return out
    parts = [p.strip() for p in first.split("|")]
    try:
        out["rev"] = int(parts[0].split()[-1])
    except ValueError:
        pass
    if len(parts) > 1:
        out["hash"] = parts[1]
    if len(parts) > 2:
        out["when"] = parts[2]
    if len(parts) > 3:
        out["who"] = parts[3]
    return out


def next_rev():
    return max(stamp_of(read(ORDER))["rev"], stamp_of(read(ITEMS))["rev"]) + 1


def order_stamp():
    """the order's stamp as words, e.g. "rev 43 · 3f9c2d1a" (empty: no stamp yet)"""
    s = stamp_of(read(ORDER))
    return "rev %d · %s" % (s["rev"], s["hash"]) if s["rev"] else ""


def main():
    order, items = read(ORDER), read(ITEMS)
    so, si = stamp_of(order), stamp_of(items)
    if not so["rev"]:
        print("PRIORITY_ORDER.txt has no stamp yet: the Tube app writes one at its next start or move.")
    else:
        print("Tube: rev %d · %s  (%s, by %s)" % (so["rev"], so["hash"], so["when"], so["who"]))
        if tube_hash(data_lines(order)) != so["hash"]:
            print("  WARNING: the order's lines do not match its hash: someone edited PRIORITY_ORDER.txt by hand.")
    if si["rev"]:
        print("items.txt: rev %d · %s  (%s, by %s)" % (si["rev"], si["hash"], si["when"], si["who"]))
        if tube_hash(data_lines(items)) != si["hash"]:
            print("  WARNING: items.txt's lines do not match its hash: edited by hand?")
        if si["rev"] > so["rev"]:
            print("  The Tube app has not caught up with items.txt yet (it reloads within 2 seconds while it runs;"
                  " if it is closed, it will at its next start).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
