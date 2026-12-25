"""The decks that book-body.tex binds, for check_labels.py and check_bib.py.

A deck is a `\\deck{<directory>}{<title>}` line, or one with the optional
argument, whose value holds no `]`.  The directory is relative to the
repository's root, the parent of the book's directory.
"""

import pathlib
import re
import sys

DECK = re.compile(r"^\s*\\deck(?:\[[^\]]*\])?\{([^}]*)\}", re.MULTILINE)


def strip_comments(text):
    """Drop TeX comments, so that a commented-out line does not count."""
    return re.sub(r"(?<!\\)%.*", "", text)


def decks():
    """Return {name: directory} for the book named on the command line."""
    body = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else "book-body.tex")
    names = DECK.findall(strip_comments(body.read_text(encoding="utf-8")))
    if not names:
        sys.exit(f"{body}: no \\deck lines found")
    return {name: body.parent / ".." / name for name in names}
