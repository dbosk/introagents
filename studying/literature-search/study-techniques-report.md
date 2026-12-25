# Which ways of studying lead to learning that lasts, and how strong is the evidence for each?

Literature search, 21 December 2026. Screened by an AI agent and a language model; awaiting human review. Keys refer to `study-techniques.bib`; `(A)` = abstract only.

## What the workshop may say

1. **Test yourself.** Trying to recall the material gives better memory after days and weeks than reading it again. *Strong evidence*: several meta-analyses, in laboratories and classrooms (Rowland2014Effect, Yang2021Testing; the classic experiment is Roediger2006Test). **Then check the answer**: the gain is larger with feedback (g 0.73 against 0.39, Rowland2014Effect; 0.54 against 0.37 in classrooms, Yang2021Testing). The lead over *other active work* is small and depends on feedback (0.36 with, -0.14 without; Goncalves2025Retrieval).
2. **Spread your studying out.** The same time over several days usually beats one long session, and the gain grows the later the examination comes. *Strong evidence that it helps on average* (Cepeda2006Distributed, Mawson2025Distributed); *uneven in single courses*: in nine introductory STEM courses it helped clearly in two (Bego2024Spaced).
3. **Mix kinds of problems** when you must learn to tell them apart. *Moderate and mixed evidence*: one large trial in school mathematics found 61 against 38 per cent a month later (Rohrer2020Randomized), a replication found much less (Barrett2026Systematic (A)), and it does not help for reading texts (Brunmair2019Similarity).
4. **Explain it to yourself.** *Good evidence for understanding now, weak evidence that it lasts* (Bisra2018Inducing, RittleJohnson2017Promoting, Ryan2022Prompted (A)).
5. **Rereading, highlighting and summarising are not worthless, but testing yourself usually gives more.** *Moderate evidence* (Dunlosky2013Improving, Donoghue2021Meta, Ponce2022Study, Spirgel2014Writing).
6. **What feels effective is not always what works, and knowing what works is not the same as doing it.** *Moderate evidence*: people often judge the easier way as better just after studying (KornellBjork2008Learning, Verkoeijen2014Spacing), but many students can name the effective ways and still do not use them, because of time, effort and anxiety (Rea2022Students, Carpenter2025Closer; both self-report).

**The workshop must NOT say** that students do not know how to study, that rereading or highlighting is useless, or that an AI agent which quizzes, checks explanations or plans repetition has been shown here to give these gains: the evidence is for the techniques, not for their delivery by an agent.

### Transfer to an agent

Only the techniques are supported. Met in passing: an automatic quiz system in an open online course had no significant effect (Davis2018Halflife, randomised, very few took the later test), and AI feedback on students' own explanations helped comprehension in one experiment, while prompts before explaining made no difference to comprehension in a second (Liu2026Genai). The rest belongs to `ai-practice`.

## Search protocol

**Providers and health.** `scholar providers check` 08:09, route through the KTH proxy: OpenAlex, Semantic Scholar (s2, bulk search), Scopus (complete view), Web of Science, IEEE Xplore, arXiv ok; HAL and preprint servers ok but not used. **DBLP unavailable** (HTTP 202, anti-bot page). Every query went to the same six providers, title and abstract, any year, no limit. The verbatim queries are in `study-techniques-queries.sh`.

**Matrix** (total reported; `*` = some records not delivered, at most 1.6 %)

