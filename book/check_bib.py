#!/usr/bin/env python3
"""Fail when two bibliography files of the book define a key differently.

The book reads every deck's bibliography files, and biber keeps the first
entry of a key and skips the others.  So a key must mean the same in every
file, or a chapter cites another deck's version of the source.  This
script finds the files as the decks do, from the \\addbibresource lines of
each deck's preamble.tex, compares the entries field by field (whitespace
aside, provenance comments ignored) and lists every key whose entries
differ, with the files and the fields.  Make the entries identical at the
source: the fuller, verified entry wins.

Usage: check_bib.py [book-body.tex]
"""

import re
import sys

from book_decks import decks, strip_comments

RESOURCE = re.compile(r"\\addbibresource\{([^}]*)\}")


def bib_files(deck):
    """Return the bibliography files that a deck's preamble names."""
    preamble = (deck / "preamble.tex").read_text(encoding="utf-8")
    return [deck / name for name in RESOURCE.findall(strip_comments(preamble))]


def braced(text, i):
    """Return the index just after the brace group that opens at text[i]."""
    depth = 1
    i += 1
    while depth:
        depth += (text[i] == "{") - (text[i] == "}")
        i += 1
    return i


def fields(body):
    """Return {field: normalised value} of an entry's body."""
    out, j = {}, 0
    for m in re.finditer(r"(\w+)\s*=\s*", body):
        if m.start() < j:
            continue
        k = m.end()
        if body[k] == "{":
            end = braced(body, k)
            value = body[k + 1:end - 1]
        else:
            end = body.find(",", k)
            end = len(body) if end < 0 else end
            value = body[k:end]
        j = end
        out[m.group(1).lower()] = re.sub(r"\s+", " ", value).strip()
    return out


def entries(path):
    """Return {key: (type, fields)} of a bib file."""
    text = re.sub(r"(?m)^\s*%.*$", "", path.read_text(encoding="utf-8"))
    out = {}
    for m in re.finditer(r"@(\w+)\s*\{\s*([^,\s]+)\s*,", text):
        end = braced(text, text.index("{", m.start()))
        out[m.group(2)] = (m.group(1).lower(), fields(text[m.end():end - 1]))
    return out


def main():
    bibs = {f"{name}/{path.relative_to(deck)}": entries(path)
            for name, deck in decks().items() for path in bib_files(deck)}
    keys = set().union(*bibs.values())
    differing = 0
    for key in sorted(keys):
        have = [b for b in bibs if key in bibs[b]]
        if len({repr(bibs[b][key]) for b in have}) < 2:
            continue
        differing += 1
        print(f"{key}: differs between {', '.join(have)}")
        names = sorted(set().union(*(bibs[b][key][1] for b in have)))
        for name in names:
            values = {b: bibs[b][key][1].get(name) for b in have}
            if len(set(values.values())) > 1:
                print(f"  {name}: " + "; ".join(
                    f"{b}: {v}" for b, v in values.items()))
    print(f"{len(bibs)} bibliography files, {len(keys)} keys, "
          f"{differing} defined differently")
    return 1 if differing else 0


if __name__ == "__main__":
    sys.exit(main())
