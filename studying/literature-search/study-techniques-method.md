# study-techniques: how the review was done

The record from which the chapter's Method section is written. Every step
that decided what the chapter can say is here, in order, with its numbers,
its checks and what went wrong. Working files are named relative to
`study-techniques-runs/v2/` (not in git, for size); what a reader needs to
repeat the work is in git: `study-techniques-queries.sh`, and the briefs and
scripts in `study-techniques-protocol/`.

## 1. Question

Which ways of studying lead to learning that lasts, and how strong is the
evidence for each? A way of studying is anything a learner can choose to do
with the material or with the study time in order to learn. Second part: do
learners' judgements of how well a way works differ from how well it works?

The review is **exploratory**: the themes (ways of studying) are the result.
A claim to test stands beside the question (testing oneself and spacing work
best, and so on), so that evidence against it is also marked.

## 2. Why the review was redone

The first review (21 December 2026, daytime) searched for seven named ways
of studying: 14 of its 16 queries named one of them. It could therefore not
say that no other way does as well. Its screening rested on the same seven.
The author asked for open searches and an open screening context. The first
review's queries were kept, in the same session (author's decision).

## 3. Searches (21 December 21:03 to 22 December 01:17)

- Seven open queries, O1 to O7, that name no expected way of studying and no
  direction of a finding; text, reasons and variants per database in
  `study-techniques-queries.sh`. Words were first read from what authors
  write (seven plain questions to OpenAlex's search by meaning).
- Databases: OpenAlex, Semantic Scholar, Scopus, Web of Science, IEEE Xplore,
  arXiv, on title and abstract, all years, no limit on the number of hits.
  DBLP answered with a page that stops automated clients: not searched.
- Hits per query and database: `study-techniques-protocol/hits-per-query.md`. Queries over a database's paging
  limit were split by year. Semantic Scholar drops the stop words of a phrase
  and arXiv refuses long queries, so both got variants.
- **Known studies.** Nine meta-analyses on ways outside the seven, found by
  meaning and not by the queries' words. O1 to O3 returned seven; O4 was added
  for the other two (note-taking). All nine are returned by an open query.
- **Check by meaning**, twice, five questions each. Repairs by concept: O5
  (strategy training, self-study), O6 (Spanish and Portuguese), O7 (study
  methods, meta-cognitive, learning to learn). 51 works judged relevant are
  still in no answer (`check/missing.json`).
- One Web of Science record could not be read by the tool and is missing.
- Result: **176,828 records** in the session, 90,446 of them found only by
  the open queries. The number is high on purpose (no limit, all years) and
  because "to learn" (O3) and "meta-analysis" with "learning" (O4) match much
  that has nothing to do with studying.

## 4. Screening

### 4.1 Who screened

AI agents: Claude Sonnet 5.6 (`claude-sonnet-5-6`, effort medium), started
as separate processes that could only read and write files, with no web
access and no other settings. Each got 100 records or fewer in parts of 20,
and had to write one part before reading the next. Every process's own usage
report was checked for the model that really ran. **No person has reviewed
the decisions.**

### 4.2 Criteria

Context, label meanings, rules and themes: `study-techniques-protocol/
screening-brief.md`. In short: kept if the title and abstract report a
review or a comparison of a way of studying measured on learning, or
learners' judgements set against evidence; an unexpected way is never a
reason to discard; a criterion about what a paper reports is used only when
the abstract says so; every decision has its own reason, and quotes in it are
verbatim. Themes were given as a list and screeners coined new ones;
near-duplicates were merged after each round (`agents/map.tsv`).

### 4.3 Choice of model and rules (trial)

- 200 records were screened by Sonnet 5.5 and by 5.6. They agreed on keep or
  discard for 83 per cent and on the category for 71. The 57 disagreements
  were judged by the orchestrating agent and, without seeing its answers, by
  a second agent (54 close calls). 5.6 missed fewer relevant records (5
  against 10) and kept more doubtful ones (17 against 2): 5.6 was chosen,
  since a wrong keep can be removed later and a wrong discard is not seen.
- The disagreements came from borderline kinds of record, so rules a to g
  were added (six approved by the author, g by the agent). With them 5.6 kept
  41 of the 200 instead of 62. Rule b at first threw out two relevant studies
  and was reworded before the full run.
- Two early trial runs were discarded: agents asked for one model had run on
  another. Hence the check in 4.1.

### 4.4 Rounds

The 5,222 decisions of the first review were reset and made again.

| Round | Records | Kept | Discarded |
|---|---:|---:|---:|
| 1. Every record among the first 100 of some answer sorted by relevance, all records decided before, and 69 found by meaning or known | 8,071 | 2,962 | 5,109 |
| 2. Random sample of the rest, 200 per rank group (seed 20261222) | 600 | 92 | 508 |
| 3. All records ranked 101 to 300, and reviews (by title words) ranked 301 to 1000 | 15,393 | 3,987 | 11,406 |
| **Sum** | **24,064** | **7,041** | **17,023** |

- The sample decided round 3. Share kept: 27 per cent at ranks 101 to 300,
  16.5 per cent at 301 to 1000, 2.5 per cent below that or without a rank.
- 325 records of round 3 are **held**: they have no abstract, and the look-up
  was not finished (daily quota of IEEE). Decided on 23 December (5.6).
- 152,439 records were never screened. From the sample, about 7,000 of them
  would probably have been kept: **about half of what the agents would keep
  has been found**, and the unscreened half is mostly single studies, since
  round 3 took the reviews down to rank 1000.
- Screening stopped there (author's decision, 22 December): the chapter is
  built from reviews and meta-analyses, for which the coverage is best.
- Cost at list price: 41.5 + 3.6 + 90.4 = about 136 US dollars.

### 4.5 Checks

- Mechanical, before anything was saved: every record answered once, only
  defined labels, own reasons, varied confidence, quotes verbatim. Records
  that failed were screened again; near-verbatim quotes lost their quote
  marks (`agents/import/repairs.tsv`, `agents/round2/repairs.tsv`).
- After saving: a fresh export compared with the agents' files, all 24,064
  decisions equal.
- Read by the orchestrating agent: round 1, 40 keeps (5 doubtful) and 40
  discards (1 wrong or doubtful); round 3, 30 keeps (4 doubtful) and 30
  discards (none). About one keep in eight is doubtful.

### 4.6 What the kept records are

1,679 reviews or meta-analyses and 5,362 single studies; 357 themes, 94 of
them on one study only. 661 kept records say nothing about the result in the
abstract ("full text needed"). 4,137 discarded records bear on the question
but meet an exclusion criterion: 2,216 something only a teacher or a course
can do, 1,000 without own data, 536 motor skills, 210 reading fluency, 94
clinical, 81 on mechanism only. 820 records on the subject have no abstract.

## 5. From records to findings

### 5.1 Reviews (22 December, from 16:15)

"Supports" and "qualifies" are relative to the claim, so they do not say
whether a way of studying works: a review showing that concept maps help is
"qualifies". The direction was therefore extracted from every review.

- Input: the 1,679 reviews, 57 repeats of a title removed, **1,622**, in
  random order (seed 20261222), 17 batches. Same model and set-up as in 4.1.
- Per review and way of studying: kind of review, number of studies, **what
  the way was compared with** (nothing, usual teaching, passive study,
  another active way, a version of itself, not stated), direction on learning
  (better, no difference, worse, mixed, not stated), pooled effect as
  written, result on a delayed test, a verbatim quote, the main limit. Brief:
  `study-techniques-protocol/extraction-brief.md`.
- Why the comparison: effects from different comparisons cannot be ranked. A
  gain over no intervention is easier to get than a gain over rereading.
- Trial on 100 reviews: 22 read against their abstracts by the
  orchestrating agent, no error found. The number of studies, the effect and
  the quote are checked by script against the abstract.
- Run: 17 batches, 1,924 rows, 10.84 US dollars at list price, all by
  Sonnet 5.6. Every review was answered. The check listed 12 rows: 11 numbers
  of studies that are a sum or a number in words (kept), and one quote with
  words left out (corrected).
- Read against the abstracts after the run: 24 random rows (no wrong
  direction), and part of the 51 rows with "worse" or a fading effect. "Worse"
  mostly means worse than another active way, not harmful.
- 151 of the 1,622 have no finding on learning in the abstract. The other
  **1,471 reviews** gave the 1,924 findings, `review-findings.tsv`.

What the abstracts can and cannot show:

- 1,649 of 1,924 findings (86 per cent) say "better", 124 mixed, 72 no
  difference, 35 worse, 44 nothing.
- 1,421 (74 per cent) do not say what the way was compared with. 179 compare
  with usual teaching, 113 with a version of itself, 75 with another active
  way, 72 with passive study, 64 with nothing.
- The harder the comparison, the fewer gains: better in 57 of 64 against
  nothing, 63 of 72 against passive study, 47 of 75 against another active way.
- 93 (5 per cent) say anything about a delayed test: 71 lasted, 6 grew, 16
  faded.

So the abstracts show **where** there is evidence, not **which way is best**.
A ranking needs the full texts of reviews that compare ways with each other
or with rereading, and that report delayed tests. The table by group is
`groups-table.md` (a review counts once per group; groups in `groups.tsv`,
made by the orchestrating agent), and per way `ways-table.tsv`.

### 5.2 Central reviews in full text (22 December, from 17:30)

- **Choice.** 42 reviews for 15 ways of studying that a student can choose
  (testing to highlighting, studying with others, planning and checking) and
  for feedback as a condition. Rule: pooled reviews of broad groups of
  learners and material; first those that compare ways with each other or
  tested later, then the broadest or newest; two to four per way. Chosen by
  the orchestrating agent from the 1,471, approved as a selection by the
  author. No pooled review of **rereading** alone was found: it is covered
  through the reviews of testing and of ten techniques.
- **Getting the texts.** Open copies, the university's subscriptions through
  its network, university repositories, authors' pages and preprints. A bot
  check was a stopping point. 27 of the 42 were obtained.
- **Not obtained: 15** (`reviews-not-obtained.tsv`), among them all three on
  note-taking in lectures and preparing to teach by Kobayashi (2005, 2006,
  2019), outlining (Ponce 2023), practice tests (Adesope 2017) and writing to
  learn (Graham 2020). They are used from their abstracts only and marked so.
  Others were added so that ways with few texts got more
  (`reviews-read.tsv`).
- **A mistake, corrected.** A review of problem posing (Zhang, Stylianides and
  Stylianides 2024, 10.1186/s40594-024-00507-1) was first added in place of one
  not obtained, from its title, and called a relevant work that the searches
  had missed. Its criteria admit only studies of how to get better *at* posing
  problems, not of learning *by* posing them, so it does not bear on the
  question. It is not used.
- **A search gap found this way.** Asking why the searches did not return it
  showed a real fault. O4, the broad query for syntheses, requires a form of
  "learn"; many syntheses say "achievement", "performance" or "comprehension"
  instead. OpenAlex holds 1,963 works with a word for meta-analysis, one for
  students and one for achievement or comprehension, but none for learning
  (22 December; 1,941 different titles). The session has 198 of them; 1,743
  are missing, 1,480 of these with an abstract. Most are on other subjects
  (parents, school policy, health). By their titles, 59 name a way of
  studying in this review, 43 of them as syntheses; read by title, about 20
  to 25 look relevant (homework, peer tutoring, strategy instruction, concept
  maps, one on mnemonics). None is on spacing, and one on quizzes (Kahoot).
  Neither the nine known studies nor the checks by meaning had shown this.
- **Reading.** Agents (Claude Sonnet 5.6) with scholar's own tools (outline,
  search, regular expressions, passages, sections) from one shared server
  that only reads. Nine agents with about four papers each, the reviews of
  one way spread over different agents. Brief: `reading-brief.md`. Per
  review: the effect in all, by comparison, by delay, by kind of test, by
  learners, material and setting, what it depends on, reversals, publication
  bias, quality, and what learners believe. "Not reported" is an answer and
  names what was searched for.

- **Result.** 37 reviews read in full by ten agents, 921 facts
  (`study-techniques-protocol/full-text-findings.tsv`), each with a verbatim
  quote and its place. Reading and checking cost 16.39 US dollars at list
  price.
- **Check 1, by script.** For the first 35 reviews, 863 facts: 84 say "not
  reported"; of the other 779, every quote is in the text word for word (four of
  them run across a page break). One printed number was not
  found by the script; it is a rounding (0.05581 as 0.056).
