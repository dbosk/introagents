# ai-practice: does practising with generative AI help or harm learning, measured later without it?

Status: searched, screened and written by an AI agent and a language model on 21 December 2026; **no human has reviewed it**. Keys refer to `ai-practice.bib`; "(abs)" means that only the abstract could be read. The chapter is `ai-practice-chapter.tex`.

## What the workshop may say

1. **A better result with the AI does not mean that you have learnt more.** In a field experiment with nearly a thousand high-school pupils in mathematics, a chatbot that gave answers raised practice grades by 48 % and lowered the exam without AI by 17 %. *Keys:* Bastani2025Generative; also Zhou2025Impact, Fan2024Beware, Chen2026Supporting, Maier2026Metaanalysis, Bassner2026Less (abs). *Strength:* strong for "the two can come apart" (several randomised studies and a meta-analysis); the size of the harm comes from one set-up, with GPT-4 in 2023.
2. **Practising with AI can also help you do better on an exam without it.** Pooled over 14 randomised studies the average effect without AI is small and positive (0.19 standard deviations), and in a trial at 19 universities, AI tools that teachers had made for their own courses raised proctored exam results by 0.26 to 0.32. *Keys:* Contractor2026Experimental, Li2026InstructorDesigned; also Kestin2025AI, Fischer2025Learning. *Strength:* moderate: randomised, but both main sources are preprints of 2026, and most tests come directly after the practice.
3. **It depends on who does the thinking.** Students who let the AI solve the task for them tended to learn less; in experiments, those who had to explain the AI's code before using it did better afterwards than those with free use, those questioned by the AI remembered more than those who watched the video again, and those who had to judge the AI's text wrote better than those who had no AI. *Keys:* for the pattern Contractor2026Experimental, Lehmann2024AI, Franco2026Does, Dietrich2026What, Liu2026AI; for the experiments Sankaranarayanan2026Mitigating, ModirroustaGalian2026Large, Fan2026Telling, Ding2027More (abs). *Strength:* moderate and consistent. The pattern is correlational (students chose their own way: say "goes with", not "causes"); the experiments are randomised, each covers one kind of task, and only the one on questions tests after a week.
4. **Try first, then ask the AI: most small experiments favour it.** In one, students who had to try the task before asking scored 92 on the final test, against 79 for those who could ask at once. *Keys:* Akgun2025Struggle; also Alkhresheh2026Effects, Rotter2026Access, Kumar2025Math (abs), Jiang2026How (abs), Fan2026Humanfirst (abs); against, for a compulsory *reading* period: Fischer2025Learning. *Strength:* weak to moderate: small studies or preprints, several do not say outright that the test was taken without AI, no test after weeks, and the effect in the example is unusually large. Say "seems to help".
5. **A tutor that gives hints instead of answers can help, but is no guarantee; and your own feeling is a poor guide.** Hints removed the harm in the mathematics experiment, but other experiments with hints found no difference or even a loss. Pupils who learnt less with the AI did not notice it. *Keys:* Bastani2025Generative (both points), Alsarayreh2027Impact (abs), Hou2026Role, Asher2026Turning against Bassner2026Less (abs), Eastwood2026Guardrails, Cao2026Assessing; Kreijkes2026Effects (abs) for the feeling. *Strength:* moderate and mixed for hints (randomised); moderate for the feeling (two randomised school studies).
6. **For programming, AI makes the exercise go better, and what you can do without it changes little on average; for tools that edit your files we hardly know.** In two small experiments, students who let the tool write into their files understood their own code less well; having to explain the code first removed most of the loss. *Keys:* Maier2026Metaanalysis, Wu2026How, Kazemitabaar2023Studying, Bassner2026Less (abs), Wang2025Effects (abs); Balepur2026Impaired (54 students) and Sankaranarayanan2026Mitigating (78 beginners) for the tools. *Strength:* moderate for programming; very thin for agents (two preprints, no test after weeks; the assistant in the second did not act on its own).

**The workshop must NOT say** that AI raises, or lowers, exam results as such (both have been measured), nor that "try first, then ask" is *proven*, nor that anything is known about what students learn from agents weeks later.

