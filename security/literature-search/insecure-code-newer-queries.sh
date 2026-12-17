#!/bin/bash
# Queries of the literature search for the question "How secure is the code
# that the models current in late 2026 write, and is it more secure than the
# code of the models in the earlier studies?" (continues insecure-code).
# Session: insecure-code-newer.  Run through the KTH tunnel
# (SCHOLAR_PROXY=socks5h://127.0.0.1:1081).
# Every query goes to the same six providers, unlimited (-l 0), year 2026
# (2025-2026 before 4 Dec 2026, see below), title and abstract (--in title-abstract: OpenAlex and Scopus;
# WoS TS= already; s2, ieee and arxiv ignore it).  DBLP is not queried: it
# answered `scholar providers check` with an anti-bot page (HTTP 202,
# text/html) on 2026-12-04.
# Usage: insecure-code-newer-queries.sh OUTDIR [LABEL ...]
#        insecure-code-newer-queries.sh --print [LABEL ...]
# SESSION (default insecure-code-recent; the earlier runs went to
# insecure-code-newer) names the scholar session.
# PROVS='-p s2' reruns failed cells on one provider (same query, same session).
# YEARS=2025 or YEARS=2026 (with SUFFIX=-2025 ...) splits a cell that hit
# OpenAlex's ceiling of 10,000 records; the capped record is then retired.
# Scope narrowed on 4 Dec 2026 by the author: publication year 2026 only
# (default YEARS=2026-, which also keeps early-access records dated 2027),
# and the named models RECENT first (queries N1-N3, NU1, NC1).  S1-S6, U1,
# C1-C4, R1, R2, CR1, CR2 are the earlier 2025-2026 run with the generic
# model block; they are on hold (the broad run of S1 was stopped on
# 4 Dec 2026 for memory) and kept only for the record.

# Concept blocks, each in several wordings (wordings read first in the
# passages of an OpenAlex semantic search, 2026-12-04: "secure code
# generation", "generate insecure/vulnerable/unsafe code", "functionality-
# security gap", "evolving LLMs", "cross-model", "reasoning models").
# A: the model or tool that writes the code
A='("large language model" OR "large language models" OR LLM OR LLMs OR "language model" OR "language models" OR "code model" OR "code models" OR "AI model" OR "AI models" OR "AI assistant" OR "AI assistants" OR "coding assistant" OR "coding assistants" OR "code assistant" OR "code assistants" OR "AI coding" OR "coding agent" OR "coding agents" OR "AI agent" OR "AI agents" OR "LLM agent" OR "LLM agents" OR agentic OR Copilot OR ChatGPT OR GPT OR Claude OR Gemini OR "generative AI" OR "AI-generated" OR "LLM-generated" OR "vibe coding")'
# SEC: security of the code
SEC='(security OR secure OR insecure OR unsafe OR vulnerability OR vulnerabilities OR vulnerable OR CWE OR CWEs OR "security weakness" OR "security weaknesses" OR "security flaws" OR "security bugs" OR exploitable)'
# GEN + OBJ: code that the model writes (verb and object, as the repair of
# the earlier search found: "generate insecure code" defeats a phrase list)
GEN='(generate OR generates OR generated OR generating OR generation OR write OR writes OR writing OR written OR produce OR produces OR produced OR producing)'
OBJ='(code OR programs OR program OR software OR applications OR "web apps")'
# GENS: comparison across models, versions or generations (the subject of
# the question, not its finding)
GENS='("newer model" OR "newer models" OR "model generation" OR "model generations" OR "model version" OR "model versions" OR "model release" OR "model releases" OR "model family" OR "model families" OR successive OR longitudinal OR evolution OR evolving OR "over time" OR "frontier model" OR "frontier models" OR "state-of-the-art models" OR "reasoning model" OR "reasoning models" OR "more capable" OR capability OR capabilities OR scaling OR "model size" OR "across models" OR "multiple models" OR "different models")'
# NAMED: the model families and tools by name (a narrower query beside the
# bare one: a list of kinds, so never required in every query)
NAMED='("GPT-5" OR "GPT-4o" OR "GPT-4.1" OR "GPT-4.5" OR "GPT-6" OR o1 OR o3 OR "o4-mini" OR Claude OR Sonnet OR Opus OR Gemini OR DeepSeek OR Qwen OR Llama OR Grok OR Mistral OR Codestral OR "Claude Code" OR Codex OR Cursor OR Copilot)'
# AGENT: coding agents
AGENT='("coding agent" OR "coding agents" OR "AI agent" OR "AI agents" OR "LLM agent" OR "LLM agents" OR "software engineering agent" OR "software engineering agents" OR "agentic coding" OR agentic OR "vibe coding" OR "Claude Code" OR Codex OR Cursor OR Devin OR "SWE-agent" OR OpenHands)'
AOBJ='(code OR "pull request" OR "pull requests" OR patch OR patches OR repository OR repositories OR applications OR software)'
# SECCODE + EVAL: benchmarks and evaluations of secure code generation
SECCODE='("secure code" OR "code security" OR "secure coding" OR "insecure code" OR "vulnerable code" OR "unsafe code" OR "security of generated code" OR "security of the generated code" OR "security of LLM-generated code" OR "security of AI-generated code" OR "secure code generation" OR "functionality-security" OR "security-functionality")'
EVAL='(benchmark OR benchmarks OR benchmarking OR leaderboard OR evaluation OR evaluate OR evaluated OR evaluating OR assessment OR assess OR "empirical study" OR "empirical analysis" OR measure OR measured OR measurement)'
# VEND: vendors' and evaluators' reports
VEND='("system card" OR "model card" OR "technical report" OR "safety evaluation" OR "safety evaluations" OR "safety report" OR "frontier safety" OR preparedness)'
VOBJ='(code OR coding OR cyber OR cybersecurity)'
# UP: the support direction (newer models write more secure code)
UP='(improve OR improves OR improved OR improvement OR improvements OR safer OR "more secure" OR "fewer vulnerabilities" OR "less vulnerable" OR progress OR reduce OR reduced OR reduction OR decline OR declined OR decreasing)'
# DOWN: the counter direction (no improvement, regression, a gap that
# persists, capability without security)
DOWN='(stagnate OR stagnates OR stagnation OR stagnant OR plateau OR plateaued OR regress OR regressed OR regression OR regressions OR worse OR worsen OR worsens OR "no improvement" OR "not safer" OR "less secure" OR "more vulnerable" OR persist OR persists OR persistent OR gap OR "trade-off" OR tradeoff OR "at the cost" OR "more capable")'