| | OpenAlex | S2 | Scopus | WoS | IEEE | arXiv |
|---|--:|--:|--:|--:|--:|--:|
| S1 testing | 10,238* (4 + 1 parts by year) | 8,292 | 3,997* | 3,391 | 450 | 343 |
| S2 spacing | 7,676 | 6,077 | 2,745* | 2,609 | 311 | 684 |
| S3 interleaving | 1,253 | 1,002 | 675 | 555 | 23 | 49 |
| S4 self-explanation | 1,771 | 1,444 | 1,046* | 1,244 | 87 | 223 |
| S5 highlighting, rereading | 2,512 | 1,913 | 703* | 699 | 16 | 10 |
| S6 summarising | 1,109* | 846* | 244 | 194 | 15 | 14 |
| S7 general names | 9,700 | 7,501* | 2,643* | 1,689 | 142 | 28 |
| S8 techniques + synthesis | 622 | 473 | 226 | 184 | 7 | 1 |
| M1 judgements + techniques | 286 | 230 | 163 | 181 | 5 | 0 |
| M2 judgements + students | 10,347* (2 parts) | 8,184* | 4,694* | 3,569 (parts) | 222 | 55 |
| C1 limits, replication | 735 | 2,061 | 343 | 379 | 10 | 56 |
| C2 transfer, classroom, delay | 3,248 | 2,340 | 1,042* | 1,005 | 48 | 13 |
| R1 repair: underlining | 8,448 | 5,200 | 750* | 2,174 | 1,391 | 252 |
| R2 repair: summarising | 7,507 | 5,756 | 1,317* | 1,496 | 276 | 21 |
| R3 repair: cumulative, mixed review | 3,321 | 3,395* | 444* | 274 | 38 | 35 |
| R4 repair: category learning | 2,184 | 2,321 | 176 | 250 | 123 | 243 |

- WoS M2 was run by year, and 2026 phrase by phrase (thirteen phrases, so works can count twice), because one record crashes `scholar` (see "Tool problems"). The phrase "perceived learning" for 2026 on WoS **failed**: not searched.
- The 0 of M1 on arXiv is taken as real: arXiv answered the judgement words in M2 (55) and the technique words in S1 to S4.
- One incomplete OpenAlex search (S1, 2017-, HTTP 429) was replaced by four searches by year and retired in the session.

**Known studies.** 26 checked: 25 present before the repairs; Kornell and Bjork 2008 was missing under its DOI and came with R4 (repair by concept).

**Check by meaning** (OpenAlex search by meaning, 12 questions x 50). After the repairs 352 works were in the session, 215 not. The 124 of those with an abstract were screened: 17 bear on the question. They are **not** in the session or the hit table (sheet and verdicts: `study-techniques-runs/sheets/missing.tsv`, `screen/miss-*.verdicts.tsv`).

**Forward chaining** (OpenAlex `cites:` for 15 central sources, titles with replication, meta-analysis, systematic review, failure and similar words): 267 works, 181 not in the session, most on other subjects. Used: Yuriev2026Steming, Feenstra2024Awareness. This covers only citing works whose *titles* say so.

**WebSearch** (standard search, all for copies or leads; nothing is cited from a snippet):
- nine known-item searches for readable copies: Dunlosky 2013 (twice), Roediger & Karpicke 2006, Cepeda 2006, Brunmair & Richter 2019, Yang 2021, Rowland 2014, Adesope 2017, Kornell & Bjork 2008, Karpicke 2009, Rohrer 2020 (some searches covered two)
- `failure to replicate testing effect OR spacing effect classroom preregistered university students no benefit retrieval practice restudy 2023 2024 2025`
- `Verkoeijen Bouwmeester 2014 "Is spacing really the friend of induction" replication Kornell Bjork 2008 results`
- `meta-analysis distributed practice spacing classroom learning applied settings effect size 2023 2024 2025 2026`
- `meta-analysis learning strategies judgments of learning restudy versus retrieval practice underestimate testing effect metacognitive 2022 2023 2024 2025`
- `classroom retrieval practice university course no significant effect compared with rereading preregistered replication real course testing effect null`
- `self-explanation prompts delayed test long-term retention university students experiment effect after one week not lasting`
- `rereading effect delayed test learning from text Rawson Kintsch massed distributed rereading benefit replication failure Callender McDaniel`
- `Ryan Koppenhofer 2022 self-explanation aids acquisition not retention statistics students`

## Screening

