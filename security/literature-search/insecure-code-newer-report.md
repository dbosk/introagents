# insecure-code-newer: How secure is the code that the models of late 2026 write, and is it more secure than before?

Status: report of 2026-12-04. Screened by a language model (tier 1, rest
sample) and an AI agent (keeps, named and cited studies, counter sample);
awaiting human review. New sources are cited by the keys in
`insecure-code-newer.bib`; every entry has a provenance block with
verbatim quotes and `% SCREENED-BY: agent (awaiting human review)`.
Reused keys: `SantosdeMoura2026Newer`, `Zhao2026VibeCoding`,
`Cannavale2026Smarter`, `Bhatt2023CyberSecEval` (in `insecure-code.bib`;
further quotes for Santos are in a comment block in
`insecure-code-newer.bib`), `Anthropic2026ReleaseNotes`,
`OpenAI2026ModelNotes` (in `known-items.bib`).

Question, from the author's note of 4 Dec 2026 on `ex:code` (third
bullet, "Newer models do better, and not enough to skip checking"): do
Claude Opus 5.5 (22 Sep 2026), Claude Fable 5.2 (9 Nov 2026) and GPT-6.2
(17 Nov 2026) write much more secure code, and are there newer results,
also from Anthropic or OpenAI? Treated as a hypothesis, searched in both
directions. Sub-questions: (1) what the model vendors report; (2) what
2025-2026 studies comparing model generations find; (3) what has been
measured for Opus 5.5, Fable 5.2 and GPT-6.x, and when.

## Answer for the deck

**Answer.** Better, but far from secure. On every benchmark that was run
on both the models of 2025 and those of late 2026, the newer models write
secure code more often; and they still fail about a quarter of simple
single-weakness completions and about half of their working patches on
realistic agent tasks. The evidence on Opus 5.5, Fable 5.2 and the GPT-6
models comes only from security-tool vendors' posts; no research paper
and no model vendor has measured the security of their code, and nothing
was found for GPT-6.2.

**Strength.** Moderate for "newer is better on the same benchmark"
(four independent tool vendors and one longitudinal preprint agree in
direction). Weak for any specific rate for the late-2026 models (vendor
posts, own benchmarks, revised between posts, partly inflated by
memorised solutions). Strong for "not enough to skip checking" (every
source, in both directions, leaves a large insecure share).

### Findings per model generation

| Generation | What was measured | Sources |
|---|---|---|
| 2021-2024 (previous chapter) | 25-40 % of programs vulnerable; more capable coders more prone to insecure suggestions (2023) | insecure-code chapter; Bhatt2023CyberSecEval |
| 2024-2025 (GPT-4o, Claude 3.5, o3-mini, DeepSeek-R1, Gemini 2.0) | Chrome extensions vulnerable 18-50 %; reasoning models worse (peer-reviewed, ICSE 2026) | Liu2026Chrome |
| Late 2025 (GPT-5, Sonnet 4.5, Opus 4.1) | Veracode 80 completions: GPT-5 Mini 72 %, Sonnet 4.5 50 %, Opus 4.1 49 % secure | Veracode2025October |
| Early 2026 (Opus 4.6, GPT-5.4, Gemini 3.1 Pro, Muse Spark, Opus 4.7, GPT-5) | Endor agent league 4.5-17.3 %; Meta CyberSecEval 54-70 % of snippets without known insecure patterns; DualGauge best below 15 % secure and correct (GPT-5 14.8 %, Opus 4.7 10.2 %, Python); GPT-5.5 Java API misuse 36.6 % vs Llama-3.3 58.5 %; GPT-5.4 nano 3 vulns vs developers 2 on SWE-bench | EndorLabs2026League, Meta2026MuseSpark, Patir2026DualGauge, Lu2026JavaAPI, Sajadi2026Patches |
| Mid 2026 (GPT-5.6 Luna/Terra/Sol, Gemini 3.7 Flash, Fable 5, Opus 4.8, Opus 5) | Santos: newer safer in absolute terms, gap not closed, OpenAI's newest stage does not narrow it; LSCBench best 25.1 % (Fable 5); SOC 2 conformance 47-88 %, model choice mattered least; vibe-coded apps 91 % vulnerable, Sol no better than Terra at not reintroducing | SantosdeMoura2026Newer, Wu2026LSCBench, Sethi2026SOC2, Deng2026VibeApps |
| Late 2026 (Opus 5.5, Fable 5.1/5.2, GPT-6 Sol/Astra, GPT-6.1 Sol) | Veracode: Opus 5.5 and GPT-6-Sol 73 %, average 56 -> 62 %, gain mostly XSS; Endor: Opus 5.5 33.5 % (52.5 % with recalled solutions), GPT-6 Astra 34.6 %, GPT-6.1 Sol 34.1 %, Fable 5.2 35.8 % (Fable 5.1 36.9 %); Semgrep: Opus 5.5 54.8 % on SusVibes, 53 % of solutions near-identical to project code; Sonar: vulnerability density 446 -> 281 -> 248 per mLOC Fable 5 -> 5.1 -> 5.2, GPT-6 Astra 10 % below GPT-5.6 Sol | Veracode2026Fall, EndorLabs2026Opus55, EndorLabs2026GPT6, EndorLabs2026Fable52, Semgrep2026Opus55, Sonar2026Fable, Sonar2026GPT6Astra |

