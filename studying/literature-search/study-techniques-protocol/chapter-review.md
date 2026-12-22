# Review of study-techniques-chapter.tex and the lecture changes

Files: "ch" = studying/literature-search/study-techniques-chapter.tex; "nw" = studying/contents.nw;
"F" = full-text-findings.tsv; "A" = review-findings.tsv (abstracts); "M" = study-techniques-method.md.
I read all 1,024 rows of F and the provenance of the 87 works the chapter cites. I did not open any paper.
Ranked by importance.

## A. Wrong or contradicted by our own files

1. **Notes by hand: "the largest study of studies so far" is false, and syntheses that disagree are left out.**
   nw 241-245; ch 59-61 ("the largest study"), ch 452-458.
   - F, Flanigan (s10648-024-09914-w), row "reversal ... earlier meta-analyses": Voyer 2022 g = +0.008 [-0.16, 0.18], **k = 73**, not significant (Flanigan: 49 effects). A, note-taking rows: a 2022 dissertation with **33 studies**, g = 0.144 (10.18297/etd/3982), and a 2020 meta-analysis of 14 studies, r = -.142 for electronic notes. Flanigan has 24 studies.
   - Same review: "for practically all learning outcomes assessed, there are more studies that detected no achievement advantages for either note-taking medium".
   - The text offers "tests at once and no review" as the reason for the disagreement. Flanigan finds a lead also on immediate tests (0.229) and without review (0.208), so that does not explain it.
   - Ch 458 "reviewing the notes matters more": no row compares the two. 0.42 is the lead of handwriting *among those who reviewed*, not the effect of reviewing.
   - Proposed (lecture): "Whether you write by hand or type seems to matter little. One study of studies finds that those who write by hand do a little better\autocite{Flanigan2024Typed}; others find no difference\autocite{Urry2021Dont}."
   - Proposed (ch 452-458): add "Another synthesis, with 73 effects, finds none (0.01), as reported in the first", and end: "Handwriting may thus help a little, or not at all." Ch 60: "It brought in a larger study ...". Also adjust search-appendices.tex ("changed one answer: whether notes by hand are better") to "made one answer less certain".

2. **"The gain does not fade" (planning and checking) rests on one abstract, and our own table has three syntheses where it fades.**
   ch 565-567. A: metacognition training in young children 0.48 to 0.29 (10.1007/s11409-024-09405-x); learners with learning disorders 1.10 to 0.76 (10.1177/00222194261503234); reading interventions 0.37 to 0.22 (10.1177/0022219414528540). ch Table 2 itself prints "8 / 3" for this row. The learners are also not named: the bib entry says "pupils".
   Proposed: "In one synthesis of 48 interventions, the gain was 0.50 at the end and 0.63 at a later test \autocite[abstract only]{DeBoer2018Longterm}. Three other reviews, of young children, of learners with learning disorders and of reading instruction, report from their abstracts that part of the gain fades (\cref{study-techniques:groups})."

3. **The limitation "Nothing here rests on them alone, except ... reviewing notes and on outlines" is false, and the count differs from the Method.**
   ch 738-740 against ch 161-164. These also rest on an abstract alone: the gain "does not fade" (DeBoer), "even after a delay" for teaching (Kobayashi 2019), writing about the subject 0.30 (Graham), short against long gaps in language learning (Kim), taking notes "modest" (Kobayashi 2005). The claims that the gains from teaching and from planning last have no other source here.
   Count: "Fifteen more ... refused" (161) but "Fourteen ... could not be opened" (738). M 5.2 has 15 of 42 not obtained, one of which was read in its published version, and M 5.3 adds one refused: 15 still unread.
   Proposed: "Fifteen of the reviews chosen could not be opened in full. Several statements rest on their abstracts alone: on taking and reviewing notes, on outlines, on writing about the subject, on gaps in language learning, and on whether the gain from teaching others and from planning lasts."

