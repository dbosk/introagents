#!/bin/bash
# arXiv answers long Boolean queries with 0 or HTTP 500 (M2, R1: 0; C2: 500;
# shown false on 2026-12-21 by narrower queries that returned 76 and 7).
# These parts partition the OR-groups of the same queries, so that their
# union is the query: AI = A1+A2, REL = R1a+R1b, INT = I1+I2, BEN = B1+B2.
# Usage: ai-offloading-arxiv-parts.sh OUT LABEL...   (SESSION= for a test session)
A1='("generative AI" OR "generative artificial intelligence" OR GenAI OR "large language model" OR "large language models" OR LLM OR LLMs OR ChatGPT OR "GPT-4")'
A2='(chatbot OR chatbots OR "AI assistance" OR "AI assistant" OR "AI assistants" OR "AI tutor" OR "AI tutors" OR "AI tools" OR "AI use" OR Copilot)'
Ra='(overreliance OR "over-reliance" OR "automation bias" OR "appropriate reliance" OR overtrust OR "blind trust" OR uncritical OR uncritically)'
Rb='(overdependence OR "over-dependence" OR "AI dependence" OR "AI dependency" OR complacency OR reliance)'
I1='("cognitive forcing" OR friction OR intervention OR interventions OR explanations OR warning OR warnings OR disclaimer)'
I2='(disclaimers OR "uncertainty expression" OR training OR nudge OR nudges OR mitigate OR mitigating OR mitigation)'
B1='(beneficial OR benefits OR "free up" OR frees OR freed OR freeing OR strategic OR strategically)'
B2='(complementary OR "no evidence" OR "no significant" OR "did not reduce" OR "not harmful" OR "not all")'
C1='("cognitive offloading" OR "cognitive outsourcing" OR "metacognitive laziness" OR "cognitive debt" OR deskilling OR overreliance OR "over-reliance" OR "automation bias" OR "AI dependence" OR "AI dependency" OR reliance)'
V='("meta-analysis" OR "meta-analytic" OR "systematic review" OR "scoping review" OR "literature review")'
S='(student OR students OR learner OR learners OR pupils OR undergraduates OR novices)'
OUT=$1; shift; mkdir -p "$OUT"
run() { # label query
  scholar search "$2" -l 0 -n "${SESSION:-ai-offloading}" -y 2022- --in title-abstract -p arxiv -f csv 2>"$OUT/$1.err" | grep -aE '^# (Results|Search)' | tr '\n' '|' | cut -c1-160 | sed "s/^/$1: /"; echo; sleep 4; }
for l in "$@"; do case $l in
  M2) for a in A1 A2; do for r in Ra Rb; do for i in I1 I2; do run "M2-$a-$r-$i" "${!a} AND ${!r} AND ${!i}"; done; done; done;;
  C2) for a in A1 A2; do for r in Ra Rb; do for i in B1 B2; do run "C2-$a-$r-$i" "${!a} AND ${!r} AND ${!i}"; done; done; done;;
  R1) for a in A1 A2; do run "R1-$a" "${!a} AND $C1 AND $V"; done;;
  S2) for a in A1 A2; do for r in Ra Rb; do run "S2-$a-$r" "${!a} AND $S AND ${!r}"; done; done;;
esac; done
