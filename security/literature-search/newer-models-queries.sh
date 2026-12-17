#!/bin/bash
# Queries of the literature search for the question "Do the findings on who
# gains from AI assistance hold for newer models?" (continues who-gains).
# Session: newer-models.  Run through the KTH tunnel
# (SCHOLAR_PROXY=socks5h://127.0.0.1:1081).
# Every query goes to the same five providers, unlimited (-l 0), years
# 2022-2026, title and abstract (--in title-abstract: OpenAlex and Scopus;
# WoS TS= already; s2 and ieee ignore it).  DBLP is not queried: it answered
# `scholar providers check` with an anti-bot page (HTTP 202, text/html) on
# 2026-12-01.
# Usage: newer-models-queries.sh OUTDIR [LABEL ...]
#        newer-models-queries.sh --print [LABEL ...]
# PROVS='-p s2' reruns failed cells on one provider (same query, same session).

# Concept blocks, each in several wordings.
# A: AI assistance
A='("generative AI" OR "large language model" OR "large language models" OR LLM OR LLMs OR ChatGPT OR "GPT-4" OR Copilot OR "AI assistance" OR "AI assistant" OR "AI tools" OR "AI-assisted")'
# B: the worker's skill or experience
B='(novice OR novices OR experienced OR expert OR experts OR expertise OR skill OR skills OR skilled OR "low-skilled" OR "high-skilled" OR junior OR senior OR tenure OR ability OR "low performers" OR "high performers")'
# C: productivity or performance
C='(productivity OR performance OR quality OR speed OR "completion time" OR output OR gains OR earnings)'
# D1: model generation or model capability
D1='("model generation" OR "model generations" OR "model version" OR "model versions" OR "newer model" OR "newer models" OR "later models" OR "more capable" OR "model capability" OR "model capabilities" OR "stronger model" OR "stronger models" OR "weaker model" OR "weaker models" OR "frontier model" OR "frontier models" OR "reasoning model" OR "reasoning models" OR "scaling law" OR "scaling laws" OR "training compute" OR "model compute" OR "model size" OR "AI progress" OR "model progress" OR "model improvements" OR "improving rapidly" OR "rapidly improving" OR "rapid progress" OR "rapid advances")'
# D2: replication or follow-up of an earlier study
D2='(replication OR replicate OR replicated OR replicating OR reproduce OR reproduced OR "follow-up study" OR "follow-up experiment" OR revisit OR revisited OR revisiting OR "earlier study" OR "earlier experiment" OR "previous study" OR "prior study" OR "original study")'
# A2: AI wording for studies of model capability (no assistance needed)
A2='("generative AI" OR "large language model" OR "large language models" OR LLM OR LLMs OR "AI models" OR "AI systems" OR "frontier AI" OR "AI agents")'
# EXP: model performance measured against human experts
EXP='("human expert" OR "human experts" OR "industry experts" OR "domain experts" OR "human professionals" OR "human baseline" OR "human baselines" OR "expert-level" OR "human-level")'
TIME='("over time" OR trend OR trends OR doubling OR "model generations" OR "newer models" OR "successive models" OR "frontier models" OR progress)'
WORK='(task OR tasks OR occupation OR occupations OR work OR "real-world")'
# D3: the task frontier and its movement
D3='("jagged frontier" OR jagged OR "technological frontier" OR "capability frontier" OR "inside the frontier" OR "outside the frontier" OR "time horizon" OR "time horizons" OR "task length" OR "longer tasks")'
MOVE='(improve OR improves OR improving OR improvement OR advance OR advances OR advancing OR progress OR evolve OR evolving OR shift OR shifts OR shifting OR expand OR expanding OR "over time" OR doubling OR newer)'
H='(human OR humans OR worker OR workers OR professional OR professionals OR expert OR experts OR occupation OR occupations)'
# H2 (repair R1, after the check by meaning, 2026-12-01): the people assisted,
# named without a skill word (a study of model capability and productivity
# whose abstract has no skill term was in no session)
H2='(worker OR workers OR professional OR professionals OR participants OR employees OR consultants OR programmers OR developers OR users OR "knowledge workers")'
# R2 repair (after forward chaining from Becker2025Measuring, 2026-12-01, found a
# natural experiment on model upgrades in no session): the capability change
# named as an upgrade, a release or a benchmark score, and coding models/agents
A3='("generative AI" OR "large language model" OR "large language models" OR LLM OR LLMs OR ChatGPT OR Copilot OR "AI assistant" OR "AI tools" OR "AI models" OR "coding models" OR "coding agents" OR "AI agents")'
D1B='("model upgrade" OR "model upgrades" OR "upgraded model" OR "model switch" OR "model release" OR "model releases" OR "new model" OR "new models" OR "newer version" OR "benchmark performance" OR "benchmark score" OR "benchmark scores" OR "benchmark improvements")'
# K: counter-direction -- the pattern is stable across models, or reverses
K='(stable OR persist OR persists OR persistent OR robust OR consistent OR unchanged OR "no longer" OR reverse OR reverses OR reversed OR reversal OR diminish OR diminished OR vanish OR disappear OR "did not replicate" OR "failed to replicate" OR "no difference")'
# DIR: the direction of the skill difference, so that a reversal is found
DIR='(amplify OR amplifies OR amplification OR complement OR complementary OR widen OR widens OR widening OR "skill gap" OR "performance gap" OR equalize OR equalise OR leveling OR levelling OR compress OR compression OR narrow OR narrows OR narrowing OR "skill-biased")'