4. **Lecture frame title "Other active ways also beat reading again" is not supported by two of its three items.**
   nw 217-226. *Map it*: against studying a text, making maps gives 0.33 [-0.32, 0.97], not significant (F, Schroeder; the chapter says "unclear"). *Plan and check*: compared with no training, not with reading (F, Theobald: "VS nothing"). Only *Teach it* has that comparison (0.38).
   Proposed title: "Other active ways help too". Proposed for the map: "Making your own concept map helps more than a lecture; against reading the text the lead is uncertain".

5. **"Making your own map helps more than studying a ready-made one" is told as a direct comparison.**
   nw 221; ch 427-428. F, Schroeder, row "constructing vs studying maps": "Confounded with control condition (lecture more common for construction)"; quotation: "relative to respective comparison conditions". For the sister technique, graphic organisers, own against given does not differ (0.70 against 0.60, p = .310), and corrected the order is reversed (0.26 against 0.37) (F, Ponce 2025). The chapter gives these numbers without saying so.
   Proposed: "Making them shows a larger gain (0.72) than studying ready-made ones (0.43), but the two were mostly compared with different things." And for organisers: "Making one's own is not clearly better than being given one."

6. **"1,024 findings, each with a word for word quotation that a script found in the paper" is false.**
   ch 159-160. 103 of the 1,024 rows have "-" as quotation (they say "not reported"). M 5.2: 84 of the first 863 have none.
   The check is also told too favourably (ch 160-162): M 5.2 says of the 779 that 227 were fully shown by the passage, 500 had something not shown there, **47 were not shown there**, 5 were wrong. The problem-posing, handwriting, tutoring and social-media reviews were not checked by a second agent at all.
   Proposed: "This gave 1,024 findings. About a hundred say that the review does not report something; the others have a quotation that a script found in the paper. For 779 a second agent compared the finding with the text around the quotation: five were wrong and are corrected, and for 47 the passage did not show the finding. Six reviews, read last, had no such second check."

7. **Spacing: the evidence for learning that lasts is told as stronger than it is.**
   ch 325-331, 598-599, 763.
   - F, Cepeda: "80% of difference data used retention under 1 day, 4% over 1 month"; only one massed/spaced comparison over 30 days; 1 day and 2-7 days not significant on their own. The chapter omits all of it, although the question is about lasting learning, and it criticises Donoghue for the same weakness.
   - F, Mawson: "larger effects at longer delays and higher levels of education" is "Qualitative grouping only, not tested statistically"; "few university classroom studies"; no test later than 42 days; Egger significant (p = .007), no corrected value.
   - F, Latimier: delay is not a moderator (p = .78).
   Proposed after the Cepeda quotation: "But four in five of the comparisons tested within a day." For Mawson: "The effects tended to be larger at longer delays, but this was not tested, no test came later than six weeks, and small studies may have inflated the average."
   Add to Limitations or Conclusion: "strong that they help on average, less so for months".

8. **Transfer of testing: the correction for missing studies is left out.**
   ch 300-303 and 620-623. F, Pan & Rickard: "highly significant effect ... suggesting publication bias"; corrected 0.17 without moderators, against 0.40 (another row calls the corrected value "effectively zero"; look it up before printing); material not practised: 0.16, not significant, corrected -0.32. The paragraph "Missing studies" instead uses testing as the example of what stays (0.48 of 0.50). It also omits Rowland's 0.58 published against 0.25 unpublished (given without numbers in Limitations).
   Proposed: "New kinds of questions gain too on average ($d=0.40$, corrected 0.17) ... Material that was read but not practised did not gain significantly (0.16)."

9. **Mixing: the corrected value is left out.**
   ch 356-357 and 620-623. F, Brunmair: trim-and-fill g = 0.29 [0.20, 0.38], 23 studies missing; and mixing helped when items followed directly on each other (0.73) but not significantly when they were spaced (0.22). Other techniques get "corrected" in text and table.
   Proposed: "The average over 59 papers is $g=0.42$, corrected 0.29, ..."

