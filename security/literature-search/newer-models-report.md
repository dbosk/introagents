# newer-models: Do the findings on who gains from AI assistance hold for newer models?

Status: report of 2026-12-01. Screened by a language model (tier 1) and an
AI agent (named studies, chaining, sample); awaiting human review. Sources
are cited by the keys in `newer-models.bib` (new sources) and
`who-gains.bib` (sources reused from the who-gains chapter). Every new key
has a provenance block with its verbatim quotes and the line
`% SCREENED-BY: agent (awaiting human review)`.

Research question: "Do the findings on who gains from AI assistance hold for
newer models?" Sub-questions: (1) repetitions or follow-ups of the studies
cited in `who-gains-chapter.tex`; (2) within-design comparisons of models of
different generation or capability; (3) tasks moving inside the frontier,
and the pattern of who gains with them. Counter-direction: the pattern is
stable across model versions, or reverses.

## Answer for the deck

**Answer.** Where it has been tested, the levelling finding (the least
skilled gain most on well-defined tasks) has held with newer models, and in
the only experiment that varies model capability within one design it grew
with capability (Merali2024Scaling: per tenfold compute, low-skill
translators cut task time by 21.1 %, high-skill by 4.9 %); a second
experiment found an upgrade (DALL-E 2 to 3) helped the low end of the
outcome distribution most (Jahani2026Prompt). The findings at
the edge of the frontier (expert work, expert slowdown) have not been
re-tested in the same way, but the newer evidence there points to gains
where older models gave none: research reproduction (Aparicio2026Generative
vs its 2024 predecessor), legal work with o1-preview (Schwarcz2026AIPowered
vs Choi2024Lawyering, abstracts only), and the repeated METR developer trial
(Becker2026Changing), whose raw estimates turned from a slowdown into a
speedup but which its authors judge unreliable because of selection.
No study found a reversal (experts now gaining more). The capability effect
itself is qualified: assisted quality flat across model generations
(Merali2025Scaling), productivity not proportional to benchmark gains
(Mozannar2024RealHumanEval), no measurable gain from 2026 model upgrades on
an output measure near its ceiling (Hua2026Higher).

**Strength: weak to moderate.** One experiment isolates model capability
and reports the gradient by prior skill (single-author preprint, translation, models
up to Claude 3.5 Sonnet). The follow-ups change more than the model
(participants, procedures, tasks). The frontier evidence is about models
alone. Most sources are preprints. No study tracks how the pattern of who
gains moves as tasks cross the frontier.

**What the deck may say** (each sentence backed below):

1. "Where newer models have been tested on well-defined tasks, the least
   skilled still gain most" (Merali2024Scaling, DellAcqua2026Cybernetic with
   GPT-4/GPT-4o, Cruces2026Does with GPT-4.1, Tao2026Augmenting with 2025
   models (abstract only); He2026AI: gain similar across
   seniority with 2025-26 tools, observational).
2. "In the two experiments that varied model capability and split the
   result, the better model helped the low end most" (Merali2024Scaling,
   translation; Jahani2026Prompt, image tasks, split by outcome level).
3. "On expert work, newer models give gains where older ones gave none, but
   these comparisons change more than the model" (Aparicio2026Generative;
   Schwarcz2026AIPowered vs Choi2024Lawyering).
4. "The 19 % slowdown of experienced developers was not reproduced with
   late-2025 tools; the repeat could not measure what replaced it"
   (Becker2026Changing).
5. "Measured on models alone, the frontier moves fast" (Kwa2025Measuring:
   time horizon doubling about every seven months; Patwardhan2025GDPval;
   Patel2026Frontier).
6. "Nobody has yet measured how the pattern of who gains moves with the
   frontier."

**Must not say:** that research shows experts now gain more than novices
with newer models (no study found that); that newer models make everyone
equally productive; that the METR repeat shows a speedup of a given size.

**On the Riemann-hypothesis case:** no study in this search concerns a
single expert's research breakthrough with AI; the evidence speaks to
groups of workers on defined tasks. The case remains an illustration, as the
who-gains chapter says.

## Search protocol

**Date and route.** All database searches ran on 2026-12-01 between 08:48
and 09:50 (local time), through the KTH tunnel (`SCHOLAR_PROXY=socks5h://
127.0.0.1:1081`; `scholar providers check` reported "Route: proxy
socks5h://127.0.0.1:1081"). Scopus answered in its COMPLETE view (abstracts,
all authors).

**Providers** (`scholar providers check`, 2026-12-01 ~08:35):

| Provider | Status |
|---|---|
| s2 | rate limited (HTTP 429) at check time; every refused cell was rerun until it answered (bulk search for Boolean `-l 0` queries) |
| openalex | ok (API key; $0.994 daily + prepaid credit) |
| scopus | ok, COMPLETE view |
| wos | ok |
| ieee | ok |
| dblp | http error: non-JSON response (HTTP 202, text/html) -- anti-bot page; not searched |