- **Session:** 86,379 records (81,724 different works).
- **Tier 1:** places 1 to 100 of every answer ordered by relevance (4,648 records, then 242 more after R4), plus 211 works found by meaning. Two samples of 60 and one known study decided by hand bring the decided records to **5,222**.
- **Result:** **1,438 kept** (1,380 works: 813 support, 567 qualify) and 3,784 discarded. Of the discards 336 bear on the question but meet an exclusion criterion, and 304 have no abstract after every look-up (not judged).
- **Route, a deviation from the brief's `llm classify`:** `anthropic/claude-sonnet-5-5` through the `llm` command read sheets of 50, and `scholar sessions decide --source agent --strict` stored the verdicts. Reason: each classify run saves the 330 MB session. This is the documented agent route of the skill.
- **Rescreened:** 256 records without an abstract were read again, because my brief had left out part of the rule for them and `--strict` refused the result.
- **Read by me:** the reasons of all qualifying keeps, all 28 keeps with confidence up to 0.45, all kept syntheses and replications. I did not read the abstract behind every row.
- **Consistency:** the same model read 217 records twice by accident, without seeing its first answers: 210 agree (kappa 0.92). I settled the other seven. It measures stability, not correctness.
- **Spot check of discards:** 40 neighbouring-subject discards at random (seed 20261223): one wrong (a controlled test of summary writing, `hash:ef9bfba6b946d4b1`; since corrected to kept, qualifies), one doubtful. 20 off-topic discards: none wrong.
- **Sample of the rest:** 60 of 78,652 (seed 20261221): 55 judged, 3 bearing, 5.5 % (95 % interval 1.5 to 14.9).
- **Sample of the counter-queries outside the tier:** 60 of 5,403 (seed 20261222): 54 judged, **16 bearing (30 %)**. This is the largest known gap.

**Unscreened rest: 81,157 records**, 68,602 with an abstract. My estimate: about 34 million tokens in and at least 3 million out with the same model, counted from text length (4 characters per token), without retries or hidden reasoning. **Recommendation:** screen only the roughly 5,300 remaining C1 and C2 records, about 7 % of that cost, since the gap is there.

## Themes (kept records; a record can have several)

| Theme | Meaning | All | Supports | Qualifies |
|---|---|--:|--:|--:|
| self-testing | testing oneself against restudy or no testing | 678 | 481 | 197 |
| spacing | practice spread out against massed, or gaps compared | 311 | 217 | 94 |
| self-explaining | explaining to oneself, incl. elaborative interrogation | 204 | 107 | 97 |
| interleaving | kinds of problems or examples mixed against blocked | 172 | 115 | 57 |
| summarising | writing summaries | 138 | 35 | 103 |
| rereading | reading or studying the same text again | 121 | 61 | 60 |
| highlighting | highlighting or underlining, own or given | 83 | 34 | 49 |
| judgement-gap | beliefs or predictions set against measured learning | 226 | 179 | 47 |
| delayed-test | learning measured a day or more later | 562 | 371 | 191 |
| real-course | in a real course or classroom | 405 | 278 | 127 |
| material-dependence | effect depends on material or format | 375 | 147 | 228 |
| learner-differences | effect depends on age, knowledge, ability | 324 | 147 | 177 |
| feedback (late) | correct answers or comments on the learner's own attempt | 75 | 47 | 28 |
| transfer-tests | measured by inference, application, new problems | 296 | 176 | 120 |
| evidence-synthesis | meta-analysis or review with a stated method | 133 | 100 | 33 |
| replication | repetition of an earlier study | 74 | 34 | 40 |

"Supports" and "qualifies" are set against the claim that testing and spacing work best, mixing and explaining help under conditions, the other three help least, and judgements often err. So a study where summarising *helped* counts as qualifying.

**How the themes arose, a deviation from the updated brief.** Fifteen were declared before the screen, from passages read beforehand, not discovered during it. The screener could coin more; it coined one, `mechanism-check`, for a single work, and I dropped it. After the screen I looked for what the themes missed and found `feedback`: I read what the 200 kept abstracts that use the word say about it and added the theme to 75 records, three of them because of their full text (Dunlosky2013Improving, PanRickard2018Transfer, Rowland2014Effect). These 75 decisions now stand under `claude-opus-5-5`; verdict, reason and confidence are the screener's, and the first decision is in the history. Feedback about *which study method works* is not counted. I did the grouping (techniques, then what cuts across them, then beliefs); neither `llm themes` nor `llm synthesize` was run. Other themes may have been missed, since I searched for candidates by words.