### What covers Opus 5.5, Fable 5.2 and GPT-6.x

- No peer-reviewed paper and no preprint found tests Opus 5.5, Fable 5.2 or
  any GPT-6 model. The newest models in a research paper are Claude Fable 5
  and GPT-5.6 Sol (Wu2026LSCBench), with Opus 5 and Opus 4.8
  (Sethi2026SOC2).
- The system cards of Opus 5.5, Fable 5.2 and GPT-6.2 measure finding and
  exploiting vulnerabilities, not the security of code the model writes
  (Anthropic2026Opus55Card, Anthropic2026Fable52Card,
  OpenAI2026GPT62Card). The only vendor that reports a secure-code
  measurement is Meta, for models of early 2026 (Meta2026MuseSpark).
- Measurements of the late-2026 models: Veracode (Opus 5.5, GPT-6-Sol),
  Endor Labs (Opus 5.5, Fable 5.1/5.2, GPT-6 Astra, GPT-6.1 Sol), Semgrep
  (Opus 5.5), Sonar (Fable 5/5.1/5.2, GPT-6 Astra). All are security-tool
  vendors' blog posts on their own benchmarks.
- **GPT-6.2: nothing found.**

### The vendor results and their caveats

- Not peer reviewed; published within days or weeks of each release.
- Each comes from a company that sells tools to check generated code, so
  the conclusion "generated code needs checking" is in its interest.
- Endor revises its figures between posts (Fable 5.1: 36.9 and 37.4 %;
  Opus 5: 32.4 and 37.4 %).
- SusVibes-based scores are inflated by memory: Semgrep found 53 % of
  Opus 5.5's solutions near-identical to the projects' code; Endor's score
  for Opus 5.5 falls from 52.5 to 33.5 % when recalled solutions are
  removed.
- Veracode's gain is concentrated in one weakness (cross-site scripting);
  "the other three CWE categories barely moved".
- Benchmarks differ (static analyser on short functions, hidden tests on
  repository patches, rubric of controls); only changes within one
  benchmark are read.

### Proposed replacement for `ex:code` (contents.nw, now at line ~2521)

The brief's line numbers (2436-2491) have shifted: the example is at
contents.nw:2521, the third bullet at 2530-2531, and the paragraph "On the
third point ..." at 2562-2569. Proposed (not applied):

Bullet:

```latex
      \item Newer models do better, and not enough to skip
        checking\autocite{SantosdeMoura2026Newer,Veracode2026Fall,EndorLabs2026Opus55}.
```

Paragraph (five sentences):

```latex
On the third point, a comparison of 32 models up to those of summer 2026,
which has not yet been through peer review, found that
\enquote{\textins*{n}ewer models do become safer in absolute terms,
although no family closes the gap}\autocite{SantosdeMoura2026Newer}, the
gap being that between code that works and code that is also secure.
No research study has yet tested the models current at the lecture,
Claude Opus~5.5, Claude Fable~5.2 or GPT-6.2
(\cref{insecure-code-newer:chapter}), and their makers' system cards
measure how well the models find and exploit vulnerabilities, not how
secure the code they write
is\autocite{Anthropic2026Opus55Card,Anthropic2026Fable52Card,OpenAI2026GPT62Card}.
The only measurements of them come from companies that sell security
tools: on 80 small tasks, Opus~5.5 and a GPT-6 model passed the security
check 73\% of the time, against about half for Anthropic's models a year
earlier\autocite{Veracode2026Fall,Veracode2025October}, and coding
agents with Opus~5.5, Fable~5.2 or GPT-6 Astra left code that both worked
and was secure on about a third of real tasks, against under a fifth early
in
2026\autocite{EndorLabs2026League,EndorLabs2026Opus55,EndorLabs2026Fable52,EndorLabs2026GPT6}.
So the newest models are clearly better on these tests, and still get
about a quarter of the small tasks, and about half of their working
patches on the real ones, wrong on
security\autocite{Veracode2026Fall,EndorLabs2026Opus55,EndorLabs2026Fable52,EndorLabs2026GPT6}.
Better is not the same as safer, either: an earlier comparison found that
\enquote{\textins*{m}odels that are more capable at coding tend to be more
prone to insecure code suggestions}\autocite{Bhatt2023CyberSecEval}, and
in 2026 scale and extended thinking still \enquote{do not reliably improve
joint performance}\autocite{Patir2026DualGauge}.
```

To build: add `\addbibresource{literature-search/insecure-code-newer.bib}`
to `preamble.tex` and, in `search-appendices.tex`:

```latex
\searchchapter{insecure-code-newer}%
  {Is the code of the newest models more secure?}
```

## Search protocol