**An earlier attempt was redone.** A first set of broader queries (more
wordings per facet, e.g. "AI capabilities", "different models", o1/o3)
overloaded OpenAlex ("Your query uses 104 boolean operators ...", HTTP 429
after 1,800 of 11,253), hit Scopus's 5,000-record ceiling and S2 rate limits.
It was discarded unscreened (its session file is kept outside the sessions
directory) and the queries below were rerun from scratch in session
`newer-models`. The redo keeps every concept; it drops the wordings that
matched model-only noise.

**Session.** `newer-models` (scholar 2026-12 build), 12,428 records after
reconciling 2 foldable copies (`scholar sessions reconcile`). The script
`newer-models-queries.sh` holds the concept blocks and runs every label on
the same five providers with `-l 0 -y 2022-2026 --in title-abstract`.

**Concept blocks** (verbatim in `newer-models-queries.sh`):

- A (AI assistance): `("generative AI" OR "large language model" OR "large language models" OR LLM OR LLMs OR ChatGPT OR "GPT-4" OR Copilot OR "AI assistance" OR "AI assistant" OR "AI tools" OR "AI-assisted")`
- B (skill): `(novice OR novices OR experienced OR expert OR experts OR expertise OR skill OR skills OR skilled OR "low-skilled" OR "high-skilled" OR junior OR senior OR tenure OR ability OR "low performers" OR "high performers")`
- C (outcome): `(productivity OR performance OR quality OR speed OR "completion time" OR output OR gains OR earnings)`
- D1 (model generation/capability): `("model generation" OR "model generations" OR "model version" OR "model versions" OR "newer model" OR "newer models" OR "later models" OR "more capable" OR "model capability" OR "model capabilities" OR "stronger model" OR "stronger models" OR "weaker model" OR "weaker models" OR "frontier model" OR "frontier models" OR "reasoning model" OR "reasoning models" OR "scaling law" OR "scaling laws" OR "training compute" OR "model compute" OR "model size" OR "AI progress" OR "model progress" OR "model improvements" OR "improving rapidly" OR "rapidly improving" OR "rapid progress" OR "rapid advances")`
- D2 (replication/follow-up): `(replication OR replicate OR replicated OR replicating OR reproduce OR reproduced OR "follow-up study" OR "follow-up experiment" OR revisit OR revisited OR revisiting OR "earlier study" OR "earlier experiment" OR "previous study" OR "prior study" OR "original study")`
- D3 (frontier): `("jagged frontier" OR jagged OR "technological frontier" OR "capability frontier" OR "inside the frontier" OR "outside the frontier" OR "time horizon" OR "time horizons" OR "task length" OR "longer tasks")`
- MOVE: `(improve OR improves OR improving OR improvement OR advance OR advances OR advancing OR progress OR evolve OR evolving OR shift OR shifts OR shifting OR expand OR expanding OR "over time" OR doubling OR newer)`
- H (people): `(human OR humans OR worker OR workers OR professional OR professionals OR expert OR experts OR occupation OR occupations)`
- A2 (AI, model studies): `("generative AI" OR "large language model" OR "large language models" OR LLM OR LLMs OR "AI models" OR "AI systems" OR "frontier AI" OR "AI agents")`
- EXP: `("human expert" OR "human experts" OR "industry experts" OR "domain experts" OR "human professionals" OR "human baseline" OR "human baselines" OR "expert-level" OR "human-level")`; TIME: `("over time" OR trend OR trends OR doubling OR "model generations" OR "newer models" OR "successive models" OR "frontier models" OR progress)`; WORK: `(task OR tasks OR occupation OR occupations OR work OR "real-world")`
- H2 (people without a skill word; repair R1): `(worker OR workers OR professional OR professionals OR participants OR employees OR consultants OR programmers OR developers OR users OR "knowledge workers")`
- A3, D1B (repair R2): A3 adds `"AI models" OR "coding models" OR "coding agents" OR "AI agents"`; D1B `("model upgrade" OR "model upgrades" OR "upgraded model" OR "model switch" OR "model release" OR "model releases" OR "new model" OR "new models" OR "newer version" OR "benchmark performance" OR "benchmark score" OR "benchmark scores" OR "benchmark improvements")`
- K (counter: stable/reversed): `(stable OR persist OR persists OR persistent OR robust OR consistent OR unchanged OR "no longer" OR reverse OR reverses OR reversed OR reversal OR diminish OR diminished OR vanish OR disappear OR "did not replicate" OR "failed to replicate" OR "no difference")`
- DIR (counter: direction of the skill difference): `(amplify OR amplifies OR amplification OR complement OR complementary OR widen OR widens OR widening OR "skill gap" OR "performance gap" OR equalize OR equalise OR leveling OR levelling OR compress OR compression OR narrow OR narrows OR narrowing OR "skill-biased")`