If the prediction question is "does practising with AI raise or lower your exam result?", the honest answer is "both have been measured, and it depends on how you use it". A slide that shows only the 17 % loss would mislead; show it beside the 0.19 average or the trial at 19 universities.

## Search protocol

Session `ai-practice`; queries verbatim in `ai-practice-queries.sh` (word groups AI, STUD, OUT ...); runs and the health check in `ai-practice-runs/`; everything outside the session in `ai-practice-complements.md`. All searches 21 December 2026, publication years 2022-, `-l 0`, through the university tunnel. No query requires a direction of the finding except the pair C1 (harm) and C2 (no effect, or gain).

**Providers.** OpenAlex, Semantic Scholar (s2, bulk search), Scopus (complete view), Web of Science, IEEE Xplore and arXiv answered. **DBLP was not searched**: it serves automated clients a stop page.

**Matrix.** `n/N` = n read of N reported; `*` = up to 1.2 % of the hits could not be read; **failed** = not searched, not a zero; `-` = not sent (A1 stands in for it).

| | Groups | OpenAlex | s2 | Scopus | WoS | IEEE | arXiv |
|---|---|---|---|---|---|---|---|
| S1 | AI, students, outcome | 11,603 | 6,832* | 4,944/5,592 (capped at 5,000) | 2,953 | 1,599 | - |
| S2 | AI, students, controlled study or synthesis | 800/4,799 (429) | 2,832 | 2,735* | 1,523 | 261 | - |
| S3 | AI, students, without the AI or later | 3,786 | 2,207 | 1,364* | 810 | 336 | first half 68; second half **failed** (429) |
| S4 | AI, students, set-up | 5,813 | 3,184 | 2,532* | 1,594 | 420 | 457 |
| S5 | AI, students, order of work | 800/1,475 | 2,739 | 379 | 341 | 212 | 337 |
| S6 | AI, students, earlier level | 400/923 | 522 | 449 | 306 | 107 | 146 |
| S7 | AI, programming, outcome | 697* | 453 | 481 | 251 | 230 | **failed** (500; the recorded 0 is false) |
| S8 | acting assistant, students, outcome | 2,926 | 1,592 | 326 | 180 | 103 | 168 |
| S9 | acting assistant, programming | 677 | 436 | 102 | 43 | 42 | 76 |
| S10 (repair) | AI, wider people, other outcome words | 3,048 | 1,764 | 1,353* | 735 | 326 | 164 |
| S11 (repair) | acting assistant, wider people, understanding, experiment | 3,000/6,564 (429) | 3,409 | 473* | 307 | 140 | **failed** |
| S12 (repair) | "AI" or chatbot, students, randomised | 2,028 | 999 | 1,080* | 756 | 106 | 79 |
| A1 | short query for arXiv | - | - | - | - | - | 1,308 |
| C1 | AI, students, harm | 3,800/3,997 | 2,221* | 1,313* | 1,030 | 342 | **failed** (the recorded 0 is false) |
| C2 | AI, students, no effect or gain | 3,000/4,458 | 5,758 | 1,378* | 894 | 259 | **failed** (429) |

**Known studies** (8): Bastani, Kazemitabaar, Kestin, Lehmann, Shen, Balepur, Contractor, Liu. Seven are returned. Liu2026AI is not: its participants are adults and its abstract has no word for students. Balepur and Shen came back only after the repairs.

**Check by meaning:** 6 questions x 50 works, 96 of 300 places not in the session; mostly models sitting exams, or no outcome. **Forward citations** of 10 works: 480 places, which gave Li2026InstructorDesigned, Lira2025Coach, Wang2025Effects and Autor2026Does.

**Screening.**
- 42,258 records (40,726 different works), 40,839 with an abstract.
- Tier 1 = the first 100 answers of each query in the databases that order by relevance (OpenAlex, Scopus, WoS, arXiv): 3,085 records, all decided: 952 kept, 2,133 discarded. Classified by `claude-sonnet-5-5` without examples.
- The agent read all 327 rows with low confidence or no category and the reasons of the other 375 qualifying rows, corrected 36 decisions, set 9 records without an abstract aside, and decided 19 works it had read or looked up.
- In all 981 kept (474 supports-claim, 507 qualifies-claim) and 2,182 discarded: no-own-evidence 528, perceptions-only 489, model-only 404, adjacent-subtopic 307, off-topic-false-hit 256, not-generative-ai 131, not-learners 44, no-abstract 24 (one has two labels).
- Sample of the rest: 60 of 37,963 (seed 20261221): 12 bear on the question, **20 % (95 % interval 12 to 32 %)**. It was drawn before S12 ran, so the roughly 1,300 records that only S12 added outside tier 1 are not represented.

