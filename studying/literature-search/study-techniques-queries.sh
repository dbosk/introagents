#!/bin/bash
# Queries of the review "Which ways of studying lead to learning that lasts,
# and how strong is the evidence for each?"  Session: study-techniques.
# Every query goes to the same providers, unlimited (-l 0), any year, title and
# abstract (--in title-abstract: OpenAlex and Scopus; WoS TS= already; s2,
# ieee and arxiv ignore it and search title/abstract/keywords themselves).
# DBLP is not queried (anti-bot page, HTTP 202 text/html, 2026-12-21).
# Usage: study-techniques-queries.sh OUTDIR [LABEL ...]
#        study-techniques-queries.sh --print [LABEL ...]
# S1 and M2 exceed OpenAlex's paging cap of 10,000: there run by year halves,
#   YEARS=-2016 and YEARS=2017- with PROVS='-p openalex'.
#        TOTALS=1 ... (-l 1, no session: totals only)
# The wordings come from the passages read in study-techniques-runs/words/.

# TEST: retrieval practice in the wordings authors use
TEST='("testing effect" OR "test-enhanced learning" OR "test enhanced learning" OR "retrieval practice" OR "retrieval-based learning" OR "practice testing" OR "practice tests" OR "self-testing" OR "repeated testing" OR "practice quizzes" OR "learning from tests")'
# SPACE: distributed practice
SPACE='("spacing effect" OR "distributed practice" OR "spaced practice" OR "spaced learning" OR "spaced repetition" OR "spaced retrieval" OR "massed practice" OR "distributed learning sessions" OR "successive relearning" OR "lag effect" OR cramming)'
# INTER: mixing problem types
INTER='("interleaved practice" OR "interleaving effect" OR "interleaved learning" OR "interleaved study" OR "interleaved mathematics" OR "blocked practice" OR "mixed practice" OR "practice schedules" OR "shuffled practice" OR "benefits of interleaving")'
# EXPL: explaining
EXPL='("self-explanation" OR "self-explanations" OR "self-explaining" OR "elaborative interrogation" OR "self-generated explanations" OR "explanatory questioning")'
# MARK: highlighting and rereading
MARK='("text highlighting" OR "learner-generated highlighting" OR "highlighting and underlining" OR "underlining and highlighting" OR "highlighting text" OR "text marking" OR "underlining text" OR "text underlining" OR "underlining strategies" OR rereading OR "re-reading" OR "repeated reading" OR "restudying")'
# SUMM: summarising (phrases: the bare verb is an everyday word of abstracts)
SUMM='("summary writing" OR "writing summaries" OR "generating summaries" OR "learner-generated summaries" OR "summarization strategy" OR "summarization strategies" OR "summarizing strategy" OR "summarization instruction" OR "summarization training" OR "summarizing text")'
# TECH: any of them, by general name
GENERAL='("study strategies" OR "study techniques" OR "effective learning techniques" OR "effective learning strategies" OR "effective study" OR "desirable difficulties" OR "desirable difficulty")'
# META: what learners believe about how well they learn
META='("judgments of learning" OR "judgements of learning" OR "judgment of learning" OR "metacognitive illusion" OR "metacognitive illusions" OR "illusion of competence" OR "illusions of competence" OR "feeling of learning" OR "perceived learning" OR "perceived effectiveness" OR "metacognitive judgments" OR "metacognitive beliefs" OR "beliefs about learning" OR "misjudge")'
LEARN='(learning OR retention OR memory OR comprehension OR achievement)'
STUD='(student OR students OR learner OR learners OR undergraduates OR pupils)'
SYN='("meta-analysis" OR "meta-analytic" OR "meta-analyses" OR "systematic review" OR "research synthesis" OR "review of the literature" OR "literature review")'
LIMIT='(replication OR replicate OR replicated OR "boundary condition" OR "boundary conditions" OR "publication bias" OR "null effect" OR "no benefit" OR "complex materials" OR "element interactivity" OR moderator OR moderators OR disappears)'
TRANS='(transfer OR classroom OR classrooms OR "higher-order" OR "delayed test" OR "retention interval" OR "authentic")'
# the union of the techniques, used where other groups are joined
CORE='("testing effect" OR "test-enhanced learning" OR "retrieval practice" OR "practice testing" OR "self-testing" OR "spacing effect" OR "distributed practice" OR "spaced practice" OR "spaced repetition" OR "interleaved practice" OR "interleaved learning" OR "self-explanation" OR "elaborative interrogation" OR "text highlighting" OR rereading OR "summary writing" OR "study strategies" OR "desirable difficulties")'