**Queries.** S1 = A∧B∧C∧D1; S2 = A∧B∧C∧D2; S3 = A∧B∧C∧D3; S4 = A2∧D3∧MOVE∧H;
S5 = A2∧EXP∧TIME∧WORK; R1 = A∧H2∧C∧D1; R2 = A3∧D1B∧C∧H2. Counter: C1 = S1∧K;
C2 = S2∧K; C3 = S3∧K; C4 = S4∧K; C5 = S1∧DIR; C6 = S2∧DIR; C7 = S5∧K;
CR1 = R1∧K; CR2 = R2∧K. Vocabulary symmetry: every counter-query reuses all
terms of its support query.

**Query x provider x hits** (from `scholar sessions show newer-models -f json`,
final state; failed cells were rerun on the same provider and query until they
answered; "after k retries" = scholar's own retries):

| Query | s2 | openalex | scopus | wos | ieee | dblp |
|---|---|---|---|---|---|---|
| S1 | 1943 after 3 retries | 2837 | 1141 | 695 | 394 | failed (not queried: anti-bot page in providers check) |
| S2 | 2821 | 5334 | 1107 | 679 | 201 | failed (not queried: anti-bot page in providers check) |
| S3 | 45 | 99 | 16 | 13 | 7 | failed (not queried: anti-bot page in providers check) |
| S4 | 68 | 168 | 16 | 12 | 10 | failed (not queried: anti-bot page in providers check) |
| S5 | 365 | 618 | 217 | 131 | 103 | failed (not queried: anti-bot page in providers check) |
| R1 | 1252 | 2069 | 661 | 359 | 292 | failed (not queried: anti-bot page in providers check) |
| R2 | 279 | 510 | 123 | 70 | 41 | failed (not queried: anti-bot page in providers check) |
| C1 | 843 after 3 retries | 1032 | 221 | 145 | 88 | failed (not queried: anti-bot page in providers check) |
| C2 | 1206 after 1 retries | 1934 | 214 | 151 | 37 | failed (not queried: anti-bot page in providers check) |
| C3 | 27 after 3 retries | 44 | 5 | 5 | 3 | failed (not queried: anti-bot page in providers check) |
| C4 | 37 | 63 | 5 | 4 | 3 | failed (not queried: anti-bot page in providers check) |
| C5 | 678 after 1 retries | 1123 | 106 | 222 | 154 | failed (not queried: anti-bot page in providers check) |
| C6 | 958 of 960 | 2133 | 103 | 226 | 64 | failed (not queried: anti-bot page in providers check) |
| C7 | 129 | 216 | 35 | 23 | 19 | failed (not queried: anti-bot page in providers check) |
| CR1 | 467 | 690 | 117 | 65 | 48 | failed (not queried: anti-bot page in providers check) |
| CR2 | 103 after 3 retries | 190 | 19 | 6 | 5 | failed (not queried: anti-bot page in providers check) |

No cell is 0, so no zero test was needed. No search had a limit; none was
capped. S2 answered through its bulk search ("order: unknown"), IEEE without
an order; their answers are therefore not in the relevance tier.

**Wording test (known studies on the broad concept).** A∧B∧C combined with
title words, in a separate session `newer-models-wordtest` (kept out of
`newer-models`), on wos, ieee, openalex, scopus, s2:
- `... AND "Generative AI at Work"` -> 17 records incl. Brynjolfsson et al. (2023, 2025 versions);
- `... AND "Open-Source Developer Productivity"` -> Becker et al. 2025;
- `... AND "Jagged Technological Frontier"` -> Dell'Acqua et al. 2026.
All three came back (S2 was rate limited in this test; the other four answered).

**Check by meaning** (`scholar sessions check newer-models -o newer-models-runs/check`,
OpenAlex semantic search, 4 questions x 50 works, 2026-12-01 09:04):
1. "A study of AI assistance and worker productivity by skill or experience that was repeated or followed up with newer, more capable AI models"
2. "An experiment comparing human productivity with assistance from language models of different capability or training compute, and how gains differ between less and more skilled workers"
3. "As AI models improve, tasks move from outside to inside the jagged frontier of what AI does well, measured against human experts over time"
4. "The finding that novices gain most from AI assistance is stable across model versions, or reverses so that experts gain more with newer models"

Known items placed: Merali2024 at place 6 (Q2), Aparicio at place 26 (Q1).
Most works not in the session were single-model who-gains studies (outside
the narrow concept by design, e.g. Brynjolfsson, Noy, Taxi drivers). The
relevant work in no session was **Merali 2025 (arXiv 2512.21316)**: its
abstract has no skill word. Repair **R1** (model capability x people, no
skill facet) returned it (R1/openalex place 42). RE-Bench (model vs experts at
one point in time) and other model-only works were judged adjacent; no repair.

**Second repair (R2).** Forward chaining on Semantic Scholar (below) found
Hua 2026, a natural experiment on model upgrades, in no session; its abstract
says "model upgrades", "coding models" and "benchmark", none of which was in
D1/A. R2 adds these wordings by concept; it returned the study
(R2/openalex place 235, CR2/s2 place 30).

**Forward chaining (sub-question 1).** OpenAlex `filter=cites:<W-id>,
title_and_abstract.search:<facet>` for 31 OpenAlex records (all versions) of
the 23 studies cited in who-gains-chapter.tex; facet = `(D1 OR D2) AND B`
(verbatim in `newer-models-runs/chain-facet.txt`; script
`newer-models-runs/chain_openalex.py`; per-seed counts in
`newer-models-runs/chain-openalex.log`). 237 distinct citing works matched;
114 of them were already in the session (screened there); the 123 others were
screened by the agent on title, with abstracts read for candidates
(`newer-models-runs/chain-openalex-titles.tsv`). Kept: Martin2026Revisiting
(follow-up of Caplin2026ABCs); also returned the Brodeur et al. 2026 PNAS
experiment (the "2024 experiment" that Aparicio2026Generative contrasts
with; used through Aparicio's own statement, not cited separately) and Ming
2026 (forecasting pilot, adjacent). Semantic Scholar citations of
Becker2025Measuring (`graph/v1/paper/arXiv:2507.09089/citations`, 271
citers, `newer-models-runs/chain-s2-becker.json`), screened on title and
abstract: kept Hua2026Higher and He2026AI; read and judged adjacent
"Cognitive offloading and the speedup illusion" (2605.23177; simple tasks,
no model comparison) and the Microsoft Claude Code/Copilot CLI rollout
(2607.01418; no split by experience in the abstract).

**Complementary searches (not scholar)**, verbatim:

| Tool | Query or URL | Outcome |
|---|---|---|
| scholar search -p openalex-semantic (not in the session) | "Do newer, more capable AI models change which workers, novices or experts, benefit most from AI assistance in productivity experiments?"; "a replication or follow-up of a randomized experiment on AI assistance and worker productivity, repeated with a newer large language model"; "experiment comparing human performance with assistance from weaker and stronger AI models of different capability, by user skill" | wording step before the queries: surfaced the vocabulary "training compute", "scaling laws", "model ability", "improving rapidly" that went into D1 |
| WebSearch | `METR follow-up study experienced open-source developers AI productivity late 2025 newer models` | found the METR research update of 2026-02-24; fetched with curl through the tunnel, text kept as `newer-models-runs/metr-uplift-update-2026-02-24.txt`; cited (Becker2026Changing) |
| WebSearch | `experiment newer AI models less skilled workers benefit more than with GPT-4 follow-up study productivity skill gap model capability` | no new study; pointed to the model-diversity statement in DelRioChanona2025AI, verified in its cached full text |
| WebSearch | `randomized experiment GPT-3.5 versus GPT-4 assistance heterogeneity by worker skill low-skilled high-skilled gains` | no new study; pointed to GPT-4.1 in Cruces2026Does, verified in its cached full text |
| OpenAlex REST | `works?filter=title.search:...` for titles from the semantic step; `works/W4408141654?select=referenced_works` | metadata, versions, backward link Schwarcz -> Choi |
| Crossref REST | `works/<doi>` for 57 tier-1 records without abstract; for bib metadata | 37 abstracts found and stored with `scholar sessions set-abstract`; 20 none |
| arXiv API | `export.arxiv.org/api/query?id_list=...` | author lists and versions of the arXiv sources |
| alphaXiv answer_pdf_queries | title "AI-Powered Lawyering: ..." | not indexed |

## Screening

Who screened what (all decisions in session `newer-models`, sources recorded):

- **Records:** 12,458 in the session (scholar's export counts 11,614 distinct works after merging possible copies).
- **Abstracts:** `scholar enrich --pending-only --fields abstract` ran 25 minutes (timeout) and checked 2,250 of 12,066 pending records (OpenAlex batch first; S2 rate-limited, IEEE timeouts) before it was stopped. The 57 tier-1 records still without abstract were looked up in Crossref REST: 37 abstracts stored with `scholar sessions set-abstract` (`newer-models-runs/tier1/lookup-abstracts.tsv`), 20 discarded as `no-abstract` by the agent (`newer-models-runs/tier1/no-abstract-reasons.tsv`).
- **Tier 1:** the first 100 of every relevance-ordered answer (OpenAlex, Scopus, WoS; S2 bulk and IEEE answers have no relevance order): 2,104 records (1,878 when first exported; R2/CR2 added the rest).
- **Classifier:** `scholar llm context` (text in `newer-models-runs/context.txt`), then `scholar llm classify newer-models --no-examples --no-enrich --top 100 -n 50` with tags supports-claim / qualifies-claim / adjacent-subtopic / off-topic-false-hit and exclusion criteria no-abstract / no-evidence / not-genai / single-model / model-only / other-field (loop `newer-models-runs/classify_tier1.sh`, log `newer-models-runs/classify-tier1.log`). Model: llm default `anthropic/claude-sonnet-5-5`. 55 batches of 50 (each with one retry for papers without a fitting category): **3,774,467 input and 527,419 output tokens**, about 1,840 input and 260 output tokens per record including retries; 09:36-10:46 (about 70 minutes). The loop was stopped when only records the model could not categorise remained.
- **Agent:** decided the 17 tier-1 records the model left pending (`newer-models-runs/tier1/left-verdicts.tsv`), the named and cited studies with theme tags (`newer-models-runs/named-decisions.sh`, `newer-models-runs/theme-verdicts.tsv`), and read the 65 model decisions with confidence below 0.6 and every model `qualifies-claim` keep (titles; abstracts of the eight that could matter: ISR prompt adaptation, JAMIA clinicians, RAG model size, IEP replication, requirements inspection, cardiac-surgery LLMs, multiple-reasoning-models overreliance, skill-levelling under uncertainty). Two of them were promoted to cited sources (Jahani2026Prompt, Tao2026Augmenting); no model decision was reversed.
- **Tier-1 result:** 96 kept (45 supports-claim, 24 qualifies-claim, 27 adjacent kept by the model) and 2,008 discarded (1,144 off-topic, 844 adjacent, 20 no-abstract). Discards by criterion: model-only 1,230, no-evidence 259, single-model 211, other-field 197, not-genai 65, no-abstract 27, none given 19. Most supports-claim rows compare models alone with human examinations over model versions (SQ3 only).
- **Sample of the rest (support and all queries):** `scholar sessions export ... --rest-sample 60 --seed 20261201` (sample id `2026-12-01T09:17:46+00:00/rest/seed=20261201/3828e8b32d9b`), drawn from 10,354 pending records outside tier 1; 57 classified by the model (`llm classify --tier-sample`), 3 by the agent. **2 of 60 bore on the question (3.3 %; 95 % modified Wilson interval 0.6 % to 11.4 %)**: Morabito2026Rating (cited) and a review restating the legal trials (zenodo 23517309, not cited, secondary).
- **Counter-query sample:** `random.Random(20261202).sample(sorted(pool), 60)` over the 5,280 pending records outside tier 1 and outside the first sample that a counter-query (C1-C7, CR1, CR2) returned (`newer-models-runs/rest/counter-sample.tsv`), screened by the agent on title and abstract (`counter-sample-verdicts.tsv`): **0 of 60 bore on the question (95 % modified Wilson interval 0 to 6.0 %)**.
- **Unscreened:** 10,229 records pending (scholar's caption: 9,514 unclassified distinct works), counted only.
- **Cost of classifying the rest** (the author's decision, not taken): about 10,300 records x ~1,840 input + ~260 output tokens = roughly 19 M input and 2.7 M output tokens, about 6 hours at the measured pace. I did not look up the current price of the model, so no dollar figure is given. Since the rest sample's rate is not near zero (2/60, one of them a cited experiment), my recommendation is a larger seeded sample of a few hundred records before deciding on the whole rest.
- **No human** has reviewed a sample of the machine decisions; their error rate is unknown.

Export: `scholar sessions export newer-models -f table --bearing-only --lang en --label newer-models:hits-table --track "Who gains from AI assistance, with newer models" --theme follow-up="follow-up of an earlier study" --theme capability-gradient="skill gradient across model capability" --theme capability-average="average effect across model capability" --theme frontier-shift="frontier moving across model versions" --theme levelling-newer="levelling with newer models" --cited-from literature-search/newer-models.bib --cited-from literature-search/newer-models-runs/cited-aliases.bib -o literature-search/newer-models-full`, then `python3 newer-models-runs/fix_caption.py` (adds what was screened to the caption; rerun after every re-export). `cited-aliases.bib` holds the who-gains entries this chapter cites and the other DOIs of two cited works (Kwa NeurIPS, Cybernetic NBER), so that their session records count as cited. Result: 15 cited rows, 41 supporting, 16 qualifying. Works cited in the chapter but not in the session (found by chaining or web search): Becker2026Changing, Choi2024Lawyering, Martin2026Revisiting, He2026AI, and the who-gains sources Brynjolfsson2025Generative, Becker2025Measuring, Caplin2026ABCs, Cruces2026Does, DelRioChanona2025AI (single-model, outside the narrow concept).

## Findings per sub-question

### SQ1: Repetitions and follow-ups of the cited studies

| Cited study (who-gains) | Model then | Follow-up found | Result |
|---|---|---|---|
| Becker2025Measuring | Cursor Pro + Claude 3.5/3.7 Sonnet, Feb-Jun 2025 (full text) | Becker2026Changing (METR, from Aug 2025, latest tools) | raw: -18 % [-38, +9] (returning devs), -4 % [-15, +9] (new devs) on the time scale where 2025 was +19 %; authors: "unreliable signal", selection; "likely ... more sped up" now |
| Brodeur et al. 2024 experiment (via Aparicio2026Generative) | 2024 tools | Aparicio2026Generative (2025-2026 models) | gains across the expertise ladder, "contrast with our 2024 experiment"; "does not isolate improvements in AI capability" |
| DellAcqua2026Navigating | GPT-4 (WP Sept 2023, full text) | DellAcqua2026Cybernetic (GPT-4; GPT-4o in July workshop) | less experienced (non-core-job) employees with AI reach the level of teams with experience: levelling holds |
| Caplin2026ABCs | (not checked) | Martin2026Revisiting (radiologists, diagnostic AI) | lower unassisted accuracy -> larger gain; not a newer LLM |
| Choi2024Lawyering (not in who-gains; legal GPT-4 trial) | GPT-4 | Schwarcz2026AIPowered (o1-preview, Vincent AI) | quality now improves significantly; skill split not readable (abstract only) |
| Cruces2026Does | GPT-4.1 (full text) | (is itself a 2025-model study) | levelling by education |
| Brynjolfsson2025Generative | GPT-family tool rolled out Fall 2020-Winter 2021 (full text) | none found | -- |
| Noy2023Experimental, Peng2023Impact, Cui2026Effects, Otis2026Uneven (GPT-4), Kim2024Helping, Ni, Zhang, Hou, Chen&Chan, Wang, Autor, Chen2026Training, Camuffo, Bierbrauer, Daniotti, Khandare, DelRioChanona | various | none found by chaining or queries | -- |

Quotes (all verbatim, locators in the bib):
- Becker2026Changing: "To understand how AI is impacting developer productivity over time, we started a new experiment in August 2025 with a larger pool of developers using the latest AI tools." / "For the subset of the original developers who participated in the later study, we now estimate a speedup of -18% with a confidence interval between -38% and +9%. Among newly-recruited developers the estimated speedup is -4%, with a confidence interval between -15% and +9%." / "we believe that the data from our new experiment gives us an unreliable signal of the current productivity effect of AI tools" / "Our study is thus systematically missing developers who have the most optimistic expectations about AI’s value."
- Aparicio2026Generative (CESifo WP 13138, significance statement): "These results contrast with our 2024 experiment, when AI-assisted teams performed similarly to human-only teams on most outcomes [1]. The findings show broad benefits across tasks and the expertise ladder. The studies differed in participant composition and used teams and individuals under different procedures, so their contrast does not isolate improvements in AI capability."
- DellAcqua2026Cybernetic (NBER w33641): "Participants at the July workshop had access to GPT-4o. The results remain consistent across the various workshop sessions." / "AI allows less experienced employees to achieve performance levels that previously required either direct collaboration or supervision by colleagues with more task-related experience."
- Schwarcz2026AIPowered (abstract): "We find that both AI tools significantly enhance legal work quality, a marked contrast with previous research examining older large language models like GPT-4."
- Choi2024Lawyering (abstract): "access to GPT-4 only slightly and inconsistently improved the quality of participants' legal analysis" / "where it was useful at all, the lowest-skilled participants saw the largest improvements"
- He2026AI (arXiv 2607.01904v3): "The gain is similar across seniority levels" / "so the gain from AI is fairly uniform across seniority"; tools: Cursor (Feb 2025-Feb 2026), Claude Code (from July 2025), Sonnet 4.5, Opus 4.5, Opus 4.6 released in the window; observational, "we cannot pin down the exact size of the causal effect".
- Cruces2026Does (NBER WP, full text): "Treatment participants receive an embedded GPT-4.1 assistant".
- Tao2026Augmenting (JAMIA, abstract only; PMC answered 403): three 2025 models (DeepSeek-R1, GPT-4o-mini, LLaMA-4); "junior clinicians' scores increased by 0.579-0.723 (15.9%-20.8%) across 4 clinical stages, whereas senior clinicians' improvements ranged from 0.053-0.303 (1.3%-7.5%)". Before/after design (clinicians revised after reading model output).
- Brynjolfsson2025Generative (arXiv v2/QJE full text): "The tool we study is built on a recent version of the Generative Pre-trained Transformer (GPT) family" / rollout "primarily took place during the Fall of 2020 and Winter of 2021".
- DellAcqua2026Navigating (WP Sept 2023): "GPT-4 AI access".
- Becker2025Measuring (arXiv v2): "AI tools at the February–June 2025 frontier"; "primarily Cursor Pro with Claude 3.5/3.7 Sonnet".
- DelRioChanona2025AI (full text, executive summary item 4): "Most studies employ GPT-based models (including Copilot) or specialized applications for specific domains. Few studies examine other frontier models like Claude, Gemini, or DeepSeek."

### SQ2: Models of different capability within one design

- Merali2024Scaling (arXiv 2409.02391v2, full text): 300 translators, 13 LLMs. "A tenfold increase in model compute improved task completion speed by 12.3%, grades by 0.18 standard deviations, and earnings per minute by 16.1%. Gains were four times larger for lower-skilled workers." Section 3.5: high-skilled "reduce their time taken by 4.9% for every 10x increase in compute", low-skilled 21.1 % (p=0.017). Skill = baseline task time above/below median. Limits (section 5): "a single professional skill (translation) and only tested participants on short tasks"; just over two orders of magnitude of compute; largest model Claude-3.5 Sonnet. **Supports: change (levelling grows with capability).**
- Merali2025Scaling (arXiv 2512.21316v1, full text): >500 consultants, data analysts, managers, 13 LLMs; "each year of frontier model progress is associated with an 8%" reduction in task time; "the quality of human-assisted output remains stagnant across model generations"; agentic tasks gain far less ($0.34 vs $1.58 per minute). No skill split. **Qualifies.**
- Mozannar2024RealHumanEval (arXiv 2404.02806v2): 243 programmers, 7 LLMs (incl. GPT-3.5, GPT-4o, CodeLlama 7b/34b); "improvements in benchmark performance lead to increased programmer productivity; however gaps in benchmark versus human performance are not proportional". No skill split. **Qualifies.**
- Hua2026Higher (arXiv 2611.23216v1): natural experiment, 297 users forced from Fable 5 to Opus 4.8 for 19 days, 8,908 controls, five further upgrades; merge rate +1.4 pp [-1.4; +4.3] n.s.; upgrades -0.9 pp [-1.9; +0.2]; ceiling: "Because almost all PRs were already merged, a new model could raise the merge rate only for developers ...". No skill split. **Counter/qualifies.**
- Jahani2026Prompt (ISR 2026; arXiv 2407.14333 read in full): 3,750 participants, DALL-E 2 vs DALL-E 3 (and DALL-E 3 with automatic GPT-4 prompt rewriting); "performance gains from upgrading from DALL-E 2 to DALL-E 3 are larger at lower points in the outcome distribution" (quantile treatment effects, Table 1); prompt adaptation "accounts for roughly half of the performance gains from a model upgrade" on the bounded task. Split by outcome quantile, not by prior skill. **Supports: change (compression grows with the upgrade).**
- Morabito2026Rating (arXiv 2607.05113v2, read in full): 162 participants, six LLMs (gpt-3.5-turbo, gpt-4-preview, gpt-5 and a Claude family); joint quality "depended only on the model’s true capability, not on what users were told"; impressions tracked expectations. No skill split. **Supports the capability effect; corroborates measured-vs-perceived (cf. Becker2025Measuring).** Found in the rest sample.
- Ming 2026 (Human Capital, Not Model Benchmarks; arXiv 2607.02467, read): pilot, 77 forecasters, four models; model benchmark standing did not predict hybrid accuracy. Pilot, single author, post hoc styles. **Adjacent; not cited.**

### SQ3: The moving frontier

- Kwa2025Measuring (arXiv 2503.14499v4): 50 % time horizon "doubling time of approximately seven months"; o3 ~110 minutes. Models alone.
- Patwardhan2025GDPval (arXiv 2510.04374v1): "frontier model performance on GDPval is improving roughly linearly over time"; vendor (OpenAI) benchmark. Models alone.
- Patel2026Frontier (arXiv 2607.16057v5): one model family "roughly a 23-percentage-point gain over two years" (GPT-4 Turbo to GPT-5.4). Models alone.
- Who gains moving with it: no direct study. Indirect: Aparicio2026Generative (expert research tasks: no clear gain 2024, gains 2025-26); Schwarcz2026AIPowered vs Choi2024Lawyering (complex legal tasks); Merali2025Scaling (agentic tasks still lag).
- Read, not cited: "Faster AI, Uneven Frontier" (Margondai et al., arXiv 2607.12125; position paper/review, secondary to Kwa).

### Counter-direction

No reversal (experts gaining more with newer models) was found by C1-C7, CR1,
CR2, nor in the counter-query sample (0/60). Stability of levelling:
Merali2024Scaling, DellAcqua2026Cybernetic, Cruces2026Does,
Tao2026Augmenting; compression with an upgrade: Jahani2026Prompt; similar gains across seniority: He2026AI. Qualifications of
the capability effect: Merali2025Scaling, Mozannar2024RealHumanEval,
Hua2026Higher. Aparicio2026Generative reports larger but imprecise point
estimates for graduate students and seniors (who-gains.bib QUOTE, p. 3) --
not a significant reversal.

## Quotations for reused keys (to add to who-gains.bib)

The chapter quotes these keys from who-gains.bib with passages that are not
yet stored as QUOTE lines there. I did not edit who-gains.bib (another agent
is adding quotation lines); the lead should add:

- Aparicio2026Generative (CESifo WP 13138, significance statement): "These results contrast with our 2024 experiment, when AI-assisted teams performed similarly to human-only teams on most outcomes" ; "The findings show broad benefits across tasks and the expertise ladder." ; "The studies differed in participant composition and used teams and individuals under different procedures, so their contrast does not isolate improvements in AI capability."
- DelRioChanona2025AI (executive summary, item 4): "Most studies employ GPT-based models (including Copilot) or specialized applications for specific domains."
- Brynjolfsson2025Generative (section 3.1, arXiv v2): "which primarily took place during the Fall of 2020 and Winter of 2021" (the chapter states this without quotation marks)
- Cruces2026Does (section 1): "Treatment participants receive an embedded GPT-4.1 assistant" (stated without quotation marks)

## DROPPED

- Faster AI, Uneven Frontier (Margondai et al. 2026): a position paper; its
  frontier claims rest on primary sources cited here directly (Kwa). Not cited.
- Ming 2026 (forecasting pilot): preliminary, post hoc, single author;
  adjacent. Not cited.
- Brodeur et al. 2026 (PNAS, the 2024 reproduction experiment): only its
  abstract and Aparicio's description were read; used through
  Aparicio2026Generative's own statement, not cited separately.
- Speedup illusion (arXiv 2605.23177) and the Microsoft CLI-agent rollout
  (arXiv 2607.01418): abstracts read; no model comparison and no skill split
  in the abstract. Not cited.
- Schwarcz2026AIPowered and Choi2024Lawyering full texts: refused (Cloudflare
  at Sage, the Michigan and Washington University repositories; HTTP 403 at
  Minnesota and SSRN). Cited at abstract level only, flagged.

## Limitations

- One experiment isolates capability and reports who gains (Merali2024Scaling):
  single author, preprint, translation, short tasks, models up to 2024.
- Follow-ups change more than the model; the METR repeat lost the developers
  most likely to gain.
- Frontier evidence is about models alone; two of the three benchmarks come
  from organisations that build or evaluate models.
- DBLP could not be searched. S2 needed reruns (rate limit); all cells answered
  in the end. OpenAlex's title-abstract index lacks some abstracts (the arXiv
  record of Kwa et al. did not match S4 on OpenAlex; Scopus and S2 returned it).
- Enrichment of abstracts ran for 25 minutes and covered 2,250 of 12,066
  pending records before it was stopped; tier-1 records without abstract were
  looked up one by one in Crossref instead (37 found, 20 discarded as
  no-abstract). Records outside tier 1 and the sample may lack abstracts.
- The screen is by a language model (tier 1) and an agent; no human sample
  review yet, so the error rate is unknown.
- Most new sources are preprints; Becker2026Changing is a web post.
- Searches are limited to 2022-2026 and to English-language indexing.

## Bib checks

- `scholar prov check literature-search/newer-models.bib --quotes --metadata` (2026-12-01, final): 16 entries, 16 blocks, **0 errors**; quotes: **41 found, 0 not found, 5 not checked**; metadata: 5 agree with Crossref, 0 differ, 11 not checked.
  - The 5 quotes not checked are Becker2026Changing's (an HTML page, not a PDF in scholar's cache); `check_provenance.py --quotes --text Becker2026Changing=literature-search/newer-models-runs/metr-uplift-update-2026-02-24.txt` found all of them (no complaint for that key).
  - The 11 metadata cells not checked: Becker2026Changing has no DOI (web post; title, authors and date copied from the page's own BibTeX block); the other 10 are arXiv DataCite DOIs that Crossref does not know. Checked by hand against `api.datacite.org/dois/<doi>` (2026-12-01): titles, years and author families agree, except two cosmetic differences: GDPval's DataCite record gives the family name "Fishman" where the bib (from the arXiv author list "Simón Posada Fishman") has "Posada Fishman", and He2026AI's DataCite title writes "2x" where the bib has 2$\times$. Mozannar2024RealHumanEval was renamed from a 2025 key so that the key matches its year (2024).
- The full texts used for quotes were registered in scholar's cache under the bib DOIs with `scholar pdf import --doi ... --from ...` (12 files; the Cybernetic Teammate NBER working paper under the Organization Science DOI, the arXiv version of Jahani et al. under the ISR DOI, with their origin in `--from`).
- `python3 ~/.claude/skills/backing-claims/scripts/check_provenance.py --quotes --text Becker2026Changing=... literature-search/newer-models.bib`: **Result: WARN** -- no errors; the warnings say only that quotes in PDFs are not checked by this script (scholar checked them, above). Without `--quotes`: "All entries carry complete provenance. Result: OK".
- `check_quotations.py --bib newer-models.bib --bib who-gains.bib newer-models-chapter.tex`: 3 quotations not found, all from reused who-gains keys whose passages are not yet QUOTE lines in who-gains.bib (Aparicio2026Generative x2, DelRioChanona2025AI x1); verified in the cached full texts and listed above under "Quotations for reused keys".
