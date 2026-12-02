# who-gains redo, phase 2: checking the classifier's decisions on the split tops (2 December 2026)

**Headline.** Nothing here overturns the chapter's Conclusion, but two of its sentences need qualifying, and the evidence for the task split gets stronger.

1. **Its first paragraph: open-ended tasks.** Bergenholtz et al. 2026 (*AMLE*, experiment in ill-defined, time-pressured business-school exams; abstract only) found "an equalizing effect: low performers improve while high performers decline". It attributes the gain to low performers copying the chatbot's output and the loss to high performers being swamped by it. This is levelling on an open-ended task, where the chapter expects the less skilled to gain less. The gains are in exam scores and come from copying, so it is a qualification and not a refutation.
2. **Its second paragraph: where the more skilled gained more, the skill was practice with the AI itself.** That no longer holds without exception.
   - Ocheja et al. 2025 (controlled experiment with 16 educators, full text): AI assistance improved learning-design efficiency and quality "for intermediate PBL users", not for novices. The skill here is experience in the work.
   - Mukharror et al. 2025 (n = 4, abstract): LLM output accuracy rose with the prompter's process-safety experience.
   - Both studies are very small.
3. **The task split is strengthened.**
   - Gao et al. 2026 (experiment, 162 participants; abstract only): AI "benefits novices when tasks lie well within its technological frontier and complements experts as conditions approach the frontier".
   - Three radiology reader studies tie the verification half to measured behaviour: less experienced readers accepted incorrect LLM suggestions more often (Song et al. 2026 in *Radiology*, Song et al. 2026 in *AJR*, Kim et al. 2026).

Everything below I ran or read; the file each fact rests on is named. Session `who-gains`; all times are UTC on 2 December 2026. I was the only writer. All changes are `--source agent` (who-gains-redo, claude-opus-5-5) and unreviewed.

## 0. What was checked

