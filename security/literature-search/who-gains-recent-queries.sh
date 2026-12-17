#!/bin/bash
# Queries of the named-model search for the who-gains question: what does
# work published in 2026 report about who gains from AI assistance at work
# (the less or the more skilled) with the models of late 2026?
# Session: who-gains-recent (4 Dec 2026).  Run through the KTH tunnel
# (SCHOLAR_PROXY=socks5h://127.0.0.1:1082).  Every query goes to the same
# providers, unlimited (-l 0), publication year 2026- (which also keeps
# early-access records dated 2027), title and abstract (--in title-abstract:
# OpenAlex and Scopus; WoS TS= already; s2, ieee and arxiv ignore it).
# DBLP is not queried (anti-bot page, HTTP 202 text/html, 2026-12-04).
# Usage: who-gains-recent-queries.sh OUTDIR [LABEL ...]
#        who-gains-recent-queries.sh --print [LABEL ...]
#        TOTALS=1 who-gains-recent-queries.sh OUTDIR [LABEL ...]  (-l 1, no session)
# PROVS='-p openalex' runs one provider at a time.
#
# RECENT: the models the author chose as relevant at the time of the lecture
# (Claude Fable, Claude Opus 4.8-5.5, OpenAI's GPT-6 series), with the
# spellings authors use; same list as insecure-code-newer-queries.sh, built
# from Anthropic2026ReleaseNotes, OpenAI2026ModelNotes, OpenAI2026ChatGPTNotes.
RECENT='("Opus 4.8" OR "Opus-4.8" OR "opus-4-8" OR "Claude 4.8 Opus" OR "Opus 5" OR "Opus-5" OR "claude-opus-5" OR "Claude 5 Opus" OR "Opus 5.5" OR "Opus-5.5" OR "opus-5-5" OR "Claude 5.5 Opus" OR "Fable 5" OR "Fable-5" OR "claude-fable-5" OR "Claude 5 Fable" OR "Fable 5.1" OR "Fable-5.1" OR "fable-5-1" OR "Claude 5.1 Fable" OR "Fable 5.2" OR "Fable-5.2" OR "fable-5-2" OR "Claude 5.2 Fable" OR "GPT-6" OR "GPT6" OR "GPT 6" OR "gpt-6" OR "GPT-6.1" OR "GPT6.1" OR "GPT 6.1" OR "gpt-6.1" OR "GPT-6.2" OR "GPT6.2" OR "GPT 6.2" OR "gpt-6.2")'

# SKILL: a level of skill or experience; the skill group of who-gains B1
# (who-gains-redo/B1.query), unchanged.
SKILL='("low-skilled" OR "lower-skilled" OR "lowest-skilled" OR "less skilled" OR "least skilled" OR "low-skill" OR "high-skilled" OR "higher-skilled" OR "highest-skilled" OR "high-skill" OR "more skilled" OR "skill level" OR "skill levels" OR "skill gap" OR novice OR novices OR beginner OR beginners OR inexperienced OR "less experienced" OR "less-experienced" OR "more experienced" OR "experience level" OR "experience levels" OR "prior experience" OR expert OR experts OR expertise OR junior OR juniors OR senior OR seniors OR seniority OR tenure OR "low performers" OR "high performers" OR "lower-performing" OR "top performers" OR "baseline performance" OR "baseline ability" OR "low-ability" OR "high-ability" OR "lower-ability" OR "higher-ability" OR "prior skill" OR "lower-education" OR "less-educated" OR "less educated" OR "education-based" OR "education gap" OR "low-performing" OR "high-performing" OR "higher-performing" OR "lower-rated")'

# PERF: human task performance with the assistance; the work-output group of
# who-gains B2 (who-gains-redo/B2.query) plus words for a study of people
# using the model, so that an experiment whose abstract does not name a
# skill split is reached.
PERF='(productivity OR "task performance" OR "completion time" OR "work quality" OR "output quality" OR throughput OR earnings OR "performance gains" OR "productivity gains" OR "human performance" OR "user study" OR "user studies" OR participants OR "randomized controlled" OR "randomised controlled" OR "field experiment" OR "controlled experiment" OR "human-AI collaboration" OR "AI assistance" OR "AI-assisted")'

