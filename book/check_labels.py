#!/usr/bin/env python3
"""Fail when two decks bound into the book define the same label.

Every deck builds standalone, where its labels only have to be unique within
the deck.  The book puts all decks into one document, so a label defined in
two decks makes every `\\cref` to it resolve to whichever definition LaTeX
saw last.  LaTeX only warns about that, so this script turns it into a build
failure, and says which decks collide.

It scans the sources of each deck that book-body.tex binds for

- `\\label{...}` and `\\label[type]{...}`;
- the label argument of memoir's side captions,
  `\\begin{sidecaption}[<toc>]{<caption>}[<label>]`;
- the names of `restatable` environments, which define a macro each
  (`\\begin{restatable}{lo}{SecLOCheck}` defines `\\SecLOCheck`);
- noweb's chunk labels in the woven files (`NW<prefix>-...`), which
  collide when two decks are woven under the same file name.

Usage: check_labels.py [book-body.tex]
"""

import re
import sys
from collections import defaultdict

from book_decks import decks, strip_comments

LABEL = re.compile(r"\\label(?:\[[^\]]*\])?\{([^}]*)\}")
RESTATABLE = re.compile(r"\\begin\{restatable\}(?:\[[^\]]*\])?\{[^}]*\}\{([^}]*)\}")
NOWEB = re.compile(r"\\sublabel\{([^}]*)\}")
SIDECAPTION = re.compile(r"\\begin\{sidecaption\}\s*(?:\[[^\]]*\])?\s*\{")
# The deck's sources as the book reads them: the woven contents.tex carries
# the deck's own labels and noweb's, and so does security/'s support bot.
SOURCES = ["abstract.tex", "contents.tex", "design.tex",
           "search-appendices.tex", "recordings.tex",
           "literature-search/*.tex", "figs/*.tex",
           "chatbot/chatbot.tex"]


def sidecaption_labels(text):
    """Return the labels given as sidecaption's last optional argument."""
    labels = []
    for m in SIDECAPTION.finditer(text):
        i, depth = m.end(), 1
        while depth and i < len(text):
            depth += (text[i] == "{") - (text[i] == "}")
            i += 1
        label = re.match(r"\s*\[([^\]]*)\]", text[i:])
        if label:
            labels.append(label.group(1))
    return labels


def deck_labels(deck):
    """Return {label: kind} for one deck directory."""
    if not (deck / "contents.tex").exists():
        sys.exit(f"{deck}/contents.tex: not woven yet; "
                 f"run make -C {deck} contents.tex first")
    found = {}
    for path in (p for name in SOURCES for p in deck.glob(name)):
        text = strip_comments(path.read_text(encoding="utf-8"))
        for label in LABEL.findall(text) + sidecaption_labels(text):
            found[label] = "label"
        for label in RESTATABLE.findall(text):
            found["\\" + label] = "restatable"
        for label in NOWEB.findall(text):
            found[label] = "noweb chunk"
    return found


def main():
    bound = decks()
    owners = defaultdict(list)
    kinds = {}
    for name, deck in bound.items():
        for label, kind in deck_labels(deck).items():
            owners[label].append(name)
            kinds[label] = kind
    clashes = {label: where for label, where in owners.items()
               if len(where) > 1}
    for label in sorted(clashes):
        print(f"{kinds[label]} {label}: {', '.join(clashes[label])}")
    print(f"{len(bound)} decks, {len(owners)} labels, "
          f"{len(clashes)} defined in more than one deck")
    return 1 if clashes else 0


if __name__ == "__main__":
    sys.exit(main())