- **The classifier run** (team-lead's, `who-gains-redo/classify/run.log`): `anthropic/claude-sonnet-5-5` with `--no-examples --no-enrich`, research context with the "rule on silence" (`classify/context-raw-after.txt`). It decided 2,048 split-top records: 92 kept and 1,956 discarded.
- **Dump.** I dumped its decisions read-only from the session file with `tools/p2_dump.py` into `p2/classified.json` (2,048 records: 1,956 discarded, 92 kept, 22 with `no-abstract`).
- **Disk.** It was 1.7 GB at the start and about 12 GB from 12:10. Each backup (`pre-enrich-20261202T121036Z`, `pre-set-abstract-20261202T121546Z`, `pre-reset-20261202T122110Z`) was compressed with `gzip` after the next successful `sessions show`. I deleted no backup.
- **Tunnel.** I reopened it with exactly the command given; `ipify` through it gave 2001:6b0:1:1e30:250:56ff:feb6:18e2. Every curl ran with curl's default user agent.

## 1. The 92 keeps

### 1a. The 44 firm keeps

I read every abstract (`p2/firm.txt`) and the full text where I could get it.

- **Right:** 28.
- **Corrected:** 16. Thirteen became discards: 2 `adjacent-subtopic` and 11 `bears-on-claim`. One became a provisional keep again (full text needed), one changed category (SMC, to no-difference) and one changed theme (IJET). The reasons are in `p2/decisions-p2.tsv`.

**The 12 that pointed towards amplification (supports-claim)**, read first:

| Record | Read | What it shows | Verdict |
|---|---|---|---|
| zenodo.18360107 and zenodo.23599361 (requirements inspection, 34 novices; two replication packages of one study) | abstract; the paper itself is not public | **the less skilled are harmed in the work**: LLM support "negatively affects smell detection accuracy". There is no expert arm, so it does not show a gap by skill | right, supports / amplification |
| 10.1007/978-3-032-03873-9_25 (Ocheja et al.) | full text | **the more skilled gain more in the work**: gains "for intermediate PBL users"; "Novice educators showed no quality improvements". n = 16 | right |
| 10.1148/radiol.253397 (Song et al., *Radiology*) | abstract (RSNA, no open copy) | **skill in judging the output**: expertise protects against accepting incorrect suggestions | right (verification) |
| 10.1109/ica65945.2025.11252369 (HAZOP) | abstract (IEEE, no open copy) | **domain experience feeding the prompt**: LLM output accuracy correlates with respondent experience; n = 4 | right, weak |
| 10.1109/smc63593.2026.11789218 (search and rescue) | full text | no difference in the gain: every LLM × expertise term on performance is "ns" (Table 1). Experts kept a verification loop, a difference in behaviour only | **corrected** to qualifies / no-difference |
| 10.2139/ssrn.6409098 (junior developer roles) | abstract (SSRN not fetchable) | a mixed review; "productivity gains for experienced engineers are well documented" is background, not its finding | **corrected** to supports / full-text-needed |
| 10.1007/978-3-032-29770-9_33 (expert–novice CPS) | abstract, full text fetched | discourse patterns only; no measured gain | **corrected**: discard, not-work-task, bears-on-claim |
| 10.1007/978-3-032-32112-1_14 (NotebookLM design thinking) | abstract, full text fetched | qualitative; novices vs one expert case; no with/without comparison | **corrected**: discard, not-work-task, bears-on-claim |
| 10.1007/s10639-025-13542-4 (ChatGPT, beginners vs intermediate) | full text | academic performance, a learning outcome | **corrected**: discard, not-work-task, bears-on-claim |
| 10.1108/lfet-03-2026-0038 (student survey) | abstract | self-reported grades and study time | **corrected**: discard, not-work-task, bears-on-claim |
| 10.3389/fpsyg.2026.1729241 (design feedback) | abstract, full text fetched | engagement with feedback, no outcome comparison | **corrected**: discard, not-work-task, bears-on-claim |

**So of the 12, five stand and seven do not.**

- The five that stand are of four kinds:
  - the less skilled harmed in the work (the inspection study, counted once);
  - the more skilled gaining more in the work (Ocheja; HAZOP, n = 4);
  - skill in judging the output (Song, *Radiology*).
- Two keeps added in 1b point the same way. Felder et al.'s survey has "benefits … concentrated among experienced users", which is self-reported and may mean experience with the tools. Zhou et al.'s interviews (Wikipedia) found a "participation divide between new and experienced editors".

**The other corrections among the 32 qualifies-claim keeps:**

- **To discard, `bears-on-claim`:**
  - SSRN 6890100 ("synthesizes … then formalizes", no-evidence);
  - Zenodo 22128391: an integrative review of 35 "purposively assembled" sources whose authors call for "a subsequent systematic review" (no-evidence, full text read);
  - Journal of Accounting Education (course GPA; not-work-task);
  - *JCAL* 70318 (learning constructs; not-work-task);
  - JMIR 73233 (only junior physicians took part; no-skill-split);
  - *Sci. Rep.* 66881-8 (course outcomes; not-work-task).
- **To discard, `adjacent-subtopic` / no-skill-split:**
  - the CHI decoupling study: its only split is in divergent thinking by GenAI experience;
  - Ziegler et al., MAPS 2022: perception against acceptance rate, no split.
- **Theme corrected:** IJET 6313, from levelling to verification. The novice gain is from giving the model more context, not from assistance as such, and novices prefer fluent but wrong answers.

### 1b. The 47 `full-text-needed` keeps

- **Fetched:** I used `scholar pdf fetch --text` through the tunnel and curl for 7 Springer, Nature and BMC PDFs, imported into scholar's cache (`p2/ft/fetch-*.tsv`, `p2/ft/ok.tsv`).
- **Decided from the text: 24.**
  - **Kept after the text: 6.** Mihaylova et al. (BEA 2026) and its Underline twin, decided from the same text: 2 records, no difference. Keshireddy et al. (levelling). Gothama Hewawalpita et al. (levelling). Felder et al. (amplification, self-reported). Zhou et al. (amplification, qualitative).
  - **Overturned to discard: 18.** 16 as no-skill-split and 2 as model-only. Mostly the text showed one skill level only (novices, interns, students, specialists, two residents), or no analysis by skill.
- **Decided from the abstract, where the abstract states the design: 2.** Digital Health 20552076261473719: "Four orthopedic specialists", so no-skill-split. *Insight* 70065: "This article argues", so no-evidence with `bears-on-claim`.
- **Summary.** Decided: 26. Kept: 6 (23%). Overturned keep to discard: 20 of 26 (77%; modified Wilson 95% interval 57.9–89.0%).
- **Unread: 21**, plus SSRN 6409098 from 1a, so 22 provisional keeps remain:

| Id | Title | Why not read |
|---|---|---|
| hash:2df517a0669f7f6c | Understanding the Limitations of Using Large Language Models for Text … | no DOI; not fetched |
| 10.17613/1m5s4-pvp67 | AI and Individual Differences … Novice Translators | no open copy |
| 10.17605/osf.io/n95s4 | AI-Driven Democratization of Expertise? … AI-Assisted Novices and Experts | an OSF "Open-Ended Registration"; its file download answered HTTP 500 |
| 10.5281/zenodo.22987398 | Replication Package: Task Performance and Unaided Programming … | data package only |
| 10.2139/ssrn.6409098 | AI-Assisted Development and the Reshaping of Junior Developer Roles | SSRN (403 before) |
| 10.3390/app16136304 | From Manual Ideation to AI-Augmented Exploration … | MDPI 403 |
| 10.1080/10447318.2026.2656818 | Triadic Human–AI Collaboration … | no open copy (T&F) |
| 10.57417/jrnal.11.4_316 | Coding Support Methodology Using Artificial Language … | no open copy |
| 10.1109/icse-companion55297.2022.9793778 and 10.1145/3510454.3522684 | Is GitHub Copilot a Substitute for Human Pair-programming? (two records) | no open copy |
| hash:cf1730855614ea1b | Impact of LLMs on Open-source Innovation: Evidence from GitHub Copilot | no DOI; not fetched |
| 10.5220/0012736200003708 | Generative AI for Productivity in Industry and Education | no PDF |
| 10.1145/3613904.3641917 | Evaluating LLMs on Academic Literature Understanding … | ACM, no open copy |
| 10.1145/3630106.3658941 | "I'm Not Sure, But…" | ACM 403 |
| 10.47363/jaicc/2022(1)e188 | Enhancing Ansible Playbooks with LLMs | no open copy |
| 10.1145/3744916.3773132 | An Eye for AI … | 403 |
| 10.1145/3786583.3786872 | Less Effort, More Productivity … | 403 |
| 10.1145/3797488 | Beyond the Hype: The Efficiency-Throughput Gap with GitHub Copilot | 403 |
| 10.1109/icdel70250.2026.11663855 | GenAI-Supported Problem Solving … Programming Education | no open copy |
| 10.1002/jmri.70140 | LLMs in TN Staging … Nasopharyngeal Carcinoma | no open copy |
| 10.3390/cancers17193198 | LLM-Assisted Calculation of SINS | MDPI 403 |
| 10.1145/3772318.3790988 | Verification Practices of Blind Users … | 403 |

### 1c. The malformed keep

hash:57bedf4327392870 (interviews with 15 consultants on GenAI use across seniority) was kept under `adjacent-subtopic`. I decided it as kept, qualifies-claim, verification. That is how the other qualitative seniority studies of this search were treated (Balasuriya, Ekström).

### Writing the corrections

- **One reset** for all 49 ids I changed: 43 kept and 6 discarded by the LLM (`p2/reset.out`). The note gives the reason; `--by who-gains-redo`.
- **Then one decide:** `scholar sessions decide who-gains --source agent --by "who-gains-redo (agent, claude-opus-5-5; phase 2 check)" --verdicts-file p2/decisions-p2.tsv`. The dry run passed, then the real run: "Marked 10 kept, 39 discarded" (`p2/decide.out`).
- **Quote warnings.** The dry run listed 7 quotes not found in the abstract. All 7 are quotes from full texts, as their reasons say.

## 2. The discard sample (blind second screen)

- **Draw:** `random.Random(20261202).sample(sorted(ids), 100)` over the 1,956 discards. The script is `p2/sample/draw.py`, the ids are in `p2/sample/ids.txt` and the sheet, without the classifier's verdicts, is `p2/sample/sample-001.tsv`.
- **Screen:** one fresh Sonnet subagent with the current brief (`p2/screener-brief-2.txt`, the session's research context with the rule on silence, rule 4 with `bears-on-claim`).
- **Validator:** two paraphrased quotes, whose quote marks I dropped (`p2/sample/repair-log.tsv`); after that it passed.

**Agreement with the classifier:**

| Measure | Value |
|---|---|
| Verdict | 99 of 100 (both discard) |
| Category (adjacent / off-topic / bearing) | 76 of 100; Cohen's κ = 0.54 |
| Exclusion criterion | 80 of 100. Most differences are model-only against out-of-field (10) and no-skill-split against model-only (4) |
| Bearing against not bearing | 95 of 100. The classifier marked no discard as bearing and the blind screen marked 5, so κ = 0 by construction |

**The 5 disagreements, all read by me:**

- **4 records bear on the claim but are rightly excluded.** Three by not-genai: jds.2025.07.026, radiol.251268 and s00330-021-08397-5, all image-detection AI showing levelling. One by not-work-task: L@S 3657604.3662036, where students without prior LLM experience gained more in course scores. The classifier had them as plain adjacent or off-topic. I corrected all four to `<criterion>, bears-on-claim`; the verdict is unchanged.
- **1 record:** hash:19f8ce751dee5484, a thesis on an adoption framework. The blind screen kept it as full-text-needed. I upheld the classifier's discard, because it is an adoption and framework study, not one of task performance.

**Estimates:**

- Verdict errors among the classifier's discards: 0 of 100 (95% modified Wilson interval 0–3.7%).
- Missed `bears-on-claim` tags: 4 of 100 (1.6–9.8%).

I wrote no other verdict of the blind screen to the session.

## 3. The 22 `no-abstract` discards

- **12** have titles that place them in another field or make them plainly off-topic (hardware inference, earnings calls, bone-marrow cytomorphology, letters on medical LLMs, academic cheating). I did not look them up.
- **10** were looked up:
  - `scholar enrich who-gains --fields abstract --enrich-providers openalex,crossref,europepmc,scopus,wos,arxiv --paper-id …` (`p2/enrich-noabs.*`) found 1 abstract;
  - Crossref and OpenAlex REST by DOI (`tools/lookup.py`) found nothing more;
  - Springer pages through the tunnel: one chapter's PDF gave its abstract (stored with `sessions set-abstract`, `p2/abstracts-noabs.tsv`), and two landing pages showed only truncated descriptions.
  - **Found: 2. Left without: 8.**
- **Screened by me:**
  - SSRN 5425555 (junior employment after GenAI adoption, résumé data): discard, adjacent-subtopic, out-of-field. It is a labour-market study.
  - Springer 978-3-032-31660-8_29 (38 novice students, code comprehension with LLMs): discard, not-work-task, `bears-on-claim`. The text notes that the highest-pretest group declined slightly with the LLM.

## 4. Final state of the 2,048 (`tools/p2_final.py`, `p2/final-state.txt`)

**Kept: 59.**

- 37 firm and 22 provisional (full-text-needed).
- By category: qualifies-claim 51, supports-claim 8.
- Theme tags among keeps (a keep can carry two): levelling 18, verification 7, no-difference 7, amplification 7, task-frontier 4, perceived-vs-measured 4, full-text-needed 22.
- The 37 firm keeps are 34 works: two pairs and one replication-package pair are the same study.

**Discarded: 1,989.**

- By criterion: model-only 1,049; no-evidence 247; no-skill-split 210; out-of-field 169; not-genai 159; not-work-task 135; no-abstract 20.
- **`bears-on-claim`: 17** (not-work-task 10, no-evidence 3, not-genai 3, no-skill-split 1). The classifier itself tagged none.
- **Sources:** 1,999 decisions remain the classifier's (llm) and 49 are mine (agent).
- **Firm-keep rate:** 37 of 2,048 = 1.8% (95% interval 1.3–2.5%). Phase 1's sample of 300 had estimated 1.8–6.0% for all keeps of the split tops.

## 5. New sources (`who-gains-redo-2.bib`, 30 entries)

**Checks:**

- `scholar prov check who-gains-redo-2.bib --quotes --metadata` (`p2/prov-check-2.txt`): 30 entries, 0 errors; quotes 30 found, 0 not found, 0 not checked; metadata 27 agree, 0 differ, 3 not checked.
- The 3 unchecked: the Zenodo and figshare DOIs, which I checked by hand against DataCite (titles, creators and year agree; the Zenodo package names its authors "anonymous"), and the thesis without a DOI (its OpenAlex record).
- `check_provenance.py --quotes --text …` (11 full-text entries): "All entries carry complete provenance. Result: OK" (`p2/check-provenance-2.txt`).
- Abstract-level entries say so in VERIFIED and are marked as corroboration.
- One entry needed care: AJR's file in scholar's cache turned out to be a Chinese translation of the abstract, so Song et al. (*AJR*) is cited at abstract level.

None of the 37 firm keeps is in who-gains.bib, newer-models.bib or who-gains-redo.bib. Amplification and no-difference come first in the table.

| Key | Design | Finding (one clause) | Direction | Read |
|---|---|---|---|---|
| Anon2026LLMInspection | crossover experiment, 34 novice inspectors | LLM support lowered smell-detection accuracy | less skilled harmed (no expert arm) | abstract |
| Ocheja2025Supporting | controlled experiment, 16 educators | gains in efficiency and quality for intermediate, not novice, PBL users | amplification (domain experience) | full text |
| Song2026Determinants | reader study, 10 readers | expertise protects against accepting wrong LLM advice | verification | abstract |
| Mukharror2025Use | 4 prompters, HAZOP | LLM accuracy correlates with prompter experience | amplification (n = 4) | abstract |
| Zhou2026LLMsWikipedia | interviews, Wikipedia editors | LLMs widen a participation divide in favour of experienced editors | amplification (qualitative) | full text |
| Felder2026Adoption | survey (n = 109) and interviews | self-reported benefits concentrated among experienced users | amplification (self-reported; tool experience?) | full text |
| Mihaylova2026Effects | course data, three LLM feedback types | hint-type × student-level interactions not significant | no difference | full text |
| Li2026Diagnostic | reader study, 27 intermediate and 15 senior physicians | group-by-stage interaction not significant (P = .10) | no difference | abstract |
| Lee2026Improving | 3 residents and 3 radiographers | improvement consistent across professions (p = 0.43) | no difference | full text |
| Oveisi2026LLMMediated | experiment, LLM vs no LLM | LLM × expertise on performance all ns | no difference | full text |
| Arsenault2026Whose | survey experiment, public comments | assistance did not favour any educational group | no difference (between groups, as Haslberger) | abstract |
| Ochoa2025Exploring | lab experiment, all with ChatGPT | novices and experts reached similar scores | no difference (no no-AI arm) | full text |
| Gao2026SkillLeveling | experiment, 162 participants | novices gain inside the frontier, experts near it | task-frontier | abstract |
| Bergenholtz2026Leveling | experiment in ill-defined exams | low performers improve, high performers decline | levelling on an ill-defined task | abstract |
| Verger2026Using | 55 engineering students in exams | scores rise, answer quality falls on critical-analysis questions | task-frontier | abstract |
| Gurlek2026Generative | DiD, health system | largest gains for less experienced clinicians | levelling (field) | abstract |
| Kwon2026LargeLanguage | panel of 4,582 scholars | junior scholars gain more, about 1% less per year of experience | levelling (observational) | abstract |
| Kim2026Expertise | reader study, 12 readers | LLM benefit falls with experience (β = −0.10, p = 0.005) | levelling | abstract |
| Yang2026Bridging | juniors randomised, seniors as comparator | juniors with AI approach but do not reach seniors | levelling (partial) | abstract |
| Song2026HumanintheLoop | reader study, 10 readers | residents gain more (16.1 vs 9.2 points) but switch to wrong answers more often | levelling with a verification caveat | abstract |
| Wang2026LargeLanguage | 4 readers | larger gains for juniors | levelling | full text |
| Kim2026Enhancing | 3 readers | gains of 6.5, 14.3 and 24.0 points from most to least experienced | levelling with a verification caveat | abstract |
| Song2026Impact | 2 radiologists and 3 trainees | trainees improve on both measures | levelling | abstract |
| Ba2026Clinicians | randomised crossover, 7 clinicians | "skill-level equaliser effect" | levelling | abstract |
| Jiang2025Performance | 2 junior and 2 senior ED physicians | assisted juniors match unassisted seniors | levelling | full text |
| Keshireddy2025LowCode | system paper and evaluation | juniors had the highest boost (38%) | levelling (weak venue) | full text |
| GothamaHewawalpita2026AIAssisted | two experiments | +35% for undergraduates against +26% for postgraduates | levelling (no formal test) | full text |
| Yuan2025Research | art and non-art students | +27% for non-art against +9% (n.s.) for art students | levelling | abstract |
| CarlheimMuller2026Modes | interviews, 15 consultants | GenAI use varies by seniority, with a verification paradox | verification (qualitative) | abstract |
| Silveira2026When | course study, 101 students | perceived productivity against conceptual errors | perceived-vs-measured | abstract |

**Firm keeps not given an entry**, because they are weakest or duplicates:

- 10.1109/tits.2025.3631667 (AutoFPDesigner, a system paper: "bridges the skill gap between experts and beginners", levelling, weak).
- 10.1002/advs.202515864 (OBUSight, a system paper: "especially for less experienced clinicians", levelling, weak).
- 10.2196/59902 (laypeople with ChatGPT against junior residents, no unassisted baseline; levelling, weak).
- 10.24425/ijet.2026.6313 (novices gain more from context enrichment and prefer fluent wrong answers; verification).
- Duplicates already covered by an entry: hash:8a70da8ef4c3bf58 (= Kwon2026LargeLanguage), 10.48448/gzn9-jq37 (= Mihaylova2026Effects) and 10.5281/zenodo.23599361 (= Anon2026LLMInspection).

## 6. What is new against the chapter (Results and Conclusion as they stand)

**Amplification in the work.**

- The chapter says that where the more skilled gained more, "the skill was practice with the AI itself". Ocheja et al. (full text) is a small controlled experiment in which domain experience decided the gain. Mukharror et al. (n = 4) points the same way.
- Both studies are weak; they make the sentence untrue as a universal.
- Felder et al. and Zhou et al. add self-reported and qualitative support.
- The inspection experiment is a second case, after Kim2024Helping, of novices harmed on a task whose output must be checked.

**Open-ended tasks.** Bergenholtz et al. found levelling on an ill-defined exam task. The levelling there came about through copying the chatbot's output: a counter-case to "on open-ended tasks … those who cannot judge the output gain less", worth a sentence.

**The task split.**

- Gao et al. (162 participants) is the first new experiment that varies the AI's frontier and finds the direction flipping. It strengthens the Conclusion's first paragraph.
- Verger et al. (exams) shows the same on critical-analysis questions.

**No difference.** Six studies: Mihaylova, Li (orthopaedics), Lee, Oveisi, Arsenault (between educational groups, beside Haslberger) and Ochoa. They add to the chapter's "No difference by skill" paragraph.

**Levelling.** Two field and observational studies in new occupations, Gurlek et al. (clinicians, DiD) and Kwon et al. (scholars), plus a dozen small clinical reader studies, repeat the "Levelling on well-defined tasks" pattern. Several also report that the less experienced accept wrong suggestions more often (AJR, KJR), which fits the verification half.

## 7. Not done, and problems met

- **Not done:**
  - the 22 provisional keeps, unread (list in 1b);
  - none of the other 1,856 classifier discards checked beyond the sample of 100;
  - no `scholar llm sample` draw. The skill's section 8 suggests one; team-lead's brief specified the seeded sample in section 2, so I used that.
- **The classifier's tags.**
  - Several keeps carry two theme tags (for example levelling and verification); I left those as they were.
  - The classifier never used `bears-on-claim`. 17 records now carry it: 11 corrected firm keeps (1a), 1 full-text keep (1b), 1 no-abstract record and 4 sample discards.
- **Fetch failures:**
  - publishers: MDPI 403, ACM and T&F 403;
  - OSF's file download answered HTTP 500;
  - **a wrong file in scholar's cache:** for the AJR article, `scholar pdf fetch` delivered a Chinese translation of the abstract and reported it as OK. Worth a look by the scholar session.
- **No edits** to any `.tex` file, `contents.nw`, the tracked `.bib` files or the skills. No build, commit or push. No `llm classify`, TUI or `sessions chain`.