10. **Spacing in schools 0.20 is not against massed practice.**
    ch 341-342. F, Ruitenburg: 0.20 pools massed *and less spread-out* practice; against massed practice it is **0.39** (p < .001), against less spread-out not significant (p = .59). The text uses 0.20 as evidence that spacing against one go is smaller in real classes. Likewise the difference between maths taught in isolation (0.43) and in courses (0.24) is not significant (F, Murray, p = .095), and spacing is mixed up with interleaving there.
    Proposed: "in primary and secondary classrooms 0.20, or 0.39 where the others practised in one go".

## B. Conclusions that the Results do not carry, or that contradict them

11. **Conclusion and Discussion: "mostly compared with passive study".**
    ch 754-757, 713. Not so for four of the six ways listed: planning was compared with no training; studying with others with working alone, no tutoring or no script; maps against text not significant; drawing against a mix. In the abstracts 74 per cent do not say.
    Proposed: "... also help on average, mostly compared with reading only, with ordinary teaching or with nothing more, and mostly on tests soon after."

12. **"Few clearly beat another active way" and "Testing and teaching lead little, or not at all" against the chapter's own table.**
    ch 229, 594-596, 757-758. Table 3, last column: explaining 0.30 [0.13, 0.48] and concept maps 0.40 [0.03, 0.77] are significant, and larger than testing (0.14). Testing beats maps by 0.35. Only testing in courses and teaching are not significant. The reader is left to wonder why the ways with the larger leads are not named.
    Also missing: against other active ways, testing leads only on tests a week or more later: 0.24 [0.09, 0.40], against 0.07 and 0.08 sooner (F, Goncalves; the difference between delays is not significant). This bears directly on the question.
    Proposed for 594-596: "... and where a way was set against another active one, the lead was small (testing, 0.14), moderate but from few studies (explaining, maps) or absent (teaching)." Add to ch 293: "The lead was clear only on tests a week or more later (0.24)."

13. **"Rereading, highlighting and summarising usually give less than testing oneself does"; "something else is usually better for the same time"; "often better than doing nothing more".**
    ch 722-724, 759-760; no citation. No row compares highlighting with testing. Highlighting was compared with *only reading*, not with nothing. Nothing in Results shows summarising to be better than nothing; Spirgel finds it no better than restudying. Left out: college students gained **0.39** from their own highlighting against reading (F, Ponce 2022), which is no less than testing against restudying in classrooms (0.33); and the ten-technique meta-analysis gives rereading 0.47, the same as mixing (0.47), and summarising only 0.19 at university (F, Donoghue).
    Proposed: "Rereading loses to testing oneself when the test comes later. For highlighting and summarising there is no such direct comparison here: they are rated low because their gains are small, uneven or limited to memory \autocite{Dunlosky2013Improving,Donoghue2021Meta}." Add the numbers 0.47, 0.39 and 0.19 to the three sections.

14. **"Weak that the gain lasts" for all other active ways contradicts the Results.**
    ch 764-765 against 392 (explaining, later tests 0.35, 46 effects), 415 (teaching "even after a delay"), 566 (planning 0.63 later). Either the Results are too strong (see 2 and 3) or the Conclusion too weak.
    Proposed: "... and weaker that the gain lasts: explaining, teaching and planning have some later tests, the others hardly any."

15. **"Depends on getting to know the right answer" is stated for testing in general.**
    ch 757-758, 715. It holds for memory against active ways (Goncalves). For questions that ask the learner to apply or infer, the bare right answer was associated with *less* transfer: change -0.49 [-0.75, -0.24], leaving -0.05 (F, Pan & Rickard; few studies, authors ask for caution). ch 611-613 says only "did not improve". A useful condition is also missing: without feedback, testing gave nothing when at most half the answers were right (0.03; F, Rowland), against 0.56 when more than 75 per cent were.
    Proposed at 613: "the bare right answer did not improve transfer, and may have reduced it". Add: "Without feedback, testing oneself gave nothing when half or fewer of the answers were right (0.03)."