# RECENT: the model versions the author chose as relevant at the time of the
# lecture (4 Dec 2026): Claude Fable (every version) and Claude Opus 4.8 to
# 5.5, and OpenAI's GPT-6 series; versions only, never a bare family name.
# Versions and dates from Anthropic2026ReleaseNotes (Opus 4.8 28 May, Fable 5
# 9 Jun, Opus 5 24 Jul, Fable 5.1 1 Sep, Opus 5.5 22 Sep, Fable 5.2 9 Nov
# 2026), OpenAI2026ChatGPTNotes and OpenAI2026ModelNotes (GPT-6 Astra 3 Sep,
# GPT-6 Sol and Luna 22 Sep, GPT-6.1 Sol 29 Sep, GPT-6 in ChatGPT 7 Oct,
# GPT-6 Pro by 16 Oct, GPT-6.1 Terra 26 Oct, GPT-6 Rosalind 30 Oct, GPT-6.2
# Astra and Sol 17 Nov 2026); see the provenance blocks in
# insecure-code-newer.bib.  Spellings: the names, the vendors' API ids and
# the variants authors use in the abstracts of the session (counted
# 2026-12-04: "Claude Opus 5.5", "Opus 5.5", "claude-opus-4-8", "Fable-5",
# "GPT-6-Astra", "GPT6", "gpt-6.1-sol", ...).  A phrase such as "Opus 5"
# also matches "Opus 5.5" where the database splits the number; the longer
# names are listed for databases that keep "5.5" as one token.
RECENT='("Opus 4.8" OR "Opus-4.8" OR "opus-4-8" OR "Claude 4.8 Opus" OR "Opus 5" OR "Opus-5" OR "claude-opus-5" OR "Claude 5 Opus" OR "Opus 5.5" OR "Opus-5.5" OR "opus-5-5" OR "Claude 5.5 Opus" OR "Fable 5" OR "Fable-5" OR "claude-fable-5" OR "Claude 5 Fable" OR "Fable 5.1" OR "Fable-5.1" OR "fable-5-1" OR "Claude 5.1 Fable" OR "Fable 5.2" OR "Fable-5.2" OR "fable-5-2" OR "Claude 5.2 Fable" OR "GPT-6" OR "GPT6" OR "GPT 6" OR "gpt-6" OR "GPT-6.1" OR "GPT6.1" OR "GPT 6.1" OR "gpt-6.1" OR "GPT-6.2" OR "GPT6.2" OR "GPT 6.2" OR "gpt-6.2")'

