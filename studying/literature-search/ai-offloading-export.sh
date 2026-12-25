#!/bin/sh
# Regenerates the hit-list table of the chapter and the raw export (session ai-offloading).
cd "$(dirname "$0")" || exit 1
scholar sessions export ai-offloading -f table --bearing-only --themes --lang en \
  --label ai-offloading:hits --track "generative AI and handed-over thinking" \
  --cited-from ai-offloading.bib -o ai-offloading-full
# Full raw export (about 120 MB), kept in the runs directory; the decided rows alone beside the table.
scholar sessions export ai-offloading -f csv -o ai-offloading-runs/ai-offloading-raw
python3 - <<'PY'
import csv
csv.field_size_limit(10**9)
r=csv.DictReader(open('ai-offloading-runs/ai-offloading-raw.csv'))
w=csv.DictWriter(open('ai-offloading-decided.csv','w'),r.fieldnames); w.writeheader()
n=0
for x in r:
    if x['status'] in('kept','discarded'): w.writerow(x); n+=1
print(n,'decided records')
PY
python3 ai-offloading-runs/themes.py ai-offloading-decided.csv > ai-offloading-runs/theme-counts.txt
gzip -f ai-offloading-runs/ai-offloading-raw.csv