**Corrected after the first delivery:** the report and chapter gave 0.50 as the lead of testing over other active work *with feedback*. In the paper 0.50 is the difference between having and not having feedback; the lead is 0.36 with and -0.14 without.

## The piles (sources read and cited)

Design, population and measure are in the table; `later` = unassisted test after a delay, `soon` = within the session or day.

| Key | Design | Population | Measured | Finding |
|---|---|---|---|---|
| **Supports** | | | | |
| Dunlosky2013Improving | review, no pooling | all ages | mostly later tests | testing, spacing high; explaining, mixing moderate; other three low |
| Rowland2014Effect | meta-analysis of experiments | mostly students | later | testing v. restudy g 0.50; a day or more 0.69, less 0.41 |
| Yang2021Testing | meta-analysis, classrooms | school to university | course tests | g 0.50; v. restudy 0.33; v. active 0.10; university 0.49 |
| Agarwal2021Retrieval | systematic review | school to medical school | later | 57 % of effects medium or large |
| Roediger2006Test | randomised, laboratory | university students | recall 5 min, 2 d, 1 wk | 1 week: testing 56 %, restudy 42 % |
| Larsen2013Comparative (A) | randomised within students, N = 47 | medical students | after 6 months | testing 36 to 40, explaining 29, study 20 % |
| Cepeda2006Distributed | meta-analysis | mostly laboratory | verbal recall | 12 of 271 comparisons without gain |
| Latimier2021Spacing | meta-analysis | mostly adults | retention | spaced v. massed tests g 0.74; expanding gaps no gain |
| Mawson2025Distributed | meta-analysis, classrooms | school to university | later | d 0.54 |
| Rohrer2020Randomized | preregistered cluster RCT, 787 pupils | grade 7 | after 1 month | 61 v. 38 %; mixed was also spaced |
| Barrett2026Systematic (A) | randomised replication, 813 pupils | middle school | test after assignments | g 0.18 |
| Bisra2018Inducing | meta-analysis | school to adult | mostly soon | g 0.55 |
| Tan2025Enhancing | meta-analysis, digital | school to university | soon and later | g 0.46; delayed 0.35 |
| Spirgel2014Writing | five experiments | psychology students | soon and days later | summaries no better than restudy |
| Mason2023Highlighting (A) | randomised, N = 170 | university students | soon and later | no main effect |
| KornellBjork2008Learning | experiment, N = 120 | university students | soon + judgement | 78 % did better mixed, 78 % judged blocked as good or better |
| Verkoeijen2014Spacing | exact replication, web sample | online adults | soon + judgement | same result |
| Karpicke2009Metacognitive | survey, self-report, N = 177 | undergraduates | habits | 84 % reread, 11 % practise recall |
| McCabe2011Metacognitive | survey, scenarios | undergraduates | predictions | often wrong; teaching helps |
| Deslauriers2019Measuring | randomised crossover | introductory physics | soon + feeling | learnt more, felt less (teaching, not self-study) |
| **Qualifies** | | | | |
| Donoghue2021Meta | meta-analysis | all ages | 74 % within a day, 93 % facts | same top two, but all techniques positive |
| Goncalves2025Retrieval | meta-analysis | mostly university | later | testing v. elaboration g 0.14; with feedback 0.36, without -0.14 (the difference is the 0.50 of the abstract) |
| PanRickard2018Transfer | meta-analysis | mostly university | transfer | d 0.40; none without shared conditions |
| Greving2018Lecture | randomised in a lecture, N = 92 | university students | 1, 12, 23 weeks | short answers help, multiple choice not |
| Murray2025Spaced | meta-analysis, mathematics | school and university | later | spacing 0.28 (courses 0.24); testing 0.18, not robust |
| Bego2024Spaced | experiments in nine courses, N = 578 | introductory STEM | later, in course | significant in two of nine |
| Ruitenburg2026Meta | meta-analysis, classrooms | primary and secondary | later | testing 0.37, spacing 0.20, mixing 0.40; conditional |
| Yuriev2026Steming | systematic review | university STEM | course results | favourable, weak methods, few long studies |
| Brunmair2019Similarity | meta-analysis | mostly students | inductive learning | g 0.42; mathematics 0.34; texts none; words -0.39 |
| RittleJohnson2017Promoting | meta-analysis, mathematics | school to adult | soon and later | helps at once; delay much less certain |
| Ryan2022Prompted (A) | randomised, N = 199 | college students | a semester later | better learning, no better retention |
| Ponce2022Study | meta-analysis | school to university | memory, comprehension | highlighting 0.36 and 0.20 |
| Yue2014Highlighting | randomised, N = 184 | university students | 1 week | 0.40 v. 0.32; believers gained nothing |
| Seban2024Comparing | randomised, N = 186 | psychology students | 1 day, 1 week | rereading beats one reading; several texts beat rereading |
| Hebert2013Comparing (A) | meta-analysis | grades 1 to 12 | comprehension | summaries as good as questions or notes |
| Rivers2021Metacognition | narrative review | mostly university | beliefs, choices | testing seen as a check; judgement not always poor |
| Rea2022Students | survey experiments, N = 517 in study 2 | undergraduates | judgements, self-report | recognise, do not use |
| Carpenter2025Closer | survey, N = 201 | undergraduates | beliefs, self-report | know testing, spacing, explaining; overrate highlighting, rereading |
| Feenstra2024Awareness | survey, N = 95 | college students | beliefs, self-report | 91.6 % prefer spacing to cramming |
| Kuhbandner2019Students (A) | two surveys | university students | self-report | repeated rereading rare, testing late |
| Tullis2013Metacognition | experiments | university students | judgement + recall | right under some conditions |
| Weissgerber2023Accurate (A) | three preregistered experiments, N = 306 | students | judgements | favour testing for 1 to 2 weeks in two of three |
| Liu2026Genai | two experiments, N = 119, 113 | university students | soon | AI feedback helped; prompts did not |
| **Contradicts, in its setting** | | | | |
| VanGog2015Complexity / KarpickeAue2015Alive | review / reply | mixed | later | effect may vanish with complex material / disputed |
| Davis2018Halflife | randomised, open online course | adult learners | later, N = 20 | no significant effect |
| Sigayret2026Testing | two randomised online experiments | paid adults | later | no difference |
| Greving2019Distributed, Greving2021Beyond | classroom experiments, 191, 77, 130 | grade 7 | 1 week | spread reading: no gain |
| Rowlandson2025Interleaving (A) | two classroom experiments | school pupils | mathematics test | no effect of mixing |
| Park2026Interleaved (A) | groups over two semesters, N = 596 | introductory psychology | course exams | no effect of mixing |
| Harders2026Causal (A) | preregistered, N = 208 | laboratory | at once, 2 weeks | explaining no better than rereading for facts |