declare -A Q
# First pass (4 Dec 2026, author's redirect): the named recent models with
# security and code; vendors' documents for exactly these models; the
# improvement and worsening words only beside the subject-only queries.
Q[N1]="$RECENT AND $SEC AND $OBJ"
Q[N2]="$RECENT AND $SECCODE"
Q[N3]="$RECENT AND $VEND"
Q[NU1]="$RECENT AND $SEC AND $OBJ AND $UP"
Q[NC1]="$RECENT AND $SEC AND $OBJ AND $DOWN"
# Repair after `sessions check` (4 Dec 2026): a Portuguese study of web
# applications built by Claude Code with Opus 5.5 and Codex with GPT-6.1
# Sol (doi 10.63330/sasciencesv6n2-328) was in no answer, since its
# abstract has no English security word.  NR1 adds the Portuguese and
# Spanish words for security and vulnerability.
SECPTES='(segurança OR seguridad OR vulnerabilidade OR vulnerabilidades OR vulnerabilidad OR inseguro OR insegura OR "código seguro")'
Q[NR1]="$RECENT AND $SECPTES"
Q[S1]="$A AND $SEC AND $GEN AND $OBJ"
Q[S2]="$A AND $SEC AND $OBJ AND $GENS"
Q[S3]="$NAMED AND $SEC AND $GEN AND $OBJ"
Q[S4]="$AGENT AND $SEC AND $AOBJ"
Q[S5]="$A AND $SECCODE AND $EVAL"
Q[S6]="$VEND AND $VOBJ AND $SEC"
Q[U1]="$A AND $SEC AND $OBJ AND $GENS AND $UP"
Q[C1]="$A AND $SEC AND $OBJ AND $GENS AND $DOWN"
Q[C2]="$A AND $SEC AND $GEN AND $OBJ AND $DOWN"
Q[C3]="$NAMED AND $SEC AND $GEN AND $OBJ AND $DOWN"
Q[C4]="$AGENT AND $SEC AND $AOBJ AND $DOWN"
# Repair after `sessions known`: Meta's Muse Spark report (found by the
# vendor web search W4) was in no answer, because its abstract says
# "Cybersecurity" but none of the SEC words.  R1 asks for vendors' reports
# on cyber risk or code security without the SEC block; CR1 is its counter.
CYB='(cybersecurity OR cyber OR "code security" OR "secure code" OR "insecure code" OR "secure coding")'
Q[R1]="$VEND AND $CYB"
Q[CR1]="$VEND AND $CYB AND $DOWN"
# Repair after `sessions check`: a comparison of the security patterns of
# human and LLM implementations (arXiv 2607.12524) was in no answer, since
# its abstract names the code as "implementations" and "output", not with a
# GEN verb.  GEN2 holds the nouns for what a model writes (suggestions,
# completions, implementations, outputs, snippets); R2 replaces GEN by GEN2.
GEN2='(implement OR implements OR implemented OR implementation OR implementations OR output OR outputs OR snippet OR snippets OR suggestion OR suggestions OR completion OR completions OR "AI-written" OR "LLM-written")'
Q[R2]="$A AND $SEC AND $GEN2 AND $OBJ"
Q[CR2]="$A AND $SEC AND $GEN2 AND $OBJ AND $DOWN"
ORDER="N1 N2 N3 NU1 NC1 NR1"
# The earlier 2025-2026 queries, on hold: S1 S2 S3 S4 S5 S6 U1 C1 C2 C3 C4 R1 CR1 R2 CR2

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
  # shellcheck disable=SC2086
  scholar search "${Q[$l]}" -n "${SESSION:-insecure-code-recent}" -l 0 -y "${YEARS:-2026-}" \
    --in title-abstract $PROVS -f csv > "$OUT/$l${SUFFIX}.csv" 2> "$OUT/$l${SUFFIX}.err"
  echo "    exit $? $(grep -m1 '^# Results' "$OUT/$l${SUFFIX}.csv")" >&2
done
