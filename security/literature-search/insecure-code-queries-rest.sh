#!/bin/bash
# insecure-code: the searches that failed on 27 November 2026 and were still
# missing on 24 December: IEEE Xplore S7 S8 S9 C4 C5 C6 C7 C8 C9 (daily quota
# spent) and Semantic Scholar S1 S2 S3 S9 (rate limited). Replaces
# insecure-code-queries-ieee.sh, which was never run. No year limit, as before.
# The queries are read, unchanged, from insecure-code-queries.md. A search
# that fails is tried again at most twice, after 5 minutes.
# Usage: insecure-code-queries-rest.sh OUTDIR [PROVIDER:LABEL ...]
cd "$(dirname "$0")" || exit 1
OUT="$1"; shift; mkdir -p "$OUT"
export SCHOLAR_PROXY=${SCHOLAR_PROXY:-socks5h://127.0.0.1:1081}
[ $# -gt 0 ] || set -- ieee:{S7,S8,C7,C8,C5,C6,C9,S9,C4} s2:{S3,S2,S1,S9}
for c in "$@"; do
  p=${c%%:*}; l=${c##*:}
  q="$(python3 -I - "$l" <<'P'
import re,sys
t=open('insecure-code-queries.md',encoding='utf8').read()
print(' '.join(re.search(r'\*\*'+sys.argv[1]+r'\*\*: `(.*?)`',t,re.S)[1].split()))
P
)"
  [ -n "$q" ] || { echo "no query $l" >&2; exit 1; }
  for try in 1 2 3; do
    echo "=== $p $l try $try $(date -u +%FT%TZ)" >&2
    scholar search "$q" -n insecure-code -l 0 -p "$p" --in title-abstract -f csv > "$OUT/$p-$l.csv" 2> "$OUT/$p-$l.err"
    echo "    exit $? $(grep -E '^# (Results|Total)' "$OUT/$p-$l.csv" | tr '\n' ' ') $(tail -c 300 "$OUT/$p-$l.err" | tr '\n' ' ')" >&2
    grep -qE '^# Results: [0-9]+$' "$OUT/$p-$l.csv" && ! grep -qi 'incomplete' "$OUT/$p-$l.err" && break
    [ $try = 3 ] || sleep 300
  done
done
echo "ALL DONE $(date -u +%FT%TZ)" >&2