- Session `insecure-code-newer` (scholar), 4 Dec 2026, through the KTH
  tunnel (`SCHOLAR_PROXY=socks5h://127.0.0.1:1081`); `-l 0`,
  `-y 2025-2026`, `--in title-abstract`. 94 current searches, 4 retired
  (OpenAlex searches capped at 10,000, replaced by per-year splits).
  42,141 records (40,039 unique works after merging).
- Query strings: `insecure-code-newer-queries.sh` (S1-S6 support, U1
  improvement, C1-C4 counter, R1/CR1 and R2/CR2 repair pairs).
- Provider health: DBLP served an anti-bot page (not searched); S2 key
  quota exceeded (HTTP 429) for most of the day, four retries, last at
  15:47 still 429; arXiv failed on every long query (a short test query
  returned 14; C3 sent alone failed with HTTP 500), so its zeros are
  failures (of the 11 arXiv cells counted as failed, the session records
  4 with an HTTP error and 7 with 0 hits); OpenAlex
  split by year at its 10,000 ceiling, and every year-split cell is
  incomplete, 16 to 470 records short of the total OpenAlex reported
  (S1 2026: 9,958 of 10,428).

Hits per query and database (also table `insecure-code-newer:queries`):

| Query | S2 | OpenAlex | Scopus | WoS | IEEE | arXiv |
|---|---|---|---|---|---|---|
| S1 | 7,666 | 4,820 of 4,848 + 9,958 of 10,428 | 4,845 | 2,445 | 4,174 | failed |
| S2 | 1,000 of 8,038 | 5,433 of 5,460 + 9,743 of 9,779 | 3,083 | 2,030 | 3,471 | failed |
| S3 | failed | 2,801 | 790 | 398 | 650 | 821 |
| S4 | 3,000 of 6,807 | 4,103 of 4,119 + 9,551 of 9,598 | 1,086 | 474 | 1,124 | 3,162 |
| S5 | failed | 658 | 261 | 166 | 154 | failed |
| S6 | failed | 1,787 | 562 | 321 | 305 | 144 |
| U1 | 4,485 of 4,489 | 8,594 | 1,268 | 1,079 | 1,859 | failed |
| R1 | 870 | 1,810 | 519 | 254 | 375 | failed |
| R2 | failed | 3,452 of 3,478 + 7,156 of 7,186 | 2,772 | 1,449 | 2,777 | failed |
| C1 | 3,594 | 4,434 | 690 | 504 | 827 | failed |
| C2 | 3,108 of 3,109 | 3,982 | 944 | 499 | 876 | failed |
| C3 | 556 | 740 | 155 | 79 | 147 | failed |
| C4 | 2,763 | 3,474 | 265 | 108 | 286 | failed |
| CR1 | failed | 662 | 168 | 105 | 114 | 25 |
| CR2 | 1,999 of 2,073 | 2,927 | 547 | 333 | 598 | failed |

- Known studies: 18 named before the screen; 17 returned by the queries;
  Meta's Muse Spark report only by repair query R1 (its abstract says
  "Cybersecurity", none of the security words). 18 of 18 in the session.
- Check by meaning: OpenAlex semantic search, six questions x 50 works
  (`insecure-code-newer-runs/check/`). Gaps: pre-2025 work, other fields,
  two Spanish/Catalan papers (queries were English only), and arXiv
  2607.12524 (no writing verb) -> repair pair R2/CR2.
- Forward chaining (OpenAlex): Bhatt2023CyberSecEval 240, Zhao 54, Santos
  0, Cannavale 1 citing works of 2025-2026; S2 answered none and a rate
  limit. 95 of 108 security-titled citing works were in the session; the
  13 others are offensive security, refusal, developers' challenges,
  repair of network software, one Portuguese paper.
- Web searches (vendors' documents and measurements; full list with
  queries, dates and outcomes in `insecure-code-newer-runs/web-searches.md`,
  page texts in `insecure-code-newer-runs/web/`): W1-W3 and F1-F2 system
  cards (Anthropic, OpenAI); W4 Meta; W5 OpenAI secure-code evaluations
  (none); W6 Anthropic research (none on generated code); W7 Google
  (Gemini card, no secure-code figure used); W8 Veracode; W9 Fable 5.2 /
  GPT-6.2; W10 support direction, no source named; W11 Opus 5.5; W12 GPT-6.

## Screening

- Tier 1: records at place <= 100 in a relevance-ordered answer: 2,354.
  Abstracts looked up by `scholar enrich` (twice) and three by hand
  (OpenAlex, none found). Classified by `scholar llm classify`
  (anthropic/claude-sonnet-5-5, zero-shot, research context in
  `insecure-code-newer-screen/context.txt`, logs `classify-*.log`).
- Result: 252 kept (232 qualifying, 13 supporting, 7 adjacent), 2,102
  discarded: off-topic 857, detection-only 441, no-evidence 222,
  attack-on-model 221, no-security-outcome 178, new-technique 129,
  no-abstract 36, user-study 18.