declare -A Q
Q[S1]="$TEST AND $LEARN"
Q[S2]="$SPACE AND $LEARN"
Q[S3]="$INTER AND $LEARN"
Q[S4]="$EXPL AND $LEARN"
Q[S5]="$MARK AND $LEARN AND $STUD"
Q[S6]="$SUMM AND $LEARN AND $STUD"
Q[S7]="$GENERAL AND $STUD"
Q[S8]="$CORE AND $SYN AND $LEARN"
Q[M1]="$META AND $CORE"
Q[M2]="$META AND $STUD"
Q[C1]="$CORE AND $LIMIT AND $LEARN"
Q[C2]="$CORE AND $TRANS AND $STUD"
# Repair queries, written after the check by meaning (2026-12-21): concepts whose
# works the queries above did not return (bare words for marking and
# summarising; other names for spacing, mixing and testing).
Q[R1]='(underlining OR underlined OR highlighting OR highlighter OR "text marking") AND (text OR texts OR textbook OR prose OR passage OR passages) AND ("study strategy" OR "study technique" OR "study techniques" OR "reading comprehension" OR recall OR retention)'
Q[R2]='(summarization OR summarisation OR summarizing OR summarising OR summaries) AND (students OR learners OR undergraduates OR pupils) AND ("reading comprehension" OR retention OR recall OR "learning from text" OR "text comprehension")'
Q[R3]='("cumulative practice" OR "cumulative review" OR "mixed review" OR "mixing practice" OR "spacing of practice" OR "temporal spacing" OR "intervening test" OR "intervening tests" OR "repeated tests" OR "initial testing" OR "effect of testing" OR "expanding schedule" OR "multiple study opportunities" OR "spaced review") AND (learning OR retention OR recall) AND (students OR learners OR undergraduates OR pupils OR participants)'
# R4: written after the known-study check (11:20): the spacing of examples in
# learning categories by induction, whose abstracts say "spacing" and
# "massing" without any of the names in S2 and S3.
Q[R4]='("spacing" OR "spaced" OR "massing" OR "massed" OR interleaving OR interleaved OR blocking OR blocked) AND ("inductive learning" OR "category learning" OR "category induction" OR "concept learning" OR "learning of categories" OR "learning concepts" OR "learning categories")'
ORDER="S1 S2 S3 S4 S5 S6 S7 S8 M1 M2 C1 C2 R1 R2 R3 R4"

if [ "$1" = "--print" ]; then shift
  for l in ${@:-$ORDER}; do echo "$l: ${Q[$l]}"; echo; done; exit 0; fi
OUT="$1"; shift; mkdir -p "$OUT"
PROVS=${PROVS:--p openalex -p s2 -p scopus -p wos -p ieee -p arxiv}
for l in ${@:-$ORDER}; do
  echo "=== $l $(date -u +%FT%TZ) $PROVS" >&2
  if [ -n "$TOTALS" ]; then
    scholar search "${Q[$l]}" -l 1 --in title-abstract $PROVS -f csv > "$OUT/$l.csv" 2> "$OUT/$l.err"
  else
    scholar search "${Q[$l]}" -n study-techniques -l 0 ${YEARS:+-y $YEARS} --in title-abstract $PROVS -f csv > "$OUT/$l.csv" 2> "$OUT/$l.err"
  fi
  echo "    exit $? $(grep -m1 '^# Results' "$OUT/$l.csv") $(grep -m1 '^# Total' "$OUT/$l.csv")" >&2
done