- **Check 2, by other agents.** Each of the 779 facts was judged against the
  text around its quote by an agent told to assume errors
  (`checking-brief.md`): 227 fully shown there, 500 with something in the row
  not shown in that passage (mostly a number of studies or an interval that
  stands in a table), 47 not shown there, **5 wrong**. The five, and three
  imprecise rows, are corrected. The two reviews on problem posing were
  checked by script only.
- **Check 3, by the orchestrating agent.** The 20 numbers that carry the main
  comparison were looked up in the papers: all agree. Every number the
  chapter cites is to be looked up in the same way.
- **Caution.** PDF extraction loses minus signs in some papers. An interval
  printed as [0.005, 0.194] beside p = .062 is [-0.005, 0.194].

### 5.3 Closing the gap (22 December, from 17:45)

- **Query O8** (`study-techniques-queries.sh`): synthesis words, learners and
  words for the result (achievement, performance, comprehension, recall,
  retention, vocabulary, knowledge, problem solving), without any form of
  "learn". O4 and O8 together are one query. Requested by the author, who had
  earlier stopped the screening.
- Hits: OpenAlex 3,317; Semantic Scholar 2,566; Web of Science 1,774; Scopus
  1,749 (one could not be read; Scopus refuses a bare NOT, so O8n says AND
  NOT); arXiv 4. IEEE: its daily quota was spent; run on 23 December, 7 hits (5.6).