## C. Wrong learners or wrong comparison

16. **Scripts for group work: "In higher education" is wrong.** ch 547-550. F, Radkowitsch: ages 6-64; 36 studies in higher education, 16 in school, 1 in training; compared with groups *without a script*, which the text does not say.
    Proposed: "Among pupils and students, mostly in higher education, groups that worked together online with a script learnt the subject a little better than groups without one (0.24) ..."

17. **Lecture: "Studying together helps too" is supported by tutoring programmes.** nw 234-238. Zhang concerns being tutored in arranged programmes against no tutoring, and 21 of 27 studies are quasi-experiments. The evidence on working together (Tenenbaum) is ages 4-18. "So we know that they help" is also stronger than the chapter's "moderate".
    Proposed: "Being tutored helps too: ... For studying together as equals, the evidence we read is about children and young people\autocite{Tenenbaum2020How}." And "So they seem to help, but we know less about for how long."

18. **Making up problems: the comparison and the learners are wrong for one of the two sources.** ch 480-486. "Than with usual teaching" holds for Kul. For Rosli F says: "What control groups did is never described", and two studies have no control group. The 1.31 is pulled up by one study of future teachers (3.81); for school pupils it is 0.81.
    Proposed: "... 1.14 against usual teaching in one meta-analysis, and 1.31 in another, from four effects and without saying what the others did (0.81 for school pupils)."

19. **The promise "the text says when the learners were not university students" (ch 37) is not kept.** Missing at: worked examples (91 per cent in schools; F, Barbieri), DeBoer (pupils), journals (ages 9-26; Dignath 2023), mathematics 0.18 and 0.24 (school and university), trying first (three college effects, 0.06). Drawing goes the other way: for university students only the gain on facts is significant (1.50), not inference or transfer (F, Cromley), so ch 436-437 is not true for the chapter's readers. Limitations (744-745) names only two school topics; planning in school, problem posing, worked examples and Hebert belong there too.
    Proposed for drawing: "For university students only the gain on facts was significant."

20. **Imagining and memory aids: the review that the chapter starts from rates both as low, and this is not said.** ch 21-24, 488-495. Dunlosky abstract (bib): "Five techniques received a low utility assessment: summarization, highlighting, the keyword mnemonic, imagery use for text learning, and rereading." The introduction names three of the five without saying so.
    Proposed: "... and five as of low utility, among them summarising, highlighting and rereading", and in 488: "The review of ten techniques rated both as low \autocite{Dunlosky2013Improving}; the averages are more favourable."

## D. Method and tables

21. **"Its queries O1 to O8 name no way of studying" is not true of O2 and O5.** ch 42. study-techniques-queries.sh: O2 has "self-regulated learning strategies", O5 "metacognitive strategies", "self-regulation strategy", "strategy training". Planning and checking, the way found this way, then has the most reviews of all student-chosen ways (203). The limitation should be told.
    Proposed: "They name no single technique. O2 and O5 do name strategies for steering one's own learning, so that group may be better covered than others."

22. **Reviews read in the first round are not accounted for.** ch 153-164, 785-786. Dunlosky, Agarwal, Rittle-Johnson, Van Gog, Rivers and Yuriev are reviews cited as read, but are neither among the 41 nor the nine, so the description of the reading does not cover them, nor the 30 or so single studies. For Yuriev and Liu (AI feedback) the bib says only abstract and results, or abstract and method, were read; the text does not.
    Proposed: "Six more reviews and the single studies cited were read in the first round, by one agent and without the second check; of two of them only parts were read." (Count the single studies before printing.)

