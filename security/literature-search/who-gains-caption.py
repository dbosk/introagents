"""Rewrite the caption of the exported who-gains hit list so that it says
what was screened and what was only counted.  Run after every
`scholar sessions export who-gains -f table ... -o who-gains-full`
(the command is in who-gains-report.md)."""
import re
import sys

path = sys.argv[1]
text = open(path, encoding="utf-8").read()
m = re.search(
    r"\\caption(?:\[\{[^]]*\}\])?\{Records bearing on the claim, ([^(]*)\(([\d,]+) kept "
    r"\(([\d,]+) supporting the claim and ([\d,]+) qualifying or contradicting it\), "
    r"out of ([\d,]+) unique hits; (.*?) are not listed\)\.",
    text,
    flags=re.S,
)
if not m:
    sys.exit("caption pattern not found")
track, kept, sup, qual, uniq, rest = m.groups()
unscreened = re.search(r"([\d,]+) unclassified", rest).group(1)
new = (
    f"\\caption[{{Records bearing on the claim, {track.strip()}}}]"
    f"{{Records bearing on the claim, {track}({kept} kept ({sup} "
    f"supporting the claim and {qual} qualifying or contradicting it), out "
    f"of {uniq} unique hits). All screening was done by AI agents. Screened in the "
    "search of 27 November 2026: the first 100 hits of every "
    "relevance-ordered answer, the works found by a check by meaning and "
    "the named studies (1,694 records), and a seeded random sample of 60 "
    "of the 13,340 other hits of that day, none of which bore on the "
    "claim. Screened in the search of 1--2 December 2026: 454 records "
    "(those with a place among the first 100 of a whole answer to one of "
    "the two subject-only queries, the works found by the check by "
    "meaning, and the named studies); of the 2,344 records whose only "
    "such place is in an answer split by year, a seeded sample of 300 by "
    "agents and the others by a language model, whose keeps an agent "
    "read; and a seeded sample of 60 of the 86,997 other hits. Fifty of "
    "the rows are kept only until their full text has been read: the "
    "abstract does not say whether the study compares skill levels. The "
    "remaining "
    f"{unscreened} unique hits were only counted: they were neither "
    f"screened nor classified. Not listed: {rest}."
)
text = text[: m.start()] + new + text[m.end():]
note = "% NOTE: caption rewritten by who-gains-caption.py"
if note not in text:
    text = (
        note + " to state what was\n"
        "% screened and what was only counted; run it again after a re-export.\n"
        + text
    )
open(path, "w", encoding="utf-8").write(text)
print("caption rewritten:", unscreened, "unscreened")