## The piles

A paper can be in more than one pile. The question is two-sided, so "supports" means "learners with AI did better without it afterwards".

**Better without the AI afterwards.** Contractor2026Experimental, Li2026InstructorDesigned, Kestin2025AI, Fischer2025Learning, LearnLM2025AI, Zhang2026Teacherregulated, Lira2025Coach, Gan2024Integrating, Zhang2024Impact, ModirroustaGalian2026Large (against watching again), Wu2026How (small, programming), Fan2026Telling (when the student judges the AI's text), Asher2026Turning, Kumar2025Math (abs), PolancoJimenez2026Tailoring (abs, only the chatbot made for the course), Daniel2026Integrating (not randomised).

**Worse without the AI afterwards.** Bastani2025Generative (answer-giving version), Barcaui2025ChatGPT (abs), Kreijkes2026Effects (abs, against notes), Albadarin2026Short (not randomised), Bergh2026Your, Liu2026AI, Shen2026How (professionals), TalandronFelipe2025Efficiency (30 students), Sankaranarayanan2026Mitigating (free use), Errifaiy2026Guided (slightly, after a month), Ding2027More (abs, when the AI recommends).

**No difference without the AI.** Bassner2026Less (abs), Lehmann2024AI, Franco2026Does, Kazemitabaar2023Studying, Zhou2025Impact, Fan2024Beware, Chen2026Supporting, Wang2025Effects (abs), Maier2026Metaanalysis, Akgun2025ShortTerm (after three weeks), Kalam2025ChatGPT, Gustafsson2026Integrating, Chakraborty2026Effect (abs), Li2026Scaffold (abs, undecided).

**Qualify: it depends.** *Set-up:* Hou2026Role, Alsarayreh2027Impact (abs), Chung2026Effective, Eastwood2026Guardrails, Cao2026Assessing, Tran2026Pacing (abs), Liding2026Tell (abs). *Use:* Dietrich2026What, Chen2025Examining, CruzCastro2026SelfRegulation (selection explains the lead), Gallegos2026Guiding, Xiao2026Brief (abs), Akgun2026Gains, Kumar2024Supporting. *Order:* Akgun2025Struggle, Alkhresheh2026Effects, Rotter2026Access, Jiang2026How (abs), Fan2026Humanfirst (abs). *Who:* Dai2025How, Autor2026Does (abs). *Trust in the averages:* Boolzen2026Evidence, Cetin2026Large, Bartos2025Adjusting. *Population data:* Rismanchian2026Faster. *Offer:* Nie2025Surprise.

**How thin the evidence on agents is.** S8, S9 and S11 returned 8,062 records; 214 records in the session name a coding agent, agentic programming, vibe coding or such an editor in title or abstract. I read the titles of all 214, and the abstract or the stated reason where a learning outcome was possible. Result: two small experiments with a comparison and a test without AI (Balepur2026Impaired, Sankaranarayanan2026Mitigating), one unreliable trial (Yaeesh2025Students), two registrations without results (Bapna2025Agentic, Ahmad2026Performance). One more, with 52 school pupils, compares ways of working with AI-written code (10.53360/3135-8160-2026-3(7)-12, abstract only, not randomised, very large effects); it is not used.

## DROPPED: do not cite

- Wang & Fan 2025, 10.1057/s41599-025-04787-y: the much cited meta-analysis on ChatGPT is **retracted** (22 April 2026). Cite Bartos2025Adjusting for why its number cannot be used.
- Yaeesh2025Students is in the bibliography only as an example of what cannot carry a claim: its statistics contradict each other.
- 10.46328/ijte.8779: groups not randomised, effect implausibly large.
- 10.36348/sjet.2026.v11i07.002: unclear whether AI was used in the examination.
- arXiv 2410.08922, 2606.01375, 2604.19931: read; their differences in learning are not significant and they add nothing to the cited null results. arXiv 2509.16778: same course as Chen2026Supporting, not counted twice.
- The chapter 978-3-031-98417-4_17: the file served was another paper. Zenodo 25213220 and SSRN records without an abstract: nothing to verify.

## Papers to fetch by hand

First the ones that matter for the slides:

| Paper | DOI | What to check |
|---|---|---|
| Barcaui2025ChatGPT | 10.1016/j.ssaho.2025.102287 | 45-day test: was it without AI, how many came back |
| Kreijkes2026Effects | 10.1016/j.compedu.2025.105514 | sizes of the effects; order of the tasks |
| Bassner2026Less | 10.1016/j.caeai.2025.100537 | size and interval of the null result; when the test came |
| Alsarayreh2027Impact | 10.1016/j.ijer.2026.103152 | number of clusters; length of the delay |
| Kumar2025Math | 10.1007/978-3-031-98459-4_5 (SSRN 4641653) | the interaction "try first" x explanation |
| Jiang2026How | 10.1080/10494820.2026.2691907 | randomised? test without AI? |
| Fan2026Humanfirst | 10.21203/rs.3.rs-11417031/v1 | drop-out per group |
| Xiao2026Brief | 10.1038/s41598-026-81859-2 | whether any group got no instruction |
| Tran2026Pacing, Liding2026Tell | 10.1145/3770762.3772501, 10.1145/3770761.3777327 | the outcome measure and when |
| Li2026Scaffold | 10.3390/computers15110827 | the interval of the delayed estimate |
| Ding2027More, PolancoJimenez2026Tailoring, Chakraborty2026Effect | 10.1016/j.ipm.2026.105046, 10.1016/j.jebo.2026.107826, 10.1002/cae.70223 | test without AI? randomised? |
| Wang2025Effects, Autor2026Does | 10.1145/3698205.3729557, 10.3386/w35720 | intervals; what the no-AI task was |

**Three trials with a long delay and no article found** (data deposits; Crossref searched by title and author on 21 December 2026). They point both ways and would be the longest delays in the review, so their articles are worth finding first. Until then nothing may be said from them:

- 10.5281/zenodo.22273844: 450 undergraduates, five arms; the deposit's description claims better writing 12 months later with AI in bounded roles (g = 0.34). Check that the trial exists as described.
- 10.5281/zenodo.22103028: 528 undergraduates, a test without AI after 12 weeks; the description gives no result.
- 10.5281/zenodo.23749605: two experiments; the title says that using AI to answer practice questions impairs long-term retention; no numbers given.

Not used, may add evidence: 10.1145/3639474.3640076 (56 CS1 students), 10.1145/3806980.3806985 (412 students), 10.1016/j.compedu.2024.105224 (meta-analysis), 10.1186/s12909-026-09999-7 (medical review: short-term gains "without durable retention" in its abstract), 10.2196/68538 (187 dental students, positive), 10.1596/1813-9450-11125, 10.2139/ssrn.5040921 (Socratic or not), 10.5167/uzh-435103, 10.1080/00220485.2026.2695361, 10.1109/fie68827.2026.11807316, 10.1109/fie68827.2026.11806980, 10.1080/10447318.2026.2752742 (34 novices, editor or chat, assisted only), 10.3390/electronics15173967, 10.1504/ijil.2028.10079266, 10.1016/j.caeai.2026.100669, 10.1609/aies.v9i3.43271, 10.1080/00220973.2026.2637671, 10.3102/2183760, 10.1007/978-3-032-44026-6_27, 10.1177/10711813261498772, OSF w3fr9_v1 and rdtg5_v2, SSRN 6977138, 5929576, 5604932.

## Themes

Coined during the screening, declared with a meaning in `ai-practice-labels-themes.tsv`, merged by name in the table. Counts are kept records; a record can have several. S = supports, Q = qualifies.

| Theme (tags merged) | Meaning | Records | S | Q |
|---|---|---|---|---|
| Computing and programming (computing-programming, computational-thinking) | learners of programming or another computing subject | 307 | 127 | 180 |
| Tutor design (tutor-design, agent-personality, pedagogical-agent-moderators, agent-design-learning) | a designed tutor: feedback, adaptation, grounding, character | 147 | 93 | 54 |
| How the AI is set up (setup-dependence) | guiding or answering, open or limited, when available | 146 | 32 | 114 |
| Who gains (learner-prior-skill) | the effect differs with earlier knowledge | 129 | 42 | 87 |
| Tested without the AI or after a delay (unaided-retention) | the outcome this review is about | 117 | 44 | 73 |
| Review or meta-analysis | syntheses with a learning outcome | 65 | 24 | 41 |
| Compared with other help (tool-comparison, assisted-performance) | person, search engine, book, other AI | 51 | 16 | 35 |
| Over-reliance | letting the AI do the work, dependence | 49 | 2 | 47 |
| What the learner does (learner-choice) | how, or how much, they chose to use it | 34 | 9 | 25 |
| Belief and result | what learners think they learnt against a test | 29 | 6 | 23 |
| Course, cohort or duration | the effect differs between them | 27 | 9 | 18 |
| Thinking skills | critical, creative, higher-order thinking | 8 | 4 | 4 |
| Data deposit | data sets with a stated finding | 3 | 0 | 3 |
| (no theme) | | 165 | 140 | 25 |

Of the 307 on computing, only 22 are also marked as tested without the AI or after a delay (2 S, 20 Q). The mark depends on what the abstract says, so this is a lower bound.

## Limitations

- **No human has reviewed any decision.** No sample of the machine's decisions has been checked by the author.
- **The rest is large:** 39,095 records are unscreened, and about a fifth probably bear on the question. The review shows what the first tier shows; it does not count the literature.
- **arXiv is weak:** S7, S11, C1, C2 and half of S3 failed there; S1 and S2 were replaced by A1. OpenAlex stopped early for S2, S5, S6, S11, C1 and C2; the first tier is still complete for these, since the answers come by relevance.
- **16 cited findings rest on abstracts**, and both registrations. They are marked in the chapter and support statements without carrying one alone.
- **Preprints:** the 0.19 average, the 19-university trial and both agent experiments are not refereed journal articles in the version read.
- **Delay:** only a handful of studies test after days or weeks, and they disagree.
- **Search by meaning and forward chaining found relevant works that the queries had missed**; three repairs were made, and more may be missing.
- **Late addition:** Fan2026Telling (744 students) had been kept by the model but was opened only at the end. Among the 981 kept there are probably more studies as good as those cited; the 117 under "tested without the AI or after a delay" are the place to look.

## Checks run

- `scholar prov check --quotes --metadata` on 68 entries: no quotation missing; one error, a false alarm (a middle name in Crossref for TalandronFelipe2025Efficiency). It could not check arXiv metadata; I compared titles, authors and years with DataCite, Crossref and OSF instead. The three entries added afterwards took their metadata from Crossref.
- `check_provenance.py --quotes` with the texts I read: 71 entries, OK.
- `check_quotations.py` on the chapter: every quotation is in the bibliography.
- Bastani et al. has a published correction; it concerns one author's affiliation only.
- **Not checked:** the chapter has not been compiled. It needs `sidecaption` (didactic), `longtable`, `booktabs` and `array`.

## Classifying the rest: size and cost

39,095 records are undecided, 37,693 of them with an abstract. The sample used 44,284 tokens in and 4,673 out for 60 records in one request, which gives about **28 million tokens in and 2.9 million out** for the 37,693. Tier 1 ran in batches of 100 at 46,000 to 72,000 in and 7,000 to 9,000 out when no retry was needed, which gives a similar 17 to 27 million in and 2.6 to 3.3 million out. Expect about 7,500 more kept records (4,400 to 12,000). A cheaper choice is to classify only what S3, S9 and S12 returned, which are closest to the question. The author decides.

## How to regenerate the table

Run `ai-practice-export.sh`. It writes `ai-practice-full.tex` (947 rows, about 380 kB, many pages), `ai-practice.csv` (all records, 93 MB: too large to commit comfortably) and `ai-practice-decided.csv` (the 3,163 decided records, 7 MB).