23. **Table 3 needs three notes.** ch 240-264. (a) *Questions before studying, 0.54* holds only for what was asked; for the rest it is 0.04. (b) Highlighting 0.30 stands nowhere in the text, though the caption says the sources are with each way. (c) Spacing and mixing, one of them called best, are absent without explanation. Also, "Reading or studying again" includes groups that read *once* (F, Schindler: "a first read, not rereading"; Ponce 2022: "only read or studied").
    Proposed caption addition: "Spacing and mixing are not here, since they are compared with the same work in another order. Questions before studying: only for what was asked." Column: "Only reading or studying".

24. **Numbers cannot be read by a student.** ch 166-171. Nothing says what 0.2 or 0.5 means, that an interval including zero is called "not significant", or what $r$ is; "medium", "moderate" and "small" are used without a scale. Undefined: *preregistered* (362), *inference* (436), *expository texts* (371), *mnemonics* (493), *Pooled: meta-analyses* (191).
    Proposed: "As a rough guide, 0.2 is called small, 0.5 medium and 0.8 large (cite a source). When the interval includes zero, the study cannot tell the effect from none, and we write \emph{not significant}. A correlation, $r$, says only that two things go together."

25. **Smaller omissions worth one clause each.**
    - ch 562-564, training at university 0.37: published studies show larger effects than dissertations (b = .34, p = .023; F, Theobald), and lasting effects are untested. The lecture uses this source.
    - ch 472-475, producing text: no effect on texts over 900 words (0.05) and not significant for comprehension (0.21; F, Schindler). Study texts are long.
    - ch 528-539, highlighting the wrong things hurts: -0.70 [-1.40, -0.01] (F, Ponce 2022).
    - ch 447-450, notes in a second language: only tests at once, and 0.33 for university students (F, Jin).
    - ch 408-413, "one has to know beforehand": this comes from comparing different studies, and the author says that other factors may explain it (F, Kobayashi 2024).
    - ch 610-611, "an earlier meta-analysis ... found no such difference": not named, and no row in F or quotation in the bib supports it. Name and verify it, or remove it.

## Checked and found right

- **Method numbers against M** (5.3 replacing 5.1): 181,111 records; 8,071 + 600 + 15,393 + 2,495 = 26,559; 7,041 + 296 = 7,337 kept; 1,974 reviews; 393 waiting (325 + 68); 27, 17 and 2.5 per cent; 83 per cent agreement; 90 kept and 95 discarded re-read (12 and 1 doubtful). 2,218 findings from 1,736 reviews; 85, 74 and 5 per cent; 62/69, 65/75, 55/89; 32 of 80 lasting. I recomputed the last group from A.
- **Table 1**: O1 to O7 agree with hits-per-query.md, including the sums over years; O8 agrees with M 5.3 (hits-per-query.md has no row for O8). S, M, C and R rows: not checked.
- **Table 2**: every cell agrees with groups-table.md.
- **Table 3**: every number and star agrees with F; the faults are in the notes (item 23).
- **"Compared most often with reading again"** for testing and spacing: right (21 findings each against passive study in A; the next is 10).
- **Results sections where I found the numbers and comparison right**: Rowland, Yang and Goncalves values; Mathematics 0.18; Bego; Greving; Firth; Rohrer, Barrett, Rowlandson and Park; Bisra and Tan; Ryan and Harders; Kobayashi 2024 values; Ponce 2025; Darabi; St. Hilaire; Barbieri value; Mguidich; Tenenbaum; Double; Liu (time, told as a correlation); Marker; Wisniewski; the whole section on what students believe, against the bib.
- **Works read list**: 41 and nine, as stated. The nine marked abstract only are the nine in the bib.
- **Lecture**: four frames, as design.tex and the note say; the changed learning outcome fits; the count 7,337 and the file name in hits.tex are right.
- **Not checked**: the papers themselves, the build, the unchanged parts of the lecture beyond the section on ways of studying.