# LEVEL and AMP: the direction words of who-gains C1 and S1, used only
# beside the bare query (two-sided).
LEVEL='(equalizer OR equaliser OR equalize OR equalise OR equalizing OR equalising OR leveling OR levelling OR "skill gap" OR "skill gaps" OR "productivity gap" OR "productivity gaps" OR "performance gap" OR "performance gaps" OR inequality OR inequalities OR narrow OR narrows OR narrowing OR narrowed OR compress OR compresses OR compression OR "low performers" OR "less experienced" OR "least skilled")'
AMP='(amplify OR amplifies OR amplified OR amplifier OR amplification OR complement OR complements OR complementary OR complementarity OR complementarities OR widen OR widens OR widening OR widened OR "skill-biased" OR exacerbate OR exacerbates OR "high performers" OR "more experienced" OR "most skilled" OR "returns to skill")'

declare -A Q
Q[G1]="$RECENT AND $SKILL"
Q[G2]="$RECENT AND $PERF"
Q[GL1]="$RECENT AND $SKILL AND $LEVEL"
Q[GA1]="$RECENT AND $SKILL AND $AMP"
ORDER="G1 G2 GL1 GA1"

# arXiv answers HTTP 500 to RECENT AND SKILL as one request (the URL is too
# long; tested 2026-12-04, while RECENT AND PERF and a short query answer).
# On arXiv, G1 therefore runs as three queries, one per third of SKILL
# (G1a, G1b, G1c; their union is G1).  GL1 and GA1 add a group to G1, so
# their arXiv records are contained in G1a-G1c and are not run there.
SKILL1='("low-skilled" OR "lower-skilled" OR "lowest-skilled" OR "less skilled" OR "least skilled" OR "low-skill" OR "high-skilled" OR "higher-skilled" OR "highest-skilled" OR "high-skill" OR "more skilled" OR "skill level" OR "skill levels" OR "skill gap" OR novice OR novices OR beginner OR beginners)'
SKILL2='(inexperienced OR "less experienced" OR "less-experienced" OR "more experienced" OR "experience level" OR "experience levels" OR "prior experience" OR expert OR experts OR expertise OR junior OR juniors OR senior OR seniors OR seniority OR tenure OR "low performers" OR "high performers")'
SKILL3='("lower-performing" OR "top performers" OR "baseline performance" OR "baseline ability" OR "low-ability" OR "high-ability" OR "lower-ability" OR "higher-ability" OR "prior skill" OR "lower-education" OR "less-educated" OR "less educated" OR "education-based" OR "education gap" OR "low-performing" OR "high-performing" OR "higher-performing" OR "lower-rated")'
Q[G1a]="$RECENT AND $SKILL1"
Q[G1b]="$RECENT AND $SKILL2"
Q[G1c]="$RECENT AND $SKILL3"
# arXiv: PROVS='-p arxiv' who-gains-recent-queries.sh OUT G1a G1b G1c G2


if [ "$1" = "--print" ]; then
  shift
  for l in ${@:-$ORDER}; do echo "$l: ${Q[$l]}"; echo; done
  exit 0
fi

OUT="$1"; shift
mkdir -p "$OUT"
PROVS=${PROVS:--p openalex -p s2 -p scopus -p wos -p ieee -p arxiv}
for l in ${@:-$ORDER}; do
  echo "=== $l $(date -u +%FT%TZ) $PROVS" >&2
  if [ -n "$TOTALS" ]; then
    # shellcheck disable=SC2086
    scholar search "${Q[$l]}" -l 1 -y "${YEARS:-2026-}" --in title-abstract $PROVS -f csv \
      > "$OUT/$l.csv" 2> "$OUT/$l.err"
  else
    # shellcheck disable=SC2086
    scholar search "${Q[$l]}" -n "${SESSION:-who-gains-recent}" -l 0 -y "${YEARS:-2026-}" \
      --in title-abstract $PROVS -f csv > "$OUT/$l.csv" 2> "$OUT/$l.err"
  fi
  echo "    exit $? $(grep -m1 '^# Results' "$OUT/$l.csv") $(grep -m1 '^# Total' "$OUT/$l.csv")" >&2
done