- Agent: read the title and the model's reason of every keep and the 21
  lowest-confidence discards; read the abstracts of those comparing model
  generations or testing 2026 models, and the full texts of the cited
  ones. Recorded agent decisions for 18 cited records (tags
  `cited-generations`, `cited-newest`, `cited-vendor`) and Sethi2026SOC2
  (first recorded as outside tier 1; it is inside, arXiv S3 place 81, see
  "Later corrections"; the one cited keep outside tier 1 is Meta's Muse
  Spark report, returned only by repair query R1); corrected 3 tags (the model copied theme tags onto
  two uncited records; one Zenodo copy kept without an abstract, copy of
  the arXiv record whose abstract was read). No verdict overturned.
- Rest sample: 60 of 39,786 pending records outside tier 1 (seed
  20261204, id `2026-12-04T14:31:37+00:00/rest/seed=20261204/8b03440d0260`):
  0 of 59 bearing, 1 no-abstract; 95 % modified Wilson 0-6.1 %
  (`scholar sessions tier-sample --report`). Of the rest, 5,151 records
  were placed only in answers not ordered by relevance (S2 bulk etc.).
- Counter sample: 60 of 11,690 pending records outside tier 1 that a
  counter-query (C1-C4, CR1, CR2) returned (seed 20261205, Python
  `random.sample` over ids sorted; `insecure-code-newer-screen/counter-sample.tsv`),
  screened by the agent: 0 of 55 judged bearing (Wilson 95 % 0-6.5 %),
  5 no-abstract; 46 off-topic, 4 attack-on-model, 3 no-security-outcome,
  2 detection-only.
- 114 of the 252 tier-1 keeps were returned by at least one counter-query.
- Hit table: `insecure-code-newer-full.tex` (4 Dec: 14 cited, 10
  supporting, 202 qualifying rows; regenerated 15 Dec with scholar main
  6910540, which fixes dbosk/scholarcli#765: 28 cited, 3 of them
  supporting and 16 qualifying, plus 10 supporting and 197 qualifying
  rows; the bib now cites more works the session holds, 9 of them
  unscreened in this session; regenerated 17 Dec with scholar main
  ca8437a, which adds each decision's reason and themes and counts every
  cited work: 29 cited, 3 supporting, 16 qualifying, 9 not yet screened
  and 1 discarded, plus 207 more kept, 10 supporting and 197
  qualifying), from

  ```
  scholar sessions export insecure-code-newer -f table --bearing-only --lang en \
    --label insecure-code-newer:hits-table --track "Security of code from newer models" \
    --theme "cited-generations=comparison of model generations" \
    --theme "cited-newest=newest models in research" \
    --theme "cited-vendor=vendor's own measurement" \
    --cited-from literature-search/insecure-code-newer.bib \
    --cited-from <the four reused entries of insecure-code.bib: SantosdeMoura2026Newer,
                  Zhao2026VibeCoding, Cannavale2026Smarter, Bhatt2023CyberSecEval> \
    -o literature-search/insecure-code-newer-full
  ```

## Counter-direction

Found and cited: Santos (OpenAI's newest stage does not narrow the gap;
regressions on memory and integer weaknesses), Cannavale (marginal gains,
stagnation, regressions; abstract only), Patir/DualGauge (scale, thinking,
specialisation do not reliably help), Liu (reasoning models worse),
Mansour (no progress Dec 2025 -> May 2026; abstract only), Deng (Sol not
better than Terra), Endor (Fable 5.2 not better than 5.1), Veracode (gain
mostly in XSS). Supporting the hypothesis: Lu (GPT-5.5 vs Llama-3.3),
Sajadi (GPT-5.4 nano near developers; abstract only), Kraishan (agent PRs
fewer security smells than human code), and every tool-vendor series.

## Limitations

- No independent measurement of the late-2026 models; nothing on GPT-6.2.
- S2 cells failed or incomplete for 10 queries (5 failed: S3, S5, S6, R2, CR1; 5 incomplete: S2, S4, U1, C2, CR2); arXiv failed on all long
  queries; DBLP not searched; S1-2026 on OpenAlex lost ~470 records to the
  ceiling; English only.
- Records outside tier 1 counted and sampled, not screened.
- Closed access, read in abstract only: Cannavale2026Smarter (ICSME),
  Sajadi2026Patches (ACM 403), Mansour2026WebCode (IEEE, no copy).
- Screening by a language model and an agent; no human review of this
  run (the author later reviewed twelve decisions of the full-text run,
  below).

## Left out (could not be verified)

- Any rate for GPT-6.2 (no measurement found).
- A claim that the system cards' cyber evaluations imply secure code
  generation (they measure a different thing; not claimed).
- A post-quantum migration study (arXiv 2512.12989) with exploratory
  trials of GPT-6 Astra and Fable 5.1 measures interoperability, not
  security; discarded as no-security-outcome and not used.

## Bib checks

- `scholar prov check literature-search/insecure-code-newer.bib --quotes --metadata`:
  27 entries, 0 errors; quotes 37 found, 33 not checked (web pages, no
  cached text); metadata 4 agree, 23 not checked (no DOI or arXiv DOIs).
- `check_provenance.py --quotes` with every text given (cached PDFs and
  `insecure-code-newer-runs/web/*.txt`): OK.
