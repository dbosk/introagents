#!/bin/bash
# Regenerates the hit-list table and the raw CSV export of session ai-practice.
cd "$(dirname "$0")" || exit 1
scholar sessions export ai-practice -f table --bearing-only --lang en \
  --cited-from ai-practice.bib \
  --theme "unaided-retention=Tested without the AI or after a delay" \
  --theme "setup-dependence=How the AI is set up" \
  --theme "tutor-design=Tutor design" \
  --theme "agent-personality=Tutor design" \
  --theme "pedagogical-agent-moderators=Tutor design" \
  --theme "agent-design-learning=Tutor design" \
  --theme "learner-choice=What the learner does" \
  --theme "over-reliance=Over-reliance" \
  --theme "learner-prior-skill=Who gains" \
  --theme "belief-vs-performance=Belief and result" \
  --theme "computing-programming=Computing and programming" \
  --theme "computational-thinking=Computing and programming" \
  --theme "tool-comparison=Compared with other help" \
  --theme "assisted-performance=Compared with other help" \
  --theme "course-dependence=Course, cohort or duration" \
  --theme "cognitive-skills-review=Thinking skills" \
  --theme "review-of-interventions=Review or meta-analysis" \
  --theme "dataset-record=Data deposit" \
  --theme "computable-data=Data deposit" \
  --label ai-practice:hits-table --track "practising with generative AI" \
  --truncate-reasons -o ai-practice-full
scholar sessions export ai-practice -f csv -o ai-practice
# The decided rows alone (the full export is about 93 MB).
python3 - <<'PY'
import csv
csv.field_size_limit(10**9)
r=csv.DictReader(open('ai-practice.csv'))
w=csv.DictWriter(open('ai-practice-decided.csv','w'),r.fieldnames); w.writeheader()
w.writerows(x for x in r if x['status']!='pending')
PY