## Opened or found, not cited

- 10.1002/acp.70093 (abstract, registered report, self-explaining helped after 7 days; supports) and 10.31234/osf.io/tgm3w_v1 (abstract, testing effect weak for events): agree with what is cited.
- Son2012 (10.1007/s10648-012-9206-y): opened, covered by newer sources.
- 10.7910/dvn/bbs0sh and 10.1257/rct.17117: abstract of a year-long trial in Nigerian primary schools, mixing raised short-term results (0.28 SD) but not the year's end. Relevant as a limit; only a data deposit and a registration were found, no paper.
- 10.48448/gdws-td28: earlier, partial report of Barrett2026Systematic.
- A thesis replicating Kornell and Bjork (hdl.handle.net/10630/44966): abstract only, agrees.

**DROPPED (not verifiable, never cited):** none of the cited claims lost its source. The works in the next list were wanted and are left out.

## To fetch by hand

| Work | What to check |
|---|---|
| 10.3102/0034654316689306, meta-analysis of practice testing 2017 | effect against restudy; multiple choice against short answer |
| 10.1111/j.1467-9280.2008.02209.x, gaps up to 3.5 months, tests up to a year | best gap per delay (abstract: 20 to 40 % of a week, 5 to 10 % of a year); useful for planning repetition |
| 10.1038/s44159-022-00089-1, review of spacing and retrieval practice 2022 | overall judgement, advice for students |
| 10.1016/j.cogpsych.2019.101237 and 10.1016/j.jarmac.2019.12.009 | whether felt effort is misread as poor learning; how judgements mislead |
| 10.1016/j.cedpsych.2008.07.001 | how limited the benefit of rereading is, for which texts and tests |
| 10.48448/2r8n-2z12 | size and delay of the replication; is there a paper? |
| 10.5951/jresematheduc-2024-0055 and 10.1037/stl0000469 | design and power of the two null results on mixing |
| 10.1177/00986283221114196, 10.1002/acp.70174, 10.1111/medu.12141 | self-explanation: size and delay |
| 10.1111/jcal.12903, 10.1007/s11145-012-9386-3 | highlighting on screen; summaries against notes |
| 10.1080/09658211.2019.1610177, 10.1016/j.learninstruc.2022.101679 | numbers behind "rarely" and "two of three" |