- `check_quotations.py` on the chapter against insecure-code-newer.bib,
  insecure-code.bib, known-items.bib: 0 quotations not found.

## Narrowed run, 4 December 2026 (session `insecure-code-recent`)

Written by the orchestrator from the agent's final message (the agent
could not write report files).

**Scope.** Daniel narrowed the question on 4 December: work published in
2026 on the models he named as current (RECENT: every Claude Fable
version and Claude Opus 4.8 to 5.5, from Anthropic2026ReleaseNotes; the
GPT-6 series, from OpenAI2026ChatGPTNotes and OpenAI2026ModelNotes;
GPT-6.1 Sol and GPT-6 Pro dated by the nearest date heading). Queries
N1, N2, N3, NU1, NC1 and the repair NR1 (Portuguese and Spanish security
words) are in `insecure-code-newer-queries.sh`; the generic queries of
the broad run (S1-CR2) are on hold.

**Screen.** 236 records (234 distinct works), all screened, no tiers.
Kept 11 (10 studies): supports 2 (Xing2026Comments,
Beknazarov2026NotAll); qualifies 8 (Wu2026LSCBench, Sethi2026SOC2,
Nascimento2026WebAgents and its data record, Annadurai2026Skill,
Surikov2026Pipeline, Slesarev2026Leakage, Sharma2026YUL); adjacent 1
(Chen2026VeriHarm). Discarded 225: off-topic 102, no-security-outcome
50, attack-on-model 39, detection-only 18, no-evidence 11,
new-technique 4, no-abstract 1. NC1 returned 51 records with 1 keep
(Slesarev); NU1 54 with 2 keeps. Known studies returned: 3 of 20
(Wu, Sethi, Nascimento after NR1); the other 17 name no RECENT model.
IEEE failed on N3 and NU1 (daily quota): to be rerun.

**Borderline discards left as the model decided.**
- V3AST: Opus 4.8 with Claude Code caused harm on 20.9 % of tasks; it
  measures harmful actions, not code (attack-on-model). VeriHarm, which
  measures the same kind of thing, is kept only as adjacent and named in
  one sentence; neither carries the answer.
- PQCMigrate and PQCImplement: GPT-6.2 Sol and GPT-6.1 Sol graded on
  functional tests only (no-security-outcome).

**Caveats.** YUL counts stale dependency versions, not known
vulnerabilities. Slesarev's labels are provisional by the authors'
account. The journals of Nascimento (South American Sciences) and
Slesarev (IJCA) were not vetted. Xing2026Comments is a weak source: the
author's name differs between cover and title page and the OpenAlex
abstract describes another study than the PDF; only the PDF is used.

**Out of scope after the narrowing** (kept in the bib as the record of
the broad run): Veracode2026GPT56, Meta2026MuseSpark,
EndorLabs2026League, EndorLabs2026Opus47, Patir, Deng, Yu, Lu, Liu,
Sajadi, Kraishan, Mansour. Veracode2025October was removed.

**Correction to the broad run's chapter.** It said that no paper tests
Opus 5.5; Sharma2026YUL (arXiv 2611.23314) does, and was among the
broad run's tier-1 keeps.

**Checks.** `scholar prov check --quotes --metadata`: 34 entries, 0
errors (51 quotes found, 42 not checked). check_provenance.py with every
text: no errors. check_quotations.py on the chapter: 0 not found. arXiv
and Zenodo metadata checked by hand (one name corrected: Xinyu Zhu).