- **4,283 works new to the session** (181,111 records in all); 2,563 have the
  title of a synthesis and are screened. The other 1,720 are not: 1,092 name a
  meta-analysis only in the abstract. 25 of those were read by title: none on
  a way of studying.
- 567 of the 2,563 had no abstract; after the look-up 205 (68 of them wait for
  IEEE).
- Same screener, brief and checks as in section 4; the brief's list of themes
  grew by the 103 of round 3.
- **Screen.** 2,563 records, 15.04 US dollars. 2,495 imported: **296 kept**,
  2,199 discarded; an export matched every decision. The other 68 wait for the
  look-up in IEEE. Read by the orchestrating agent: 20 keeps (about 3
  doubtful) and 25 discards (none wrong). In the session now: 26,559 decided,
  7,337 kept, 1,974 of them reviews or meta-analyses.
- **Findings** of the 286 new reviews extracted as in 5.1 (1.79 US dollars; 4
  numbers of studies not found as written by the script, no other problem).
  In all 1,908 reviews, 1,736 with a finding on learning, 2,218 findings:
  1,891 better (85 per cent), 146 mixed, 88 no difference, 45 worse, 48
  nothing. Not said what it was compared with: 1,638 (74 per cent). Better in
  62 of 69 against nothing, 65 of 75 against passive study, 55 of 89 against
  another active way. A delayed test: 107 (5 per cent); 80 lasted, 6 grew, 21
  faded. These replace the numbers in 5.1.