## Limitations

- No human review yet. The screen reads abstracts, and a relevant part of the counter-query answers outside tier 1 is unread.
- Ten of 52 sources are abstract only. The case *against* mixing rests mainly on three of them.
- Two articles (Yuriev2026Steming, Liu2026Genai) were opened in full text but read only in part, as their `VERIFIED` lines say.
- Most syntheses mix ages, and few studies test after months.
- Surveys of students are self-reports, several of them from one university each.

## Checks run

- **Locators:** every quote not marked "abstract" was looked up again in its text, 21 December. Three were labelled with the wrong place and are corrected: Deslauriers2019Measuring (introduction, not abstract), Donoghue2021Meta (method, not results), Yang2021Testing Q2 (table 1). No wording changed in the chapter.
- **Copies opened:** the nine sources asked about name their copy in the VERIFIED field of the bib. All texts the bib is checked against are kept in `study-techniques-runs/opened/txt/` (not in git), and `make_bib.py` reads them there.
- `scholar prov check --quotes --metadata`: 0 errors; 72 quotes found, 12 not checked by scholar (all 12 were found by `make_bib.py` in the opened text); metadata of 51 of 52 agree with Crossref. Barrett2026Systematic has a DataCite DOI, taken from the session record.
- `check_provenance.py --quotes` with the opened texts, for the quotations scholar holds no text for; `check_quotations.py`: every `\enquote` in the chapter is in a stored QUOTE.
- `sessions check-rules` and `labels --undefined`: clean.
- **The chapter has not been compiled** (rule of the brief).

## Tool problems, for the lead

1. `scholar search` on WoS crashes (`AttributeError: 'float' object has no attribute 'strip'` in `_normalize_doi`, `providers.py`) when a 2026 record has a bare number as DOI; the whole command is lost. No issue filed.
2. `scholar enrich` waits a minute per Crossref 429 and asks Crossref even with `--enrich-providers openalex,s2`.
3. The root disk filled at 09:31 and `/tmp` hit its quota at about 10:10; two commands were lost and rerun.

## Files

`study-techniques.bib`, `study-techniques-chapter.tex`, `study-techniques-full.tex` (1,379 rows, 510 kB, many pages), `study-techniques.csv` (decided rows, 9.7 MB), `study-techniques-queries.sh`, `study-techniques-runs/` (logs, sheets, verdicts, `make_bib.py`; `study-techniques-raw.csv.gz` with all records is 69 MB: do not commit without thinking about size).