**Progress, 16:00-17:15.** NR1 added (totals, then full run); known
studies 3 of 20; screening context set; enrich, then llm classify in 3
batches; the agent reviewed the screen and read 10 full texts (scholar
pdf fetch through the tunnel; Beknazarov's .docx with curl); bib,
chapter, export, checks; tunnel closed.

**Applied in contents.nw** (orchestrator): the third bullet of ex:code
and a new fourth bullet; the paragraph "On the third point" rewritten
from this chapter.

## Why the broad run did not surface the named-model papers

Asked by Daniel on 4 December ("we want to investigate why these didn't
turn up on our earlier searches"). Done by the search agent, read-only
on both sessions; written here by the orchestrator from its message.
Scripts and data: `insecure-code-recent-runs/miss/` (miss.py, blocks.py,
miss-rows.json, d-blocks.json, explain-miss outputs).

**Diagnosis.** No database fault hid a kept paper. The broad run missed
the named-model papers through its tiering, its sample of the rest, its
query design and language.

Every record of `insecure-code-recent` was traced to `insecure-code-newer`,
with copies of one work under different ids (hash and DOI) merged first;
a first pass without the merge misclassified two kept studies. Tier
membership agrees with scholar's own `--top 100` screen sheet (2,354
records).

| Class | Records | Kept here (studies) | Status in the broad run |
|---|---|---|---|
| A: in tier 1 (place at most 100 in a relevance-ordered answer) | 14 | 4: Sethi (SOC2), Wu (LSCBench), Surikov, Sharma (YUL) | same verdict in both runs (4 kept, 10 discarded) |
| B: in the broad session, outside tier 1 | 115 | 4: Xing, Annadurai, Slesarev, Beknazarov | 113 never screened; 2 drawn into the rest sample and discarded |
| C: only in answers not ordered by relevance | 0 | 0 | |
| D: not in the broad session | 107 | 1 (and its data record): Nascimento | |

**Class B.** Best places 116 to 7,271, median 765. The four kept studies
stood at places 116, 295, 374 and 525 in the broad OpenAlex answers (S3
for three, C3 for Slesarev), in answers of 740 (C3) to 2,801 (S3) records; in
N1, which requires the model names, they stand at 34, 26, 97 and 23. The
expected number of class-B records in the rest sample of 60 of 39,786 is
60 x 115 / 39,786 = 0.17; of the four kept ones, 0.006. The sample's
"0 of 59 bearing, at most 6.1 %" was true and said nothing about them.
Why the ranking scored them as it did cannot be shown; only the places.
A later read-only count by the agent shows the ranking did not penalise
the model names: the broad session holds 148 records naming a RECENT
model (plain word match; an earlier count said 134), 17 in tier 1 and
131 outside it (129 never screened, 2 in the rest sample, expected
60 x 131 / 39,786 = 0.20 there). Their median best place was 630
against 1,571 for all broad records, and 11.5 % were in tier 1 against
5.6 %; but the tier-1 keeps had a median best place of 23.5. The cut at
place 100 missed them, not a penalty on model names.

**Class D, causes** (plain word match of the stored title and abstract
against each block of the broad queries; a record may have several; the
databases match more than the stored text, so this approximates):

| Cause | Records |
|---|---|
| no security word (SEC block) | 97 |
| no agent word (S4) | 71 |
| no verb of writing (GEN, required by S1 and S3) | 70 |
| no object (OBJ) | 50 |
| no model or tool word (A) | 4 |
| abstract in Portuguese or Spanish | 6 |
| year 2027, outside the broad filter | 1 |
| no abstract | 1 |
| database fault (OpenAlex cap or dropped records, S2 429, arXiv) | 0 |

None of the 107 passes every block of any broad query. By the narrowed
query that found them: 84 only by N3 (vendor-document words, almost all
off-topic), 17 by N1, NU1 or NC1, 6 by NR1. `scholar sessions
explain-miss` on OpenAlex confirmed the exclusion by blocks for the two
kept class-D records: Nascimento is excluded by more than one block in
17 of 19 OpenAlex searches and by the SEC block (once with the year
filter) in the other two; VeriHarm, in the tool's own tally of 19
OpenAlex searches, by a single group in 7, by a group and the year filter
in 3, and by more than one group in 9.

**Examples.**
1. Xing (Opus 5.5): B. S3 OpenAlex place 116, S1-2026 place 873; N1 place 34.
2. Beknazarov (Opus 4.8): B. S3 place 525; N1 place 23. Points the other way (few weaknesses).
3. Sharma (YUL, Opus 5.5): A. Kept in the broad tier (S4 arXiv 25, S4-2026 OpenAlex 68) but not cited; the broad chapter then said that no paper tests Opus 5.5, which was wrong.
4. Nascimento (Opus 5.5, GPT-6.1 Sol): D, language. SEC and GEN fail on the Portuguese abstract; the check by meaning caught it and the NR1 repair returns it.
5. VeriHarm: D, no security word ("harm", "safety"); now discarded as agent-harm.

**General lessons** (turned into the backing-claims skill):
- A top-K tier of a broad query cuts at a place, not at relevance to a
  narrower sub-question. A small group of relevant works can rank above
  the average record and still below the cut. A sub-question with its
  own vocabulary needs its own query that requires that vocabulary.
- A random sample of the rest estimates a share; it cannot find rare
  records (expected 0.006 hits for 4 relevant studies among 39,786).
- Every AND block is a filter: extra blocks (a verb of writing,
  comparison or agent words) drop works that state their subject in
  other words.
- Blocks of English words miss non-English abstracts; the check by
  meaning caught the one here.
- A miss analysis merges copies of one work under different ids before
  counting.

**Specific to this question or to providers.** The 84 N3-only records;
the one 2027 record; IEEE's quota running out on 4 December (recorded as
failed). The apparent fault in IEEE's handling of the long name list did
not recur on 5 December: RECENT alone 9 records, RECENT AND SEC 2 (with
the record whose title has "Security"), the Claude and GPT-6 halves 8
and 1; the 4 December zeros came as the quota ran out, and their cause
is not known. Rerun counts: N1 1, NU1 1 (one record already screened),
the others 0; three answers were first served from scholar's cache of
4 December and were fetched again live. S2 429s and the OpenAlex cap played no part in these misses.

**Later corrections by the agent.** Sethi's FOUND-VIA said "outside tier
1"; it was in tier 1 (arXiv S3 place 81). VeriHarm and V3AST (Feng2026V3AST,
new entry) both discarded as agent-harm after reading their full texts,
and named with their figures in one paragraph of the results.

