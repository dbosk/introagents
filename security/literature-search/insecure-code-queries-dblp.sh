#!/bin/bash
# insecure-code: all 18 queries on DBLP, which stopped automated clients on
# 27 November 2026 and answers since scholar c2782fd through its official
# SPARQL service (scholar #94). DBLP searches titles only, in whole words, so
# it adds little to queries that combine three or four concepts. No year limit.
# The queries are read, unchanged, from insecure-code-queries.md.
# Usage: insecure-code-queries-dblp.sh OUTDIR [LABEL ...]
cd "$(dirname "$0")" || exit 1
OUT="$1"; shift; mkdir -p "$OUT"
for l in ${@:-S1 S2 S3 S4 S5 S6 S7 S8 S9 C1 C2 C3 C4 C5 C6 C7 C8 C9}; do
  q="$(python3 - "$l" <<'P'
import re,sys
t=open('insecure-code-queries.md',encoding='utf8').read()
print(' '.join(re.search(r'\*\*'+sys.argv[1]+r'\*\*: `(.*?)`',t,re.S)[1].split()))
P
)"
  echo "=== $l $(date -u +%FT%TZ)" >&2
  scholar search "$q" -n insecure-code -l 0 -p dblp --in title-abstract -f csv > "$OUT/$l.csv" 2> "$OUT/$l.err"
  echo "    exit $? $(grep -E '^# (Results|Total)' "$OUT/$l.csv" | tr '\n' ' ')" >&2
done
