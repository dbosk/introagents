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
# Open queries O1-O3 (added 2026-12-21, evening). Why: the question is open (a
# way of studying that nobody expected may be the one that works best), but 14
# of the 16 queries above name one of the seven expected techniques, so studies
# of other ways (concept maps, learning by teaching, drawing, note-taking) were
# mostly never fetched. These require only the open subject, a way of studying
# done by a learner, in the words authors use for it (read in
# study-techniques-runs/v2/words/), and at most a group for the learner and one
# for learning or retention, to keep the answers workable; never an expected
# technique and never the direction of a finding. Totals probed first
# (study-techniques-runs/v2/probe/).
# WAYS: a way of studying, in study words (they imply a learner).
WAYS='("study strategy" OR "study strategies" OR "study technique" OR "study techniques" OR "study habit" OR "study habits" OR "study skill" OR "study skills" OR "study tactics" OR "study behavior" OR "study behaviour" OR "study behaviors" OR "study behaviours" OR "studying strategies" OR "ways of studying" OR "how students study" OR "exam preparation" OR "examination preparation" OR "exam revision" OR "revising for exams" OR "studying for exams" OR "studying for tests")'
# WAYL: a way of studying, in learning words. "learning technique(s)" and
# "encoding strategy" are left out: "machine learning techniques" and video
# encoding made the group 434,000 works on OpenAlex.
WAYL='("learning strategy" OR "learning strategies" OR "learning tactics" OR "self-regulated learning strategies" OR "generative learning" OR "generative activity" OR "generative activities" OR "generative strategy" OR "generative strategies" OR "learner-generated" OR "student-generated")'
# FRAME: the frames syntheses use for a way of studying ("learning by
# teaching", "drawing-to-learn", "learning with concept maps").
FRAME='("learning by" OR "learned by" OR "learnt by" OR "learn by" OR "learning with" OR "to learn")'
# OUTC: learning measured in any way the question admits (retention, transfer,
# comprehension, exams, grades).
OUTC='(retention OR retained OR recall OR remembering OR remembered OR forgetting OR "long-term" OR delay OR delayed OR durable OR transfer OR comprehension OR understanding OR exam OR exams OR examination OR examinations OR grades OR GPA OR "test scores" OR "exam scores" OR "test performance" OR "exam performance" OR "course performance" OR "academic performance" OR "academic achievement" OR "learning outcome" OR "learning outcomes")'
# LAST: learning that lasts (the question's own concept); narrows O2, whose
# words are the noisier ones (WAYL AND STUD2 alone: 86,000 works on OpenAlex).
LAST='(retention OR retained OR recall OR remembering OR remembered OR forgetting OR "long-term" OR delay OR delayed OR durable OR transfer)'
STUD2='(student OR students OR learner OR learners OR undergraduates OR pupils)'
SYNTH='("meta-analysis" OR "meta-analytic" OR "meta-analyses" OR "systematic review" OR "research synthesis")'
Q[O1]="$WAYS AND $OUTC"
Q[O2]="$WAYL AND $STUD2 AND $LAST"
Q[O3]="$SYNTH AND ($WAYS OR $WAYL OR $FRAME)"
# O3s: O3 for Semantic Scholar only. Its bulk search drops the stop words of a
# phrase ("learning by" returned 17,346 works with "meta-analysis", as many as
# the bare word learning), so FRAME there means "learning" and O3 grew to
# about 70,000 works; S2 gets O3 without FRAME.
Q[O3s]="$SYNTH AND ($WAYS OR $WAYL)"
# O1s: O1 for Semantic Scholar only, for the same reason: its stop-word
# phrases ("how students study" becomes "students study") made O1 about 42,055
# works there (16,486 without them); the first O1 run on S2 (12,920 of 42,055,
# rate limited) is retired.
WAYSNS='("study strategy" OR "study strategies" OR "study technique" OR "study techniques" OR "study habit" OR "study habits" OR "study skill" OR "study skills" OR "study tactics" OR "study behavior" OR "study behaviour" OR "study behaviors" OR "study behaviours" OR "studying strategies" OR "exam preparation" OR "examination preparation" OR "exam revision")'
Q[O1s]="$WAYSNS AND $OUTC"
# O1a+O1b and O3a+O3b: O1 and O3 for arXiv only, each sent in two parts whose
# union is the query: arXiv answers HTTP 500 to the whole query (911 and 967
# characters), even with -l 1, and answers each part.
OUTCA='(retention OR retained OR recall OR remembering OR remembered OR forgetting OR "long-term" OR delay OR delayed OR durable OR transfer OR comprehension OR understanding OR exam)'
OUTCB='(exams OR examination OR examinations OR grades OR GPA OR "test scores" OR "exam scores" OR "test performance" OR "exam performance" OR "course performance" OR "academic performance" OR "academic achievement" OR "learning outcome" OR "learning outcomes")'
Q[O1a]="$WAYS AND $OUTCA"
Q[O1b]="$WAYS AND $OUTCB"
Q[O3a]="$SYNTH AND $WAYS"
Q[O3b]="$SYNTH AND ($WAYL OR $FRAME)"
# O4 (added 23:20, after the known-study check): the two meta-analyses of
# note-taking (Kobayashi 2005, 2006) came back from no open query, since their
# abstracts name the way of studying only by its own name. O4 is the bare
# synthesis query: meta-analyses of learning in learners, nothing about the
# way of studying. OpenAlex: 15,331, run as YEARS=-2018, 2019-2022, 2023-;
# Scopus: 7,396, run as -2019, 2020-2023, 2024-.
MA='("meta-analysis" OR "meta-analytic" OR "meta-analyses")'
LRN='(learning OR learn OR learned OR learnt)'
PPL='(student OR students OR learner OR learners OR pupils OR undergraduates OR participants)'
Q[O4]="$MA AND $LRN AND $PPL"
# O5 and O6 (added 23:50): repair queries after the check by meaning
# (study-techniques-runs/v2/check/). Works on the open question that no
# session held used words no open query had: metacognitive or self-regulation
# strategies and strategy training, self-generated learning, self-study and
# independent study (O5, the words of WAYL's place, with O2's groups); and
# Spanish and Portuguese words for study habits and techniques (O6), the
# language of most of the missing works on study habits and grades.
# "learning activities" (teacher-designed activities) and "self-learning"
# (machine learning) were tried and left out: 11,513 works with them, 3,768
# without, on OpenAlex.
WAYN='("metacognitive strategy" OR "metacognitive strategies" OR "self-regulation strategy" OR "self-regulation strategies" OR "self-regulatory strategy" OR "self-regulatory strategies" OR "strategy training" OR "strategy instruction" OR "encoding strategy" OR "encoding strategies" OR "self-generated" OR "self-generation" OR "self-study" OR "self-studying" OR "independent study" OR "study activity" OR "study activities")'
Q[O5]="$WAYN AND $STUD2 AND $LAST"
WAYES='("hábitos de estudio" OR "técnicas de estudio" OR "estrategias de estudio" OR "métodos de estudio" OR "estrategias de aprendizaje" OR "hábitos de estudo" OR "técnicas de estudo" OR "estratégias de estudo" OR "métodos de estudo" OR "estratégias de aprendizagem")'
OUTES='(rendimiento OR desempeño OR desempenho OR calificaciones OR notas OR retención OR retenção OR memoria OR memória OR comprensión OR compreensão)'
Q[O6]="$WAYES AND $OUTES"
# O7 (added 00:25 on 22 December): repair after the second check by meaning
# (v2/check2/): a study of self-referencing ("compared 2 study methods",
# 10.1207/s15328023top2704_05) and works on "meta-cognitive" (hyphenated)
# strategies and on "learning to learn". "study method(s)" was left out of
# WAYS because OpenAlex matches it across a sentence break ("this study.
# Methods:"); with O2's groups it is 1,938 works there.
WAYM='("study method" OR "study methods" OR "studying method" OR "studying methods" OR "methods of studying" OR "learning to learn" OR "meta-cognitive strategy" OR "meta-cognitive strategies" OR "meta-cognitive learning strategy" OR "meta-cognitive learning strategies")'
Q[O7]="$WAYM AND $STUD2 AND $LAST"
# Hyphenated words (long-term, meta-analysis, self-regulated, learner-generated)
# are not given open spellings: the providers read a hyphen as a space in a
# phrase (scholar lint notes it).
# O1 exceeds OpenAlex's paging cap of 10,000 (22,257): there run with
# YEARS=-2013, 2014-2020, 2021-2023 and 2024- and PROVS='-p openalex'; on
# Scopus it exceeds the cap of 5,000 (7,120): YEARS=-2010, 2011-2018, 2019-.
# The first O1 run on Scopus (4,960 of 7,120) is retired.
# O2 on WoS crashes scholar (a record whose DOI is a number, scholarcli #869):
# there run by year; -2025 runs as O2, 2026- as O2w, which leaves out the one
# record that crashes it (found in scholar's WoS cache: "Educational Impact of
# an Instagram Account on Histology Teaching: Mixed Methods Approach in Medical
# Education", 2026, DOI stored as the number 10.219689044). It is not in the
# session.
Q[O2w]="${Q[O2]} NOT \"Instagram account\""
# O8 (added 2026-12-22, evening): repair of O4, whose group LRN requires a form
# of "learn". Many syntheses name the result instead: achievement, performance,
# comprehension, retention, vocabulary, knowledge. OpenAlex alone has 1,963 with
# the first words tried (study-techniques-method.md, 5.2). O8 has those words in
# LRN's place; NOT LRN leaves out what O4 has already fetched, so O4 and O8
# together are one query: MA AND PPL AND (LRN OR ACH). No way of studying and no
# direction of a finding is named.
ACH='("academic achievement" OR "academic performance" OR "student achievement" OR "students achievement" OR "student performance" OR "school performance" OR "course performance" OR "test scores" OR "exam scores" OR "exam performance" OR "test performance" OR grades OR GPA OR comprehension OR recall OR retention OR vocabulary OR "knowledge acquisition" OR "knowledge gain" OR "problem solving" OR "problem-solving")'
PPL8='(student OR students OR learner OR learners OR pupils OR undergraduates)'
Q[O8]="$MA AND $PPL8 AND $ACH NOT $LRN"
# O8n: O8 for Scopus only, which refuses a bare NOT (HTTP 400).
Q[O8n]="$MA AND $PPL8 AND $ACH AND NOT $LRN"
ORDER="S1 S2 S3 S4 S5 S6 S7 S8 M1 M2 C1 C2 R1 R2 R3 R4"
# The open queries, for reference; the variants for single providers (O1s, O3s:
# S2; O1a, O1b, O3a, O3b: arXiv; O2w: WoS 2026-) replace O1, O2 or O3 there.
ORDER_OPEN="O1 O2 O3 O4 O5 O6 O7 O8"