**The full-text run's unscreened rest, searched for the names (6 Dec).**
`scholar sessions grep insecure-code-recent-fulltext "<RECENT as a
Boolean OR list>" --status pending` over the 11,455 pending records:
988 matched (974 in the abstract, 8 abstract and title, 3 full text
only, 2 abstract and full text, 1 title), 1 absent, 10,466 unknown
(10,463 no cached PDF, 3 PDF text not extracted). The 988 classified
with `scholar llm classify ... --ids <chunk> -n 10 -m
anthropic/claude-sonnet-5-5`, zero-shot as before (no human
examples), in 99 chunks of 10. A first run with chunks of 50 was
refused by the Anthropic API (`stop_reason: refusal`, category
`cyber`, raised by llm-anthropic as `ClaudeRefusal`); no decision was
applied. No chunk of 10 was refused; one chunk returned answers
without confidence twice and was rerun. The model kept 3; the agent
read and discarded them: VeriHarm-Bench (arXiv 2611.03575; agent-harm,
as in the narrowed screen), TickBench (zenodo 21272054, a software zip;
its sample results cover only the human reference and a walkthrough
adapter, no result for the claude-fable-5 submission;
no-security-outcome) and Fault Preservation and Repair in Linux Kernel
C-to-Rust Translation (zenodo 24630378, deleted 2026-12-02 with removal
reason "retracted" per the Zenodo API tombstone; new label retracted).
The agent also read the model's reasons for the in-field discards whose
reasons mention code-security measures, and the off-topic ones that
mention security; none was changed. No new keep; the session keeps 16.
Lesson: a stopping rule "fetch the unknown only if the matched records
yield keeps" tests the wrong records, since the matched ones name the
model in the abstract, which the narrowed queries already search; the
gap lies in the records without a full text.

**The rest's full texts, fetched, narrowed and screened (7 Dec).**
Scripts and outputs: `insecure-code-recent-runs/fulltext/fetch/`
(fetch.sh, fetch-2.sh) and `.../fulltext/narrow/` (narrow.sh,
groups.sh, strict.sh, classify-tier.sh and the logs).

- Fetch (`scholar pdf fetch --text`, open routes only) of the 10,466
  records without a text: files for 5,248 of 5,249 arXiv records, 2,674
  of 5,022 other DOIs, 133 of 195 records without a DOI. Of the 10,467
  pending records, 7,699 then had a usable text and 2,768 none (no-pdf
  2,433, title-not-found 249, too-short 75, no-title 10,
  short-document 1).
- narrow.sh (`sessions grep --in fulltext`, names AND specific
  security terms): 5,743 absent, discarded as `no-fulltext-match`.
- strict.sh (four groups of groups.sh: names, strong security term,
  second security sign, model-written code): 244 match all four
  (tier 1), 636 three (tier 2), 1,076 one or two, discarded as
  `weak-fulltext-match` after a read sample held nothing relevant. All
  13 kept records with a usable text match all four groups.
