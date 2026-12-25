#!/bin/bash
# Queries of the review "Do students who use generative AI hand over
# thinking to it, rely on it without checking, or put in less effort, and
# what reduces this?"  Session: ai-offloading (21 Dec 2026).  Run through
# the KTH tunnel (SCHOLAR_PROXY=socks5h://127.0.0.1:1081).  Every query goes
# to the same providers, unlimited (-l 0), years 2022- (which keeps early
# access dated 2027), --in title-abstract (OpenAlex and Scopus; WoS TS=
# already is; s2, ieee and arxiv ignore it).  DBLP is not queried (anti-bot
# page, HTTP 202 text/html, 2026-12-21).
# Usage: ai-offloading-queries.sh OUTDIR [LABEL ...]
#        ai-offloading-queries.sh --print [LABEL ...]
#        PROVS='-p arxiv' ... runs one provider at a time.
#
# The words were taken from seven plain-language questions put to
# openalex-semantic first (ai-offloading-runs/wording/).

# AI: the tool.
AI='("generative AI" OR "generative artificial intelligence" OR GenAI OR "large language model" OR "large language models" OR LLM OR LLMs OR ChatGPT OR "GPT-4" OR chatbot OR chatbots OR "AI assistance" OR "AI assistant" OR "AI assistants" OR "AI tutor" OR "AI tutors" OR "AI tools" OR "AI use" OR Copilot)'
# STUD: who learns.
STUD='(student OR students OR learner OR learners OR pupils OR undergraduates OR novices)'
# OFF: handing thinking over.
OFF='("cognitive offloading" OR offloading OR offload OR "cognitive outsourcing" OR "outsourcing thinking" OR outsource OR outsourcing OR "metacognitive laziness" OR "cognitive debt" OR "cognitive surrender" OR deskilling OR "skill atrophy" OR "cognitive atrophy")'
# REL: relying without checking.
REL='(overreliance OR "over-reliance" OR "automation bias" OR "appropriate reliance" OR overtrust OR "blind trust" OR uncritical OR uncritically OR overdependence OR "over-dependence" OR "AI dependence" OR "AI dependency" OR complacency OR reliance)'
# EFF: effort put in.
EFF='("cognitive effort" OR "mental effort" OR effort OR "cognitive engagement" OR "time on task" OR passive OR passively OR shortcut OR shortcuts OR crutch OR "productive struggle")'
# CONF: judging one's own understanding.
CONF='(overconfidence OR overconfident OR overestimate OR overestimated OR overestimation OR "illusion of competence" OR "illusion of learning" OR "illusion of understanding" OR "illusion of knowledge" OR "illusion of explanatory depth" OR "metacognitive accuracy" OR "metacognitive calibration" OR "metacognitive monitoring" OR "judgments of learning" OR "judgements of learning" OR "perceived learning" OR miscalibration OR miscalibrated)'
HUM='(student OR students OR learner OR learners OR participants OR users OR people)'
# UNA: outcomes without the tool (no direction).
UNA='("knowledge retention" OR "delayed test" OR "delayed post-test" OR "delayed posttest" OR "retention test" OR unassisted OR unaided OR "without AI" OR "without assistance" OR "transfer test" OR "closed-book" OR "learning gains" OR "skill formation" OR "skill acquisition" OR "skill development")'
# MIT: designs and instructions that might reduce it.
MIT='(guardrail OR guardrails OR hint OR hints OR Socratic OR "cognitive forcing" OR friction OR "productive failure" OR "attempt first" OR "think first" OR "self-explanation" OR "self-explain" OR "self-generation" OR "before AI" OR "before using" OR "metacognitive prompts" OR "metacognitive support" OR "metacognitive scaffolding" OR "reflection prompts")'
# INT: ways of changing reliance, any population.
INT='("cognitive forcing" OR friction OR intervention OR interventions OR explanations OR warning OR warnings OR disclaimer OR disclaimers OR "uncertainty expression" OR training OR nudge OR nudges OR mitigate OR mitigating OR mitigation)'
# BEN: benefit, no harm, sensible use (direction words; beside the bare queries).
BEN='(beneficial OR benefits OR "free up" OR frees OR freed OR freeing OR strategic OR strategically OR complementary OR "no evidence" OR "no significant" OR "did not reduce" OR "not harmful" OR "not all")'
REV='("meta-analysis" OR "meta-analytic" OR "systematic review" OR "scoping review" OR "literature review")'
CORE='("cognitive offloading" OR "cognitive outsourcing" OR "metacognitive laziness" OR "cognitive debt" OR deskilling OR overreliance OR "over-reliance" OR "automation bias" OR "AI dependence" OR "AI dependency" OR reliance)'

# Repair after the check by meaning (2026-12-21, ai-offloading-runs/check1):
# the AI group lacked the bare "AI", so studies that write "AI assistance
# reduces", "AI advice" or "AI-supported" were missed (known studies Trattner,
# Marcoccia), and no group had the words for checking output.
AIB='(AI OR "artificial intelligence")'
MEC='("cognitive offloading" OR "cognitive outsourcing" OR deskilling OR overreliance OR "over-reliance" OR "automation bias" OR crutch OR "cognitive effort" OR "mental effort" OR overconfidence OR overconfident OR overestimate OR "AI advice" OR "cognitive engagement")'
WHO='(student OR students OR learners OR participants OR experiment OR randomized OR randomised)'
VER='(verify OR verifying OR verification OR "fact-check" OR "fact-checking" OR "critical evaluation" OR "critically evaluate" OR scrutinise OR scrutinize OR "error detection")'

declare -A Q
# The bare queries (subject only, no finding): S1-S4.
Q[S1]="$AI AND $OFF AND (cognitive OR cognition OR thinking OR learning OR skills)"
Q[S2]="$AI AND $STUD AND $REL"
Q[S3]="$AI AND $STUD AND $EFF"
Q[S4]="$AI AND $HUM AND $CONF"
Q[C1]="$AI AND $OFF AND $BEN"
Q[C2]="$AI AND $REL AND $BEN"
Q[C3]="$AI AND $STUD AND $UNA"
Q[M1]="$AI AND $STUD AND $MIT"
Q[M2]="$AI AND $REL AND $INT"
Q[R1]="$AI AND $CORE AND $REV"
# Repair queries.
Q[S5]="$AIB AND $MEC AND $WHO"
Q[C4]="$AIB AND $UNA AND $WHO"
Q[S6]="$AI AND $STUD AND $VER"
ORDER="S1 S2 S3 S4 C1 C2 C3 M1 M2 R1 S5 C4 S6"

if [ "$1" = "--print" ]; then
  shift
  for l in ${@:-$ORDER}; do echo "$l: ${Q[$l]}"; echo; done
  exit 0
fi
OUT="$1"; shift
mkdir -p "$OUT"
if [ -n "$TOTALS" ]; then LIM=(-l 1); else LIM=(-l 0 -n "${SESSION:-ai-offloading}"); fi
PROVS=${PROVS:--p openalex -p s2 -p scopus -p wos -p ieee -p arxiv}
for l in ${@:-$ORDER}; do
  echo "=== $l $(date -u +%FT%TZ) $PROVS"
  # shellcheck disable=SC2086
  scholar search "${Q[$l]}" "${LIM[@]}" \
    -y "${YEARS:-2022-}" --in title-abstract $PROVS -f csv 2> "$OUT/$l.err" | grep -aE '^# ' > "$OUT/$l.head"
  echo "    $(grep -m1 '^# Results' "$OUT/$l.head") | $(grep -m1 '^# Total\|^# Search' "$OUT/$l.head")"
done