if [ "$1" = "--print" ]; then shift
  for l in ${@:-$ORDER}; do echo "$l: ${Q[$l]}"; echo; done; exit 0; fi
OUT="$1"; shift; mkdir -p "$OUT"
PROVS=${PROVS:--p openalex -p s2 -p scopus -p wos -p ieee -p arxiv}
LOCKED="$(dirname "$0")/study-techniques-runs/locked.sh"
[ -x "$LOCKED" ] || LOCKED=
for l in ${@:-$ORDER}; do
  echo "=== $l $(date -u +%FT%TZ) $PROVS" >&2
  if [ -n "$TOTALS" ]; then
    scholar search "${Q[$l]}" -l 1 --in title-abstract $PROVS -f csv > "$OUT/$l.csv" 2> "$OUT/$l.err"
  else
    # writes the session: through the lock and disk floor of locked.sh, a local
    # wrapper that is not in the repository; without it, scholar runs directly
    $LOCKED scholar search "${Q[$l]}" -n study-techniques -l 0 ${YEARS:+-y $YEARS} --in title-abstract $PROVS -f csv > "$OUT/$l.csv" 2> "$OUT/$l.err"
  fi
  echo "    exit $? $(grep -m1 '^# Results' "$OUT/$l.csv") $(grep -m1 '^# Total' "$OUT/$l.csv")" >&2
done