- **Did the gap matter?** For testing (2 more reviews), spacing (1) and mixing
  (1) no. For notes by hand against typed it made the answer less certain: a
  meta-analysis of 24 studies found by O8 (10.1007/s10648-024-09914-w) finds
  a small advantage for handwriting (g = 0.25), where the one read before,
  with 8 studies, finds none (g = 0.04). Its table of earlier syntheses has
  two more that find a small advantage (0.25 and 0.14) and one more that
  finds none (0.01). All are reported.
- Five of the new reviews were chosen to be read in full and four obtained
  (the fifth, on procrastination, 10.3390/educsci14030323, was refused by the
  publisher). Read by one agent from the text files, since `scholar` was in
  use elsewhere; 88 of 88 quotes found by script; not judged by a second
  agent. In all **41 reviews read in full, 1,024 facts**.

### 5.4 Writing and reviewing the chapter (22 December, evening)

- Written by the orchestrating agent from the findings. A script checked that
  every number beside a citation in the results and the discussion is printed
  in the cited source (178 numbers; two are our own counts).
- **Independent review** by another agent, told to assume errors, against all
  1,024 findings: 25 points, nearly all accepted
  (`study-techniques-protocol/chapter-review.md`; its line numbers are those
  of the draft). It found overstatements that
  no check of numbers could find. Among them: the newest synthesis on notes
  had been called the largest; the gain from planning had been said not to
  fade, though three abstracts in our own table say that it does in part;
  corrected effects had been left out for two favourable results (transfer of
  testing 0.17, mixing 0.29); and a slide said that ways beat reading again
  that had been compared with something else. The method counts and both
  tables of results agreed with their sources.
