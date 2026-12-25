#!/bin/bash
# Queries of the review "Does practising with generative AI help or harm
# students' learning, as measured later without the AI, and on what does the
# result depend?"  Session: ai-practice (searched 21 Dec 2026).  Run through the
# KTH tunnel (SCHOLAR_PROXY=socks5h://127.0.0.1:1081).  Every query goes to the
# same providers, unlimited (-l 0), publication years 2022-, title and
# abstract (--in title-abstract: OpenAlex and Scopus; WoS gets TS=; s2, ieee and
# arxiv ignore the option and search their own default fields).
# DBLP is not queried (HTTP 202 text/html to API clients, 2026-12-21).
# Usage: ai-practice-queries.sh OUTDIR [LABEL ...]
#        ai-practice-queries.sh --print [LABEL ...]
#        TOTALS=1 ai-practice-queries.sh OUTDIR [LABEL ...]  (-l 1, no session)
# PROVS='-p openalex' runs one provider at a time.

# AI: the assistant.  STUD: the population.
AI='("generative AI" OR "generative artificial intelligence" OR GenAI OR ChatGPT OR "GPT-4" OR "GPT-3.5" OR "large language model" OR "large language models" OR LLM OR LLMs OR "AI tutor" OR "AI tutors" OR "AI tutoring" OR "AI chatbot" OR "AI chatbots" OR "AI assistant" OR "AI assistants" OR "AI assistance")'
STUD='(student OR students OR learner OR learners OR pupil OR pupils OR undergraduate OR undergraduates)'
# OUT: a learning outcome, no direction.
OUT='("learning outcome" OR "learning outcomes" OR "learning gain" OR "learning gains" OR "learning performance" OR "learning achievement" OR "academic performance" OR "academic achievement" OR "exam performance" OR "exam scores" OR "test scores" OR "knowledge acquisition" OR "skill acquisition" OR "student achievement" OR "student learning")'
# LATER: a measurement after or without the assistance.
LATER='("without AI" OR "without the AI" OR "without assistance" OR "without access" OR unassisted OR unaided OR "AI-free" OR "closed-book" OR "retention test" OR "knowledge retention" OR "long-term retention" OR "delayed test" OR "delayed post-test" OR "delayed posttest" OR "post-test" OR posttest OR "final exam" OR "independent performance" OR "removed access")'
# EXP: controlled designs and syntheses (a narrower query beside the bare one).
EXP='("randomized controlled" OR "randomised controlled" OR "randomized experiment" OR "field experiment" OR "controlled experiment" OR "controlled study" OR "quasi-experimental" OR "quasi-experiment" OR "control group" OR "randomly assigned" OR "meta-analysis" OR "natural experiment")'
# SETUP: how the assistant is set up; WHO: who does the work, and the order.
SETUP='(guardrail OR guardrails OR hint OR hints OR Socratic OR scaffold OR scaffolding OR scaffolded OR "direct answers" OR "full solutions" OR "worked solutions" OR "guided learning" OR "study mode" OR "system prompt" OR "pedagogical prompt")'
WHO='("retrieval practice" OR "self-explanation" OR "self-explanations" OR "productive failure" OR "productive struggle" OR "attempt first" OR "before using" OR "before consulting" OR "before receiving" OR "think first" OR "initial attempt" OR "delayed access" OR "on-demand" OR "learning by teaching" OR "teachable agent" OR "practice testing" OR quizzing)'
# PRIOR: level of the student.
PRIOR='("prior knowledge" OR "prior achievement" OR "low-achieving" OR "high-achieving" OR "lower-performing" OR "higher-performing" OR "low-performing" OR "high-performing" OR "low performers" OR "high performers" OR "weaker students" OR "stronger students" OR "struggling students" OR "lower-ability" OR "prior ability" OR "achievement gap")'
# PROG: computing and programming students.  AGENT: assistants that act.
PROG='("programming education" OR "introductory programming" OR "novice programmer" OR "novice programmers" OR "learn to program" OR "learning to program" OR "programming course" OR "programming courses" OR "computing education" OR "computer science education" OR "computer science students" OR "programming students" OR CS1 OR "learning programming")'
AGENT='("AI agent" OR "AI agents" OR "LLM agent" OR "LLM agents" OR agentic OR "coding agent" OR "coding agents" OR "Claude Code" OR "Cursor" OR "Copilot" OR Codex OR "coding assistant" OR "coding assistants" OR "vibe coding" OR "tool-using")'
# ACT: only the acting ones, for the count of how thin that strand is.
ACT='("AI agent" OR "AI agents" OR "LLM agents" OR agentic OR "coding agent" OR "coding agents" OR "Claude Code" OR "vibe coding" OR "agent mode" OR "Copilot agent" OR "Cursor AI" OR "Cursor IDE")'
# Direction words, one query each beside the bare one.
HARM='(harm OR harms OR harmful OR hinder OR hinders OR impair OR impairs OR impaired OR impairment OR undermine OR undermines OR crutch OR "learning loss" OR penalty OR deskilling OR "de-skilling" OR "reduced learning" OR "less learning" OR "worse performance" OR "negative effect" OR "negative effects" OR "cognitive debt")'
NULLB='("no significant difference" OR "no significant differences" OR "no significant effect" OR "no effect" OR "null effect" OR "null results" OR "without harming" OR "learned more" OR "learn more" OR "improved learning" OR "improves learning" OR "enhance learning" OR "positive effect" OR "positive effects")'

