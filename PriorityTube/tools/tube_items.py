#!/usr/bin/env python3
"""tube_items: the bubbles of the Priority Tube -> ../items.txt (what PriorityTube.oxtstack draws).

    python3 -I tools/tube_items.py           writes items.txt, prints a summary and the unsized bubbles

Bubbles: every open comment of the boards (LIB_LLMIN/LIB_DEV/BOARD_COMMENTS.txt; the last line of an
id wins), every `next:` step of the Project Map's parts (ProjectMap/board.txt; not GOAL or YOU), and
every open line of extra_items.txt (lists that are too long for the map, such as a play test's notes):
  id TAB open|done TAB part TAB title TAB detail      (done = finished, no bubble)
Claude's sizes: claude_sizes.txt, hand-kept, one a line:  id TAB minutes TAB kind TAB why
  kind: utility | fun | fix | plan | big | note
items.txt starts with its stamp line "# tube items rev N | hash | when | claude" (tools/tube_stamp.py), then,
tab separated:  id  source  minutes  kind  score  title  detail  why
  score = Claude's first order (smaller = higher in the tube): minutes, fun x0.75, utility x0.85;
  "bottom of the tube" in its why: 1000 more, so a new one starts at the bottom;
  "very bottom of the tube, place N" in its why: 9000 + N, under all the others, in that order;
  "TOP GOAL n" (or n.m, to slot one between) in its why: -1000 + n, so the owner's top goals start at the top, in order (22 Dec 2026);
  an unsized bubble scores 99999 (it sinks to the bottom until Claude sizes it).
"""
import hashlib, os, re, sys
from datetime import datetime

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tube_stamp  # noqa: E402  the stamp line (rev | hash | when | who), shared with the Tube app

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))         # LIB_DEV/PriorityTube
LIB_DEV = os.path.dirname(HERE)
PROJECTS = os.path.dirname(LIB_DEV)
COMMENTS = os.path.join(PROJECTS, "LIB_LLMIN", "LIB_DEV", "BOARD_COMMENTS.txt")
BOARD = os.path.join(LIB_DEV, "ProjectMap", "board.txt")
SIZES = os.path.join(HERE, "claude_sizes.txt")
EXTRA = os.path.join(HERE, "extra_items.txt")
OUT = os.path.join(HERE, "items.txt")
REMOVED = os.path.join(PROJECTS, "LIB_LLMIN", "LIB_DEV", "TUBE_REMOVED.txt")  # the owner took these off the tube
FACTOR = {"fun": 0.75, "utility": 0.85}
SKIP_PARTS = ("GOAL", "YOU")


def clean(s):
    return " ".join(str(s).replace("\t", " ").split())


def comments():
    last = {}
    if os.path.exists(COMMENTS):
        for l in open(COMMENTS, encoding="utf-8", errors="ignore"):
            if l.startswith("#"):
                continue
            b = l.rstrip("\n").split("\t")
            if len(b) >= 8:
                last[b[0]] = b
    out = []
    for cid, b in last.items():
        if b[5] != "open":
            continue
        text = b[7].replace("\\n", " / ").strip(" /")
        out.append([cid, f"comment on {b[2]}", clean(text)[:120] or "(empty)",
                    clean(f"{b[1]} on {b[4]}: " + b[7].replace("\\n", " / "))])
    return out


def next_steps():
    out, part = [], None
    for l in open(BOARD, encoding="utf-8"):
        if l.startswith("=="):
            part = l[2:].split("|")[0].strip()
        elif l.startswith("next:") and part not in SKIP_PARTS:
            text = l[5:].strip()
            nid = "n-" + hashlib.sha1(f"{part}|{text}".encode()).hexdigest()[:8]
            out.append([nid, f"next step of {part}", clean(text), f"Project Map, {part}: {clean(text)}"])
    return out


def extra_items():
    out = []
    if os.path.exists(EXTRA):
        for l in open(EXTRA, encoding="utf-8"):
            if l.startswith("#") or not l.strip():
                continue
            b = l.rstrip("\n").split("\t")
            if len(b) >= 4 and b[1] == "open":
                out.append([b[0], f"{'play test' if b[0].startswith('p1-') else 'next step of'}, {b[2]}".replace("next step of, ", "next step of "),
                            clean(b[3]), clean(b[4] if len(b) > 4 else b[3])])
    return out


def sizes():
    s = {}
    if os.path.exists(SIZES):
        for l in open(SIZES, encoding="utf-8"):
            if l.startswith("#") or not l.strip():
                continue
            b = l.rstrip("\n").split("\t")
            if len(b) >= 3:
                s[b[0]] = (b[1], b[2], b[3] if len(b) > 3 else "")
    return s


def removed():
    """ids the owner took off the tube (Delete in the tube): kept in items.txt so U can bring them back,
    but never listed as work or as unsized"""
    if not os.path.exists(REMOVED):
        return set()
    with open(REMOVED, encoding="utf-8") as f:
        return {ln.split("\t")[1] for ln in f if ln.strip() and not ln.startswith("#") and "\t" in ln}


def main():
    sz = sizes()
    gone = removed()
    rows, unsized = [], []
    for iid, source, title, detail in comments() + next_steps() + extra_items():
        if iid in sz:
            minutes, kind, why = sz[iid]
            score = round(float(minutes) * FACTOR.get(kind, 1.0), 1)
            low = re.search(r"very bottom of the tube, place (\d+)", why)   # below all the others, in this order
            if low:
                score = 9000 + int(low.group(1))
            elif "bottom of the tube" in why:       # the owner's word: a new one starts at the bottom, whatever its size
                score += 1000
            top = re.search(r"TOP GOAL (\d+(?:\.\d+)?)", why)  # the owner's top goals (22 Dec): above everything, in their own order
            if top:
                score = -1000 + float(top.group(1))
        else:
            minutes, kind, why, score = "?", "unsized", "Claude has not sized it yet", 99999
            if iid not in gone:
                unsized.append(f"{iid}\t\t\t# {source}: {title}")
        rows.append([iid, source, minutes, kind, score, title, detail, clean(why)])
    rows.sort(key=lambda r: (r[4], r[5].lower()))
    data = "".join("\t".join(str(c) for c in r) + "\n" for r in rows)
    old = tube_stamp.stamp_of(tube_stamp.read(OUT))
    h = tube_stamp.tube_hash(data)
    if old["hash"] == h:
        stamp = "# tube items rev %d | %s | %s | %s\n" % (old["rev"], h, old["when"], old["who"])   # nothing changed
    else:
        stamp = "# tube items rev %d | %s | %s | claude\n" % (tube_stamp.next_rev(), h,
                                                              datetime.now().strftime("%Y-%m-%d %H:%M"))
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        f.write(stamp + data)
    print(stamp.strip())
    print(f"{OUT}: {len(rows) - len(gone & {r[0] for r in rows})} bubbles, {len(unsized)} not sized by Claude yet, "
          f"{len(gone)} removed by the owner")
    for u in unsized:
        print("  unsized:", u)
    return 0


if __name__ == "__main__":
    if any(a in ("-h", "--help") for a in sys.argv[1:]):
        print(__doc__)
        sys.exit(0)
    sys.exit(main())