- Not printed: the kept records (author's decision). They are in a file, since
  23 December together with the discarded ones (5.6).

### 5.5 Signs lost in the text of PDFs (23 December, 00:18)

- **Why.** A test of another tool showed that the text of some PDFs lacks
  "=", "<" and minus signs. A lost minus shows a harmful effect as a helpful
  one, and a check of quotes against the same text cannot see it.
- **How.** The 40 PDFs behind the full-text findings were read by a second
  program (`pdftotext`), and every number with a minus there was looked for
  with a minus in our text. The remaining paper (10.3390/bs15060771) was read
  from XML. The recorded estimates were also compared with their intervals.
- **Found.** "=" is missing or garbled in four papers (10.1037/bul0000309,
  10.1037/a0037559, 10.1037/0033-2909.132.3.354, 10.3389/feduc.2021.581216),
  and minus signs in the first three of them.
- **Effect: none of the 1,024 facts changes direction.** Two facts rest on a
  number whose minus was garbled, both the lower end of an interval, and both
  had been recorded with the minus: testing against other active ways, 0.095
  [-0.005, 0.194], and testing after at most 50 % success without feedback,
  0.03 [-0.21, 0.27] (the second also seen on the PDF's page). In the third
  paper the lost signs are in two tables of gains, which the reader had not
  copied; the two t values taken from there favour the longer gap, as
  recorded (6.4 against 17.5; 1.5 against 10.3).
- **Second check, 23 December, 07:20.** Some fonts lose the minus in both
  programs. So the characters drawn on the pages were read instead: every one
  before a number that the PDF does not name was listed for all 40 PDFs
  (`check_lost_signs.py` of the `backing-claims` skill, with PyMuPDF). It
  finds the three papers above and one more, 10.1002/rev3.3266, with six lost
  minus signs. Five are in tests for publication bias, recorded only as not
  significant (pages 19 to 21); the sixth is an effect of -0.39 that it cites
  from 10.1037/bul0000209 (seen on page 24), which we recorded from the
  original, with its minus. The other places are in formulas. **Still no fact
  changes.**
- The same list was made for 98 more PDFs of works cited in the three decks
  (`ltnotes.bib`): no number cited from them has a lost minus. For 80 cited
  works no PDF was found in scholar's store.
- **Not covered:** signs inside pictures, and the findings taken from
  abstracts, which come from the databases and not from PDFs.

### 5.6 The last records (23 December, from 01:07)

- **O8 on IEEE:** 7 hits, 2 new to the session (181,113 in all). The few hits
  are right: without the exclusion IEEE has 84, and 77 of them use a form of
  "learn", which O4 had fetched. One of the two has the title of a synthesis
  (10.1109/TE.2022.3159765); it was screened as in section 4 and kept, on the
  borderline (confidence 0.5). The other was not screened, as in 5.3. The new
  keep came after the extraction of findings and is not in those numbers.
- **The 393 held records** (325 + 68) were looked up once more. None gained an
  abstract. For 196 every database answered. For the other 197 all but IEEE
  did: its quota of 200 look-ups ran out again. None of the 393 has a DOI with
  IEEE's own prefix (10.1109, 4,457 of the 4,762 records that IEEE gave this
  session), and the four prefixes that occur in both groups stand for other
  journals and books. So a missing abstract at IEEE is unlikely, and the 393
  were decided from their titles as `no-abstract`, 197 of them with scholar's
  option `--without-abstract`.
- **Import:** 394 decisions, 1 kept and 393 discarded; an export matched every
  one, and no other record changed.
- **Final numbers:** 26,953 decided: 7,338 kept (1,975 with the theme
  evidence-synthesis) and 19,615 discarded, 1,460 of them without an abstract;
  154,160 never screened. 26,953 = 8,071 + 600 + (15,393 + 325) + (2,495 + 68
  + 1). These replace the numbers in 5.3.
- **The author's sample** was drawn after this import, seed 20261223: 50 of the
  7,338 kept and 50 of the 19,615 discarded, not yet reviewed.
- **Every decision** is in `study-techniques-protocol/screened-records.tsv`:
  the kept records first, then the discarded, with the criteria or themes, the
  reason and who decided. It replaces `kept-records.tsv`.
- scholar fc2477e.

### 5.7 The zeros of arXiv (23 December, 14:10)

- **Why.** scholar can record 0 hits when arXiv refused a request or sent a
  broken page (scholar #921).
- **How.** M1 and O6, the two cells with 0 for arXiv, were sent to arXiv's
  API directly, whole and in shorter parts that together cover the query (6
  parts for M1, 4 for O6), since long queries had given false zeros before.
- **Found.** Every request was answered (HTTP 200) with a total of 0, and a
  query known to match returned 11. Both zeros stand.