declare -A Q
Q[S1]="$AI AND $STUD AND $OUT"
Q[S2]="$AI AND $STUD AND $EXP"
Q[S3]="$AI AND $STUD AND $LATER"
Q[S4]="$AI AND $STUD AND $SETUP"
Q[S5]="$AI AND $STUD AND $WHO"
Q[S6]="$AI AND $STUD AND $PRIOR"
Q[S7]="$AI AND $PROG AND $OUT"
Q[S8]="$ACT AND $STUD AND $OUT"
Q[S9]="$ACT AND $PROG"
Q[C1]="$AI AND $STUD AND $HARM"
Q[C2]="$AI AND $STUD AND $NULLB"
# arXiv answers HTTP 500 to S3 as one request (the URL is too long; tested
# 2026-12-21, while the other queries answer), so there it runs in two
# halves whose union is S3.
LATER1='("without AI" OR "without the AI" OR "without assistance" OR "without access" OR unassisted OR unaided OR "AI-free" OR "closed-book" OR "retention test")'
LATER2='("knowledge retention" OR "long-term retention" OR "delayed test" OR "delayed post-test" OR "delayed posttest" OR "post-test" OR posttest OR "final exam" OR "independent performance" OR "removed access")'
Q[S3a]="$AI AND $STUD AND $LATER1"
Q[S3b]="$AI AND $STUD AND $LATER2"
# Repair queries, added after the check by meaning and the known studies
# showed two gaps (21 Dec 2026): learners named only as novices, beginners or
# participants, with outcomes named knowledge gain, skill formation or
# independent performance (S10); and acting assistants studied for
# understanding, not for a "learning outcome" (S11).
POP2='(student OR students OR learner OR learners OR pupils OR undergraduates OR novice OR novices OR beginner OR beginners OR participants)'
OUT2='("knowledge gain" OR "knowledge gains" OR "knowledge test" OR "knowledge examination" OR "skill formation" OR "skill development" OR "skill acquisition" OR "independent performance" OR "independent problem-solving" OR "code comprehension" OR "conceptual understanding" OR "hurt learning" OR "hinder learning" OR "learning new")'
EXP2='(experiment OR experiments OR experimental OR randomized OR randomised OR randomly OR trial OR "controlled study" OR "control group")'
UNDER='(understanding OR comprehension OR learning OR knowledge OR skill OR skills)'
Q[S10]="$AI AND $POP2 AND $OUT2"
Q[S11]="$ACT AND $POP2 AND $UNDER AND $EXP2"
# arXiv answers HTTP 500, 429 or a false 0 to most of the long queries (21 Dec
# 2026), so its unanswered cells are replaced there by one short query with
# the same three concepts; run with PROVS='-p arxiv' only.
Q[A1]='("large language model" OR LLM OR ChatGPT OR "generative AI" OR "AI tutor" OR "AI assistance" OR "coding agent") AND (students OR learners OR novices OR undergraduates) AND ("learning gains" OR "learning outcomes" OR "post-test" OR randomized OR "controlled study" OR unassisted OR "without AI" OR understanding OR "exam scores")'
# Third repair (21 Dec 2026): following the cited trials forward found trials
# whose abstracts say only "AI", "artificial intelligence" or "chatbot".
AIB='("artificial intelligence" OR AI OR chatbot OR chatbots)'
RCT='("randomized controlled trial" OR "randomised controlled trial" OR "randomized trial" OR "randomised trial" OR "randomized experiment" OR "randomised experiment" OR "field experiment" OR "randomly assigned" OR "random assignment" OR "random-assignment")'
Q[S12]="$AIB AND $STUD AND $RCT"
# arXiv: PROVS='-p arxiv' ai-practice-queries.sh OUT S9 S8 S5 S6 S7 S3a S3b C1 C2 S4 S2 S1
ORDER="S9 S8 S5 S6 S7 S3 C1 C2 S4 S2 S1"

if [ "$1" = "--print" ]; then
  shift
  for l in ${@:-$ORDER}; do echo "$l: ${Q[$l]}"; echo; done
  exit 0
fi

OUT_DIR="$1"; shift
mkdir -p "$OUT_DIR"
PROVS=${PROVS:--p openalex -p s2 -p scopus -p wos -p ieee -p arxiv}
for l in ${@:-$ORDER}; do
  echo "=== $l $(date -u +%FT%TZ) $PROVS" >&2
  if [ -n "$TOTALS" ]; then
    # shellcheck disable=SC2086
    scholar search "${Q[$l]}" -l 1 -y "${YEARS:-2022-}" --in title-abstract $PROVS -f csv \
      > "$OUT_DIR/$l.csv" 2> "$OUT_DIR/$l.err"
  else
    # shellcheck disable=SC2086
    scholar search "${Q[$l]}" -n "${SESSION:-ai-practice}" -l 0 -y "${YEARS:-2022-}" \
      --in title-abstract $PROVS -f csv > "$OUT_DIR/$l.csv" 2> "$OUT_DIR/$l.err"
  fi
  echo "    exit $? $(grep -m1 '^# Results' "$OUT_DIR/$l.csv") $(grep -m1 '^# Total' "$OUT_DIR/$l.csv")" >&2
done