declare -A Q
Q[S1]="$A AND $B AND $C AND $D1"
Q[S2]="$A AND $B AND $C AND $D2"
Q[S3]="$A AND $B AND $C AND $D3"
Q[S4]="$A2 AND $D3 AND $MOVE AND $H"
Q[S5]="$A2 AND $EXP AND $TIME AND $WORK"
Q[C1]="$A AND $B AND $C AND $D1 AND $K"
Q[C2]="$A AND $B AND $C AND $D2 AND $K"
Q[C3]="$A AND $B AND $C AND $D3 AND $K"
Q[C4]="$A2 AND $D3 AND $MOVE AND $H AND $K"
Q[R1]="$A AND $H2 AND $C AND $D1"
Q[CR1]="$A AND $H2 AND $C AND $D1 AND $K"
Q[R2]="$A3 AND $D1B AND $C AND $H2"
Q[CR2]="$A3 AND $D1B AND $C AND $H2 AND $K"
Q[C7]="$A2 AND $EXP AND $TIME AND $WORK AND $K"
Q[C5]="$A AND $B AND $C AND $D1 AND $DIR"
Q[C6]="$A AND $B AND $C AND $D2 AND $DIR"

out=$1; shift
labels=("$@")
[ ${#labels[@]} -eq 0 ] && labels=(S1 S2 S3 S4 S5 C1 C2 C3 C4 C5 C6 C7 R1 CR1 R2 CR2)
if [ "$out" = "--print" ]; then
  for l in "${labels[@]}"; do printf '%s\t%s\n' "$l" "${Q[$l]}"; done
  exit 0
fi
mkdir -p "$out"
for l in "${labels[@]}"; do
  echo "=== $l $(date -Is)"
  scholar search "${Q[$l]}" -n newer-models -l 0 -y 2022-2026 \
    --in title-abstract \
    ${PROVS:--p wos -p ieee -p openalex -p scopus -p s2} \
    -f bibtex+prov > "$out/$l${PROVS:+-rerun}.bib" 2> "$out/$l${PROVS:+-rerun}.err"
  echo "exit $? $(date -Is)"
  grep -v 'not supported, ignoring' "$out/$l${PROVS:+-rerun}.err" | tail -3
done
