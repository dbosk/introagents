#!/bin/bash
# insecure-code: the nine searches that arXiv had refused on 27 November 2026,
# sent again on 23 December with a scholar that tells a refusal from an answer
# of 0 and reads long queries in smaller pages (c2782fd, scholar #921, #928,
# #931). S5 S9 C1 C3 C4 C6 C8 C9 had failed; C5 had
# been recorded as 0, which was false. arXiv only; no year limit, as before.
# The queries are read, unchanged, from insecure-code-queries.md.
# Usage: insecure-code-queries-arxiv.sh OUTDIR [LABEL ...]
cd "$(dirname "$0")" || exit 1
OUT="$1"; shift; mkdir -p "$OUT"
for l in ${@:-C1 C3 C8 C5 C6 S5 C4 C9 S9}; do
  q="$(python3 - "$l" <<'P'
import re,sys
t=open('insecure-code-queries.md',encoding='utf8').read()
print(' '.join(re.search(r'\*\*'+sys.argv[1]+r'\*\*: `(.*?)`',t,re.S)[1].split()))
P
)"
  echo "=== $l $(date -u +%FT%TZ)" >&2
  scholar search "$q" -n insecure-code -l 0 -p arxiv --in title-abstract -f csv > "$OUT/$l.csv" 2> "$OUT/$l.err"
  echo "    exit $? $(grep -E '^# (Results|Total)' "$OUT/$l.csv" | tr '\n' ' ')" >&2
done