- `scholar llm classify --grep` (scholarcli #544), Sonnet 5.5, batches
  of 50: tier 1 with no example (one in one batch), 3 kept, 241 discarded, 1,073k tokens in and
  60k out (nearly every paper retried for a missing category tag, fixed
  in scholarcli #554); tier 2 with the author's decisions as examples,
  2 kept, 634 discarded, about 1.3M tokens in; one request refused as
  cyber content and split. Recall check: blind second screen of the 13
  kept records with a text, 13 of 13 kept, same categories (same
  model, so not independent).
- The author reviewed five decisions (7 Dec; rechecked 9-10 Dec,
  below): kept Philipp2026Prover
  (qualifies) and Ebner2026SafeJIT (supports; a model discard),
  discarded PM4Py-UCM (a model keep; no category tag yet), confirmed
  Kadam2026BeyondTests (qualifies) and the discard of Foresight-SWE
  (2611.01181).
- The agent (subagents, one per paper, full texts read, quotes
  checked) read the five model keeps and SafeJIT: kept
  AlMamun2026VerifiedK (qualifies, 0.6); discarded the FIPS-to-FPGA
  study (2611.25339; flaws planted or inherited, measures tests and
  reviews: `detection-only`) and Governed Memory (zenodo 22994584; the
  failing code is not attributed to a model: `no-recent-model`). It
  judged Prover and SafeJIT adjacent rather than qualifying or
  supporting; the author's decisions stand and the disagreement is in
  their provenance blocks.
- Cited in the chapter: Philipp2026Prover, Ebner2026SafeJIT (a new
  paragraph, "Code checked by a prover") and AlMamun2026VerifiedK (a
  new bullet, repairs of memory errors); rows in the table of when
  each model was measured; the counter-direction, discussion,
  limitations and conclusion updated.
- Not screened: the 2,768 records without a usable text (1,645 after
  the third fetch, below).
- The author's review in `scholar sessions decide -i` (machine verdicts
  shown, `--show-machine`; script
  `insecure-code-recent-runs/fulltext/narrow/decide-commands.sh`, not
  tracked), 12 papers. Round 1 (9-10 Dec) rechecked the five decisions
  of 7 Dec: Prover kept (qualifies), PM4Py-UCM discarded
  (`insufficient-information`; its only security check is a Bandit
  run), Kadam kept (qualifies), SafeJIT moved from supports to
  qualifies (the model's bugs were found by testing and fuzzing before
  the proof, and the proof's machine model was too optimistic), and
  Foresight-SWE (2611.01181) moved from discarded to kept (qualifies).
  Rounds 2 and 3 (14 Dec): the agent's three decisions confirmed,
  AlMamun2026VerifiedK kept, FIPS-to-FPGA discarded
  (`hardware-related`), Governed Memory discarded (`agent-harm`: the
  agent's behaviour, not its code); of the four borderline discards,
  2609.07754 kept (qualifies; theme `evaluates-secure-use-of-packages`)
  and zenodo.24169185 (`evaluating-harness`), 2608.11234 and 2610.31388
  confirmed. Four of the twelve changed between keep and discard
  against the machine's last decision. The full-text run keeps 21.
- New citations, full texts read by agents (quotes checked again by
  the orchestrating agent): Patel2026CatchOwnBugs (Foresight-SWE: eleven
  models, Opus 5 the only one of the list, best FRR 24.53 %; general
  defects, no security result per model) and
  Shan2026CheckBeforeInstall (pre-registered audit: provenance signals
  opened in 9 of 1,920 trials, no verification command; Fable 5 0 of 50
  in a supplement; not a measure of code or package security). Both are
  cited narrowly, in a new paragraph ("Defects and dependencies that
  nobody asked about"), two rows of the when-table, the
  counter-direction and the discussion. SafeJIT moved from the
  supporting to the qualifying side of the counter-direction.
- Labels the author added without a recorded meaning:
  `no-comparison-between-models`, `more-correctness-than-security`.
- scholar's table export showed a record's first tag rather than its
  category in the reason column (SafeJIT "new-technique", Shan
  "no-security-outcome"), and its caption counts 0 supporting and 0
  qualifying (dbosk/scholarcli#765). On 14 Dec the hits table was
  regenerated with `--theme evaluating-harness="evaluates the harness"`,
  a tag that no cited record carries, so that every row showed its
  category. On 15 Dec, with scholar main 6910540 (which contains the
  fix, PR #771), it was regenerated without the workaround: the same
  reasons in every row, and the caption counts 2 supporting and 19
  qualifying.

**A third fetch, narrowed and screened (7-9 Dec).**
Scripts and outputs: `insecure-code-recent-runs/fulltext/fetch/`
(fetch-3.sh, fetch-3-chunks.sh, chunks/) and `.../fulltext/narrow/`
(narrow-2.sh, strict-2.sh, tier1b-ids.txt, tier2b-ids.txt,
exclude-absent-2.tsv, exclude-tier3-2.tsv, classify-tier1b.log,
classify-tier2b.log).

- Fetch (`scholar pdf fetch --text --session`, open routes only) of the
  2,433 records whose text was unknown for want of a file, with scholar
  e8c2161 and later (#526: Europe PMC's open-access text when no PDF
  comes; #527: OpenAlex's other open copies and the session's preprint
  links after a refusal). Two runs were stopped, for reinstalls of
  scholar, after about 630 records; their rows are lost, their files
  cached. The other 1,807 were fetched in ten chunks: 867 usable texts
  (682 from Europe PMC, 185 PDFs); 937 failed, 782 of them refused by
  the publisher. Claude Code stopped the chunk script twice for low
  memory, each time just after a chunk had finished; the author ran the
  last chunks outside Claude Code.
- Of the 2,768 records without a usable text, 1,123 then had one.
  narrow-2.sh: 576 absent, discarded as `no-fulltext-match`;
  strict-2.sh: 10 match all four groups (tier 1b), 70 three (tier 2b),
  467 one or two, discarded as `weak-fulltext-match` (agent decisions,
  `--without-abstract`: 17 of them have no abstract, the verdict rests
  on the full text).
- `scholar llm classify --grep --no-tools` (scholar 7c5e520, where
  classify reads with tools by default; `--no-tools` keeps the method of
  tiers 1 and 2), Sonnet 5.5, zero-shot: all 80 discarded, 70 as
  `off-topic-false-hit` (51 of them name a model where the authors
  declare their use of AI, by a match on the passages; 10 match
  "insecure"), 8 as `adjacent-subtopic`; lowest confidence 0.6
  (zenodo.23993560, errors in AI-published research). Tokens: 28k in,
  1.2k out (tier 1b); 113k in, 6.4k out (tier 2b).
- Not screened: 1,645 records still without a usable text (no file or
  text 1,283; file without the record's title 272; too short 78; no
  title 10; short document 2).
- Session backup before these decisions:
  `insecure-code-recent-fulltext.json.pre-grep2-20261209T005112Z.bak.gz`.

**The zero of arXiv for NR1, checked 23 December, 14:10.** scholar can
record 0 hits when arXiv refused a request or sent a broken page (scholar
#921). NR1 was therefore sent to arXiv's API directly, whole and in eight
parts by model name: every request was answered (HTTP 200) with 0, while
six of the model names alone return 308. The zero stands. The other arXiv
zeros of this review's broad sessions were already treated as failures.
