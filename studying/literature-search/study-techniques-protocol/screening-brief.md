You screen literature-search records for one review question. You only read
and judge: never run `scholar`, never touch a session file, never search the
web. Read the batch files and write the output files named at the end.

Research context (verbatim from the session):
> Question: Which ways of studying lead to learning that lasts, and how strong is the evidence for each? A way of studying is anything a learner can choose to do with the material or with the study time in order to learn. The question is open: a way of studying that nobody expected may be the one that works best. Second part: do learners' judgements of how well a way of studying works differ from how well it works?
> A study of any way of studying bears on the question in the same way, whether or not the claim below names it.
> Claim under test: testing oneself and spacing practice give lasting learning across materials and learners, and no other way of studying has better evidence; mixing and self-explaining help under conditions; rereading, highlighting and summarising help least; and learners' judgements of effectiveness often differ from measured effectiveness.
> A record bears on the question if it reports a review, a meta-analysis or a comparison (experiment, quasi-experiment, replication) of a way of studying with another way, with a changed version of itself or with none, measured on a test of learning, comprehension, transfer or grades of people learning study-like material (words, texts, concepts, problems, course content); or if it reports what learners believe, judge or predict about how well a way of studying works, or which they use, set against evidence of effectiveness. Any age and year.
> What the review is interested in:
> - Which way of studying was tested, and against what? Is it one that we did not expect?
> - Does any other way of studying do as well as testing oneself and spacing, or better?
> - How long after the study was learning tested?
> - Did the test ask for recall, or for transfer and understanding?
> - Who learnt what, and where: which material, which learners, in a laboratory or in a course?
> - What does the benefit depend on, and what limits or reverses it? This includes what comes with the way of studying, such as feedback, guidance or training.
> - How do learners judge their ways of studying, compared with measured learning?
> Rule on silence: a criterion about what a paper reports (mechanism-only, no-evidence, instructor-only) is applied only when the title or abstract says so.
> Rule on the unexpected: a record is never discarded because its way of studying is missing from the expected ones.

Label meanings (verbatim from the session):
> Inclusion criteria:
>   supports-claim: Bears on the question and agrees with the claim: a benefit of testing, spacing, mixing or self-explaining; little or no benefit of rereading, highlighting or summarising; another way of studying that does no better than testing or spacing; or learners' judgements that differ from measured effectiveness. An inclusion label: a kept paper needs one, and a discarded paper may carry one beside its exclusion label.
>   qualifies-claim: Bears on the question and contradicts or limits the claim: another way of studying with a clear benefit of its own, or one as good as or better than testing or spacing; no or negative effect of an expected good one; a failed replication; an effect that depends on material, age, prior knowledge, feedback, delay or type of test as a main finding; a clear benefit of rereading, highlighting or summarising; or learners who judge correctly. An inclusion label: a kept paper needs one, and a discarded paper may carry one beside its exclusion label.
> Exclusion criteria:
>   adjacent-subtopic: Same field (learning, memory, study habits), but another question than how well a way of studying works or is judged to work. Never used because the way of studying is an unexpected one. An exclusion label: a discarded paper needs one, and a kept paper cannot carry one.
>   off-topic-false-hit: Another field; only the keywords overlap. An exclusion label: a discarded paper needs one, and a kept paper cannot carry one.
>   no-abstract: The record has no abstract and none could be found. An exclusion label: a discarded paper needs one, and a kept paper cannot carry one. No longer a default: no-abstract-nor-fulltext and no-fulltext cover it.
>   no-evidence: Opinion, advice, protocol or overview without own data or a stated method of review. An exclusion label: a discarded paper needs one, and a kept paper cannot carry one.
>   motor-skill: Practice schedules for motor or sports skills, not for studying knowledge. An exclusion label: a discarded paper needs one, and a kept paper cannot carry one.
>   mechanism-only: Tests a theory of why an effect occurs and reports no comparison of how much is learnt with one way of studying against another or none. Applied only when the abstract says so. An exclusion label: a discarded paper needs one, and a kept paper cannot carry one.
>   reading-fluency: Repeated reading aloud to train fluency in beginning or struggling readers. An exclusion label: a discarded paper needs one, and a kept paper cannot carry one.
>   clinical-memory: Spaced retrieval or memory training as therapy for patients with memory or language disorders. An exclusion label: a discarded paper needs one, and a kept paper cannot carry one.
>   instructor-only: Something only a teacher or a course can do (how a course is graded, how a lecture is given), with nothing in it that a learner could do alone. Feedback, quizzes, prompts, guidance and tools that a learner can use are not excluded, nor is teaching or training learners in a way of studying. An exclusion label: a discarded paper needs one, and a kept paper cannot carry one.
> Themes:
>   self-testing: Practice testing, retrieval practice or quizzing on the material, compared with restudy or no testing.
>   delayed-test: Learning measured a day or more after study, so that the abstract says something about lasting effect.
>   real-course: Tested in a real course or classroom rather than a laboratory.
>   material-dependence: The size or direction of the effect depends on the kind or complexity of the material or on the format of practice.
>   learner-differences: The size or direction of the effect depends on age, prior knowledge, ability or other traits of the learner.
>   spacing: Practice or review spread over time compared with massed practice, or different gaps and schedules compared.
>   transfer-tests: Learning measured by transfer, inference, application or comprehension, not only recall of what was practised.
>   judgement-gap: What learners believe, predict or feel about how well a way of studying works, set against measured learning.
>   self-explaining: Learners explain the material to themselves, prompted or not, including elaborative interrogation.
>   interleaving: Problem types, concepts or categories mixed compared with blocked by kind.
>   summarising: The effect of writing summaries of the material.
>   evidence-synthesis: A meta-analysis or a review with a stated method.
>   rereading: The effect of reading or studying the same text again.
>   highlighting: The effect of highlighting or underlining text, one's own or somebody else's.
>   feedback: Correct answers or comments given on the learner's own attempt, compared with none, with another kind or with another timing, or named as something the benefit depends on. Not feedback about which study method works.
>   replication: A repetition of an earlier study, successful or not.
>   strategy-training: Learners are taught or trained to use a way of studying, compared with no training or another training, or training named as something the benefit depends on.
> Notes and marks (no kind):
>   bears-on-claim: Mark: the paper bears on the claim, but the exclusion criterion beside it keeps it out. For a discarded paper, without a category, beside an exclusion criterion that judges the work. (built-in; define this review's own with `scholar sessions labels study-techniques define bears-on-claim "..."`)

Category -> verdict: supports-claim, qualifies-claim -> kept;
adjacent-subtopic, off-topic-false-hit -> discarded. A record that bears
on the question and meets an exclusion criterion -> discarded, with
bears-on-claim in place of a category (rule 4). No category only under
rules 3 and 4.
Exclusion tags (every discard that is not adjacent-subtopic or
off-topic-false-hit gets exactly one): clinical-memory, motor-skill,
instructor-only, mechanism-only, no-evidence, reading-fluency, no-abstract.
Themes (keeps only): self-testing = Practice testing, retrieval practice or quizzing on the material, compared with restudy or no testing.; delayed-test = Learning measured a day or more after study, so that the abstract says something about lasting effect.; real-course = Tested in a real course or classroom rather than a laboratory.; material-dependence = The size or direction of the effect depends on the kind or complexity of the material or on the format of practice.; learner-differences = The size or direction of the effect depends on age, prior knowledge, ability or other traits of the learner.; spacing = Practice or review spread over time compared with massed practice, or different gaps and schedules compared.; transfer-tests = Learning measured by transfer, inference, application or comprehension, not only recall of what was practised.; judgement-gap = What learners believe, predict or feel about how well a way of studying works, set against measured learning.; self-explaining = Learners explain the material to themselves, prompted or not, including elaborative interrogation.; interleaving = Problem types, concepts or categories mixed compared with blocked by kind.; summarising = The effect of writing summaries of the material.; evidence-synthesis = A meta-analysis or a review with a stated method.; rereading = The effect of reading or studying the same text again.; highlighting = The effect of highlighting or underlining text, one's own or somebody else's.; feedback = Correct answers or comments given on the learner's own attempt, compared with none, with another kind or with another timing, or named as something the benefit depends on. Not feedback about which study method works.; replication = A repetition of an earlier study, successful or not.; strategy-training = Learners are taught or trained to use a way of studying, compared with no training or another training, or training named as something the benefit depends on.
Themes coined so far in this screening (use the same name for the same thing;
coin a new one only for something that neither list names):
note-taking = Taking or using one's own notes on the material.
drawing-diagrams = Drawing one's own diagrams or pictures of the material.
concept-mapping = Drawing maps of concepts and their links.
mental-imagery = Forming mental images of what is to be learnt.
analogy-generation = Making up analogies for the material.
elaboration = Connecting or expanding on the material to give it more meaning.
deep-processing = Study aimed at meaning and connections rather than surface memorising.
paraphrasing = Restating source text in one's own words.
learning-by-teaching = Teaching others, or preparing to teach, what one has learnt.
collaborative-study = Studying with others compared with alone, or through joint activity.
peer-feedback = Giving and receiving comments between learners.
self-assessment = Checking one's own work against model solutions, standards or guiding questions.
judging-while-studying = The effect on memory of judging one's own learning during study.
monitoring-accuracy = How a way of studying changes the accuracy of learners' judgements of their own learning.
reading-routine = A structured reading routine such as preview, question, read, summarise.
problem-solving-first = Attempting problems before being taught the solution.
worked-examples = Studying solved problems.
desirable-difficulties = Obstacles or variation added to practice on purpose, or a learner choosing harder practice.
self-regulated-learning = Planning, monitoring and evaluating one's own learning.
strategy-switching = Changing study habits between courses, or using many strategies compared with few.
class-attendance = Attending classes as a use of study time.
recorded-lectures = Studying from podcasts or recorded lectures.
generative-ai-use = Using generative AI tools to study.
computer-tutor = Practising with software that guides the learner.
game-based-learning = Learning by playing games built around the content.
animations-pictures = Studying from animations, or from words together with pictures.
text-annotations = Glosses or annotations added to a text.
advance-organisers = An overview given or made before studying.
question-generation = Making up or asking oneself questions about the material, with or without answering them.
graphic-organisers = Viewing, completing or making a spatial layout of the material, such as a matrix, flowchart or hierarchy.
study-time = The amount of time spent studying, related to learning.
strategy-use = Which ways of studying learners report, choose or think their peers use, set against evidence of what works.
strategy-combination = Several ways of studying used together, or learners' profiles of strategies, compared with one way or other combinations.
strategy-quality = The benefit depends on how well the learner carries out the way of studying.
activity-sequence = The order in which ways of studying are combined, such as retrieval before or after a generative task.
preferred-technique = Studying with the technique one prefers compared with one not preferred.
flashcards = Making or studying with question-and-answer cards, paper or digital.
item-dropping = Removing items or cards from further study or testing once they seem known, compared with keeping them in.
keyword-mnemonic = Linking a new word or fact to its meaning through a similar-sounding keyword or pegword and an image.
mnemonics = Making, using or being trained in memory aids that link the material to easier cues.
story-mnemonic = Linking items, or the parts of an item, into a story in order to remember them.
rhyme-mnemonic = Studying material that rhymes as a memory aid.
item-grouping = Organising items to be remembered into groups, an order or categories of meaning.
pretesting = Trying to answer questions about the material, possibly wrongly, before studying it.
prediction-making = Predicting an answer, an outcome or what a text will say next before seeing it.
prior-knowledge-activation = Calling to mind what one already knows before studying new material.
class-preparation = Studying the material before it is taught, compared with reviewing it afterwards or not preparing.
self-generation = Producing answers, content or connections oneself instead of reading them or being given them.
self-chosen-material = Learners choose or produce the content they study from, compared with material chosen by a teacher.
encoding-enrichment = Adding retrieval routes at study, for example by generating, saying aloud or relating material to oneself, taken as a group.
test-expectancy = Studying while expecting a test, or a particular kind of test, and adapting one's study to it.
test-dependence = Which way of studying does better depends on what the final test asks for.
learner-control = The learner decides the pace, sequence, content or activity of study, compared with a set programme.
immersive-reality = Studying or practising in virtual reality or with augmented reality or 3D models.
simulation-practice = Practising complex skills in a simulated situation.
computer-simulations = Exploring interactive simulations of the phenomena being learnt.
virtual-field-trips = Exploring a simulated field site instead of visiting it.
virtual-microscopy = Studying specimens on digital slides instead of through an optical microscope.
reciprocal-teaching = Learners take turns to predict, question, clarify and summarise a text in a group.
transactional-strategies = Teacher and learners jointly apply several comprehension strategies while discussing a text.
successive-relearning = Retrieving to a set standard and doing so again in several later sessions.
overlearning = Continuing to study or practise after the material has been mastered.
mastery-learning = Practising or being tested until a set standard is reached before moving on.
practice-amount = More compared with less practice, repetition or opportunities to respond on the material.
drill-practice = Repeated practice exercises on the skills or facts to be learnt.
fluency-training = Timed, repeated responding to build speed and accuracy.
adjunct-questions = Answering questions placed in or beside a text while reading it.
question-answering = Answering questions about the material, including inference questions, as a study activity.
question-answer-relationship = Classifying questions about a text by where their answers are to be found.
question-format = How practice questions are presented or answered.
retrieval-duration = How long the learner spends on each attempt to retrieve.
retrieval-cues = Retrieval practice with hints or cues that are added, removed or revealed step by step.
test-potentiated-learning = Testing makes later restudy more effective.
cover-copy-compare = Studying a model answer, covering it, writing it from memory and comparing.
digital-tools = Studying with apps, online resources or other digital technology, where no narrower theme names the tool.
mobile-learning = Studying or practising with a phone or other mobile device.
subject-software = Studying with interactive subject software that does not itself guide the learner, such as a geometry program.
block-based-programming = Learning to program with visual block-based tools.
self-paced-modules = Working alone through a self-paced tutorial or online module.
web-search = Using a search engine to study.
social-media-learning = Learning through everyday use of social media.
chatbot-practice = Practising or studying through conversation with an AI chatbot.
ai-assessment = Practising with AI tools that assess the learner's work.
speech-recognition-practice = Practising pronunciation with automatic speech recognition.
robot-assisted-learning = Practising with a robot, including how socially it behaves towards the learner.
pedagogical-agents = Studying with an on-screen character that presents or guides.
gamification = Adding game elements such as points or contests to practice or another way of studying.
exam-wrappers = Analysing a taken exam and one's preparation for it in order to plan later study.
exam-prep-resources = Using preparation materials or programmes for an exam, such as old questions, question banks, review books or courses.
resource-use-patterns = Which study resources learners use, how many and in what order, related to performance.
textbook-study = Studying from textbooks compared with other study materials or none.
study-aids = Completing or studying from guides, one-sheet summaries or other review aids, ready-made or one's own.
test-taking-strategy = Training in how to take tests.
outlining = Making an outline of the main ideas of the material.
schema-generation = Making one's own schema of a topic compared with using an expert's.
main-idea-strategy = Identifying or writing the main idea of a passage while reading.
keyword-generation = Writing keywords for a text, at once or after a delay.
provided-summaries = Studying a summary made by someone else or by software, with or instead of the full material.
reading-medium = Studying on screen compared with on paper.
disfluent-text = Studying material made harder to read or see, such as in a hard-to-read font.
text-layout = Changing how a text is displayed, such as by fading, to guide reading.
signalling-cues = Cues supplied in a text, picture or animation that mark what matters or how it is organised.
segmenting = Studying text, video or multimedia in separate segments rather than as one continuous unit.
seductive-details = Interesting but irrelevant material added to study text.
colour-design = Studying material with coloured rather than black-and-white elements.
integrated-materials = Studying materials that integrate their sources of information, compared with split-source ones.
linked-materials = Studying course materials through an interface that shows the links between them.
multiple-representations = Studying the same content in several representations, and how they are scheduled or connected.
diagram-mapping = Actively linking rules or principles to parts of a diagram.
multisensory-narratives = Studying data presented with added sound or personal narratives.
listening-to-text = Hearing a text read aloud, by a person or software, with or instead of reading it.
playback-speed = The speed at which recorded or spoken study material is played.
subtitled-viewing = Learning a language from video or audio with subtitles or captions.
educational-videos = Studying by watching educational videos.
panoramic-video = Studying from panoramic (360-degree) video compared with regular video.
observational-learning = Learning by watching someone perform the task, live or on video, with or without imitating.
webcam-use = Having one's own or the instructor's camera on while learning online.
active-study = Studying actively compared with passively, without the separate ways being singled out.
background-music = Listening to music while studying, compared with silence.
study-distractions = Interruptions, media use or other tasks during study.
study-breaks = Taking breaks during study or class, compared by frequency or length.
microlearning = Studying content in short, focused units.
study-timing = When learners study: how early they start, the time of day, and delay or procrastination.
study-regularity = How often or how regularly a learner studies over a course.
cramming = Concentrated study just before an exam as a way of studying.
time-management = Planning one's study and structuring study time, such as by time-blocking.
study-time-allocation = How learners divide study time among items, or choose what to study.
napping = Sleeping between or after study sessions as a use of study time, compared with a break or further study.
sleep-timing = Timing study in relation to sleep, or sleep as something the effect of studying depends on.
wakeful-rest = Resting quietly while awake after study, compared with doing something else.
physical-exercise = A bout of physical activity, such as a walk or a run, before, during or after study.
physical-effort = Bodily effort or load while studying, such as wearing a heavy backpack.
emotional-arousal = Emotional or physical arousal brought on after study or retrieval to strengthen memory.
study-rewards = Rewards tied to practice or studying, set by others or by oneself.
performance-pressure = The benefit depends on the stakes or pressure under which practice is done.
motivation-training = Training learners' motivation or beliefs about the causes of their results, alone or with study strategies.
goal-setting = Setting goals for one's learning or being given them, and what kind of goals.
self-monitoring = Observing and recording one's own study behaviour or learning, also with tools such as rubrics or portfolios.
learning-journals = Keeping a journal about one's learning, with or without prompts.
reflection = Reflecting on what or how one has learnt, prompted or not, alone or together.
self-instruction = Guiding oneself through a task with learned self-directed instructions.
think-aloud = Saying one's thoughts aloud while working through the material.
help-seeking = Asking others for help with the material while studying.
tutoring = One-to-one help on the material from a human tutor.
peer-mentoring = Coaching in how to study by a more senior student.
socratic-questioning = Being led by guiding questions to explain the material.
collaboration-support = Scripts or awareness tools that structure or inform how learners work together.
learning-styles = Matching study or teaching to a learner's supposed or preferred learning style.
multiple-intelligences = Learning strategies built around a supposed type of intelligence, such as logical-mathematical or naturalist.
dictionary-use = Looking up word meanings in a dictionary while studying.
context-guessing = Inferring a word's meaning from its context in order to learn it.
fast-mapping = Learning new words by inferring their meaning from a context of choice, compared with explicit encoding.
words-in-context = Studying words or items within sentences or texts, compared with alone or from definitions.
vocabulary-presentation = How words to be learnt are grouped or presented, such as in lists, themes or phrases of equivalent meaning.
vocabulary-strategies = Learners' own techniques for learning foreign-language words, taken as a group.
vocabulary-tasks = Exercises that require using or producing the words to be learnt, and how much they demand of the learner.
vocabulary-notebook = Keeping one's own vocabulary notebook or glossary.
goldlist-notebook = Learning vocabulary by spaced rewriting and recall from a notebook, the GoldList method.
vocabulary-instruction = Explicitly learning the words of a text or subject in order to understand it.
copying-out = Writing out words or text, by hand or by computer, as a way of learning them.
sentence-generation = Making up one's own sentences with the words to be learnt.
spelling-instruction = Ways of learning spellings, such as studying whole words or their sound and word parts.
spelling-pronunciation = Pronouncing words as they are spelled in order to remember the spelling.
pronunciation-strategies = Strategies a learner uses to practise pronunciation.
corpus-exploration = Exploring collections of authentic language to discover its patterns.
extensive-reading = Reading large amounts of level-appropriate text to learn a language incidentally.
multiple-text-reading = Reading several texts on one topic or theme, compared with one text once or repeatedly.
authentic-texts = Reading real-world texts compared with textbook passages.
interest-based-text = Studying from texts chosen to match the learner's own interests.
literature-study = Reading literature, such as narratives, poetry or essays, as part of studying for a course or exam.
song-based-learning = Learning a language from songs.
study-abroad = Learning a language by studying in a country where it is spoken.
translanguaging = Using all of one's languages and other resources to make sense of or learn new material.
language-of-study = Studying material in a second language compared with the first.
learning-direction = Which side of a paired associate, such as first or second language, is practised as the answer.
input-output-practice = Practising by comprehending input compared with producing output.
task-repetition = Performing the same practice task again, on various schedules.
reading-purpose = The goal or cue set for reading, such as remembering the content or reading fast.
reading-strategies = Using or being taught techniques for understanding a text while reading, taken as a group.
skimming = Reading a text quickly for its main points.
text-structure = Learning and using how a text is organised in order to understand and recall it.
syntax-analysis = Identifying the syntactic structure of sentences to understand a text.
rehearsal = Repeating the material to oneself to memorise it, without adding meaning.
saying-aloud = Reading or saying the material aloud while studying, compared with silent study.
retelling = Retelling the content of a text aloud.
mental-rehearsal = Going through a task or procedure in one's head without performing it.
self-reference = Relating the material to oneself, one's own experience or someone close.
example-generation = Making up one's own examples of what is being learnt.
example-classification = Learning categories by classifying given examples or inferring their missing features.
example-comparison = Comparing examples or cases to find what they share or how they differ.
rule-finding = Trying to find the rule behind categories, compared with memorising the examples.
lesson-induction = Drawing general lessons for later use after solving problems.
feature-highlighting = Having the diagnostic features of each category described or marked while studying examples.
varied-practice = Practising on varied examples, cues, speakers or problem contexts rather than the same ones repeated.
context-variation = Studying or practising in different environments rather than the same one.
perceptual-training = Practising many quick classifications to learn to tell perceptual categories or structures apart.
equivalence-based-instruction = Self-paced, mastery-based practice of relations between stimuli, from which further relations are derived.
provided-analogies = Learning from analogies supplied in a text or by a teacher.
instructional-explanations = Studying explanations supplied by others, compared with or added to explaining the material oneself.
instructional-guidance = Support, scaffolding or hints added to a way of studying, as something its benefit depends on.
study-prompts = Prompts or instructions given before or during study to direct how the material is processed.
direct-instruction = Explicit, teacher-modelled step-by-step instruction, compared with other instruction or none.
problem-solving-strategy = Being taught and using a general way of working through problems.
practice-problems = Studying by solving practice problems.
worksheets = Working through worksheets on the material.
parsons-problems = Building a solution by putting given parts in the right order.
problem-posing = Making up one's own problems about the material.
erroneous-examples = Studying solutions that contain errors to find and fix.
deliberate-errors = Making errors on purpose and then correcting them.
solution-evaluation = Checking and critiquing given solutions, such as AI-generated ones, instead of producing one's own.
adaptive-practice = Practice or review whose content, order or timing is fitted to the individual learner.
case-studies = Studying by working through case studies.
problem-based-learning = Learning through problems with tutor support, compared with traditional teaching.
hands-on-practice = Practising with physical equipment compared with on paper or otherwise.
embodied-learning = Using gesture, movement or acting out to learn the material.
finger-tracing = Tracing parts of the material with a finger, or watching it traced, while studying.
model-building = Constructing one's own conceptual model of the material while studying it.
model-texts = Comparing one's own writing with high-quality sample texts.
writing-to-learn = Writing about the material in order to learn it.
utility-value-writing = Writing about how the material is useful to oneself.
code-commenting = Writing or using comments in source code to explain it.
poster-creation = Designing one's own poster or infographic of the material.
video-creation = Making one's own video or other multimodal product about the material.
follow-up-tasks = Doing learning tasks on material after first studying it, such as after watching a video.
self-study = Studying the material on one's own, compared with being taught it.
directed-study = Study following a set programme, compared with independent study.
learning-order = The order in which parts or levels of the material are studied, such as the whole before its sections.
open-closed-book = Working on a study task with the material available or not.
cognitive-offloading = Storing to-be-learnt information externally during study.
working-memory-training = Training working-memory processes to improve learning from text.
assistive-technology = Studying with technology that compensates for a disability, such as text-to-speech or word processing.
text-editing = Judging whether a problem text has missing, irrelevant or sufficient information, as practice.
emotion-regulation = Regulating one’s emotions while studying or retrieving, and how it changes the benefit.
contextual-learning = Studying content together with a realistic context or case, compared with without it.
structured-assignments = Home assignments with a set structure, compared with ordinary ones.
guided-meditation = Meditation exercises before or during study.
motivational-regulation = Strategies learners use to keep up their own motivation to study.
forward-testing = Retrieving earlier material in order to learn the new material studied afterwards better.
text-simplification = Studying a text whose wording has been simplified, elaborated or otherwise changed to make it easier, compared with the original.
emotional-design = Studying material whose colours, shapes, faces or other human-like features are designed to evoke emotion, compared with a neutral design.
ai-assisted-learning = Studying or practising with artificial-intelligence tools or AI-personalised systems, where no narrower theme names the tool.
retrieval-induced-forgetting = Retrieval practice of some items making related, unpractised items harder to recall, and what that cost depends on.
argument-mapping = Reconstructing the argument structure of a text as a diagram of claims, grounds and warrants.
refutation-text = Studying texts, graphics or explanations that state a common misconception and explain why it is wrong.
continuation-writing = Reading a text whose ending has been removed and continuing it in one's own writing, as a way of learning a language.
dictogloss = Listening to a text, noting key words and reconstructing it from the notes, usually with others.
incidental-learning = Picking up material, such as words met in reading or listening, without setting out to learn it, alone or compared with intentional study.
inquiry-learning = Learning by trying things out or conducting one's own experiments or investigations to discover the content.
language-learning-strategies = Learners' own strategies for learning a foreign language, taken as a group or by broad category.
listening-strategies = Using or being taught techniques for understanding spoken language while listening, taken as a group.
machine-translation = Using machine translation tools while studying a foreign language.
mind-wandering = How a way of studying changes off-task thought during study, and what that does for learning.
multisensory-learning = Studying material through several senses and actions together, such as seeing, saying and tracing it.
anatomy-specimens = Studying anatomy from cadavers, preserved specimens or synthetic models, compared with one another or with other resources.
anticipation-method = Learning paired items by anticipating each answer before seeing it, compared with alternating separate study and test trials.
argumentation = Constructing and exchanging arguments about the material in order to learn it.
attention-monitoring = Monitoring the learner's attention with sensors during study, with reminders when it lapses.
in-class-responding = Every learner answering questions asked in class, by clicker, app or response card.
brain-stimulation = Electrical stimulation of the brain combined with a way of studying.
bridging-inferences = Linking ideas across sentences or parts of a text while studying it.
caffeine-use = Taking caffeine before studying or before a test.
character-quotes = Working with quotations from characters in order to understand a narrative text.
conceptual-metaphor = Learning expressions through the underlying conceptual metaphors that motivate them.
contingency-contracts = Agreeing on stated consequences for one's own study behaviour, verbally or in a written contract.
conversational-style = Studying a text written in a personal, conversational style that addresses the reader, compared with a formal one.
covert-modelling = Imagining a model coping with a task or test, as training.
creative-projects = Making one's own creative work, such as a physical model or artwork, to learn course content.
critique-generation = Writing critiques of the content of texts one reads, as a way of studying them.
crossword-puzzles = Solving crossword puzzles built on the material.
culturally-relevant-texts = Studying from texts grounded in the learners' own local culture, compared with other materials or none.
decoding-training = Practising the recognition and segmentation of sounds and words in speech, such as by dictation or pronunciation work.
deliberate-practice = Intentional repetition of a task with feedback in order to improve on it.
descriptive-texts = Reading richly descriptive passages, compared with factual ones, as material for comprehension.
diary-writing = Keeping a diary in the language being learnt, as writing practice.
differential-associative-processing = A named strategy for learning related concepts, compared with strategies students choose themselves.
differential-outcomes = Practice in which each correct response has its own distinct outcome, compared with a shared or random one.
difficulty-progression = Making practice tasks harder step by step, on a fixed or adaptive schedule.
discrimination-pretraining = Practising telling individual items apart before learning their categories.
dubbing-practice = Practising a language by recording one's own voice over video clips.
embedded-vocabulary = Meeting words to be learnt swapped into one's everyday reading.
emotional-context = Studying or retrieving in an emotional context compared with a neutral one.
error-management-training = Practice that encourages exploring, making errors and learning from them, compared with error-avoiding practice.
exam-corrections = Reworking and correcting one's own errors on a taken exam as a way of studying.
eye-movements = Making deliberate eye movements between study or recall attempts to improve memory.
game-creation = Making one's own educational game about the material.
goal-free-problems = Practising on problems that state no specific goal, compared with problems that ask for a given quantity.
graphical-presentation = Studying data presented as graphs compared with text or tables.
habitual-strategy-use = How automatic or habitual a learner's use of a study strategy is, related to outcomes.
homework = Doing homework or assigned coursework as a way of studying, related to results.
hypothesis-generation = Generating and weighing alternative hypotheses or diagnoses while practising with cases.
illustrative-examples = Studying given concrete examples that illustrate abstract concepts.
imitative-use = Reusing an expert's or partner's expressions in one's own writing in order to learn them.
inductive-reasoning-training = Training to find regularities by comparing features and relations, measured also on learning of course material.
intensive-reading = Close, sustained reading of study material as a study habit.
learner-curiosity = The benefit depends on how curious the learner is about the answer.
instructional-media = Studying with instructional media or visual aids whose form is not singled out, compared with studying without them.
live-streaming = Watching live, interactive video compared with pre-recorded video.
material-concreteness = Studying with concrete compared with abstract objects or labels.
memory-reactivation = A later reminder cue that reactivates what was learnt, compared with no reminder.
mental-integration = Mentally linking separately presented sources, such as a text and a picture, while studying.
metaphorming = Brainstorming by connecting something known with something new, as a way of learning or writing.
music-based-learning = Using music activities or interventions to learn study material, such as a second language.
narrative-format = Studying content rewritten as a narrative, compared with informational text.
part-task-training = Practising parts of a task separately, or with varied priority, before or instead of the whole task.
peer-presence = Studying with another learner, real or virtual, merely present, without joint activity.
photo-taking = Photographing slides or other material as a way of recording it for learning.
pop-up-books = Studying from pop-up books.
porpe-strategy = Studying with PORPE (Predict, Organize, Rehearse, Practice, Evaluate), a writing-based study routine.
pre-exposure = Seeing the material without trying to learn it before studying it.
pre-study-stress = Stress brought on before studying, as something the benefit depends on.
procedural-training = Learning information by practising it as a motor procedure, such as repeatedly keying in a number.
process-simulation = Mentally rehearsing in advance the process of studying for a goal, or picturing its outcome, to change how one then studies.
preparation-time = Time given to process preparatory material before starting the main study task, compared with starting at once.
production-medium = Producing one's study output, such as a learning journal, by speaking compared with writing.
puzzle-solving = Solving puzzles, such as popular mathematical puzzles, as a way of practising.
recall-unit = Recalling after each section of the material compared with after the whole of it.
relaxation-training = Using relaxation techniques, such as progressive relaxation, to aid learning.
retrieval-confidence = The benefit depends on how confident the learner is in what was retrieved.
retrieval-difficulty = How easy or hard the retrieval attempts in practice are made.
retrieval-success = The benefit of testing depends on how much is successfully retrieved during practice.
stress-at-test = How stress around the later test changes the benefit of a way of studying, or whether that way protects against the stress.
review-session = Going back over previously learnt material in a dedicated session before building on it.
rhythm-training = Moving or tapping to the rhythm of speech in order to improve how one takes it in.
role-play-writing = Writing in the role of the thing being learnt.
self-hypnosis = Using self-induced trance, or a cue to it, to improve studying or exam performance.
shadowing = Repeating aloud what one hears, while or just after hearing it, to practise a language.
song-writing = Writing one's own songs or raps about the material.
spatial-training = Training spatial ability, such as with video games, to help learn spatial material.
storyboarding = Laying out the steps of a problem or idea as a sequence of drawn frames in order to understand and solve it.
storytelling = Learning a language or content through hearing, reading, telling or making stories, including digital ones.
study-motivation = How a way of studying changes the learner's motivation to keep studying.
study-organisation = Keeping one's study material organised as a way of studying.
subgoal-labelling = Learning a procedure with subgoal labels that are given or that the learner constructs.
survival-processing = Framing or processing the material in terms of survival threat, compared with a neutral framing.
tangible-interfaces = Studying with physical objects linked to digital feedback or content, compared with other interfaces.
template-coding = Practising programming by filling in or adapting code templates.
text-chat = Practising a second language through text-based synchronous chat, compared with other modes of communication.
text-search = Using or being taught strategies for locating information in informational text.
translation-tasks = Translating study material between languages as a way of learning it.
word-part-analysis = Learning words by breaking them into prefixes, roots and suffixes.
These themes are not the whole list.
What the review is interested in (from the research context): which way of
studying was tested and against what, above all a way nobody expected;
whether any way does as well as testing oneself and spacing or better; how
long after study learning was tested; recall or transfer; which material,
learners and setting; what the benefit depends on and what limits it
(feedback, guidance, training among them); and how learners judge their
ways of studying against measured learning.
A kept record gets a theme for each aspect of that interest it shows: an
existing theme where one names that aspect, and a new one you name (two
or three words, lower case, hyphens) and define in your reply for every
aspect no theme names, even when another theme fits the record. A way of
studying that no theme names (for example one the claim does not list)
always gets a theme of its own, named after the way of studying. No theme
is fine.
Never discard a record because its way of studying is not one of the ways
the claim names: a study of any way of studying bears on the question in
the same way.

Decisions on borderline cases (made after a trial; they settle the wording
above)
a. Course formats and teaching methods (flipped, blended, online or
   problem-based courses, inquiry or constructivist teaching, exam formats)
   measured on learning: instructor-only,bears-on-claim. Something a teacher
   or a school does that is not measured on learning (attitudes, teacher
   support, programmes) is adjacent-subtopic.
b. Learning to write summaries, or any teaching of a writing skill: when only
   the writing or the summaries themselves are scored, adjacent-subtopic; when
   comprehension or learning of the material is measured, keep. This is about
   teaching the writing itself. When the study compares ways of studying
   (such as teaching a peer, spacing, feedback on one's own attempts) and a
   writing skill is merely what was to be learnt, keep; and rule c goes
   before this rule.
c. Learners' judgements: keep when the study compares ways of studying (how
   they change the judgements or their accuracy) or sets what learners believe
   or judge about a way of studying against measured learning. When it only
   measures how accurate judgements about items, texts or problems are, with
   no way of studying compared, adjacent-subtopic.
d. Correlations and surveys: keep when a specific way of studying (such as
   note-taking, practice questions, spacing) is related to a measure of
   learning, grades or exam results. A total score for study habits, study
   skills or an inventory, or motivation and anxiety, is adjacent-subtopic.
e. Tools and materials (games, worksheets, animations, applications, glosses):
   keep when a learner could use them alone to study and learning is measured.
   When only a teacher or a course can bring them about, rule a.
f. On the subject, but the abstract gives no result or direction: keep as
   qualifies-claim, with a reason starting "full text needed: ...".
g. A paper without own data: no-evidence,bears-on-claim when its subject is
   how to study or how well a way of studying works; adjacent-subtopic when
   its subject is something else in the field.

Rules
1. Judge only from the record's title, year, venue and abstract. Nothing
   from memory: if the abstract does not say it, the paper does not.
2. Read every record yourself. No title rules, no keyword filters, no
   script that sorts or decides records; a script may only read the batch
   and check your file.
3. A record without an abstract: decide from the title only where the
   title places it in another field (tags off-topic-false-hit,no-abstract).
   Otherwise discard it with the tag no-abstract alone, no category;
   such records go on a look-up list. A title
   on the question's subject is never called adjacent-subtopic: a venue or
   a title that "gives no sign" of evidence is no finding. Never keep a
   record without an abstract. Its reason starts "no abstract; title:
   ..." and then says why the title places it in another field or on
   the subject; the title alone is not a reason.
4. A record that bears on the question but meets an exclusion criterion is
   discarded with the tags CRITERION,bears-on-claim and no category;
   its reason says what it bears on, in which
   direction, and why it is excluded. Never write supports-claim or
   qualifies-claim on a discard, and never bears-on-claim on a record
   without an abstract (rule 3).
4a. These criteria are about what the paper reports: mechanism-only,
   no-evidence, instructor-only. Apply one only when the abstract says so,
   never because the abstract does not mention it. A study on the
   question's subject whose abstract is silent is kept, with no exclusion,
   its reason starting "full text needed: ..." and naming the criterion
   that the full text must settle.
5. Every row gets its own reason, and every reason says why: the title
   alone is not a reason. One sentence, at most about 300
   characters, naming what decides it and quoting the deciding words.
   A quote is copied verbatim in double quotes; anything not verbatim
   carries no quote marks. No tabs or newlines.
6. Every row gets its own confidence (0-1, steps of 0.05) for verdict and
   category together: 0.5-0.7 when the abstract is thin or the call
   close, 0.9 or more only when it leaves no doubt.
7. No defaults and no shared reasons: never give unread rows one verdict,
   one reason or one confidence. Return fewer rows rather than defaulted
   ones; say which ids you left out.

Output: @@OUTPUT@@, tab-separated, no header line. First the
batch's own line, copied: # batch: @@BATCHID@@
Then one line per record, in batch order, five columns:
ID  VERDICT  TAGS  REASON  CONFIDENCE
VERDICT is kept or discarded. TAGS are comma-separated, no spaces: the
category first, then the exclusion (discarded) or the themes (kept),
each its own tag;
rule 3 gives no-abstract alone or off-topic-false-hit,no-abstract;
rule 4 gives CRITERION,bears-on-claim. Check that every id appears once.
Batch: @@BATCH@@ (a screen sheet: # lines, then a tab-separated
header id, title, year, venue, abstract and one record per line).
Reply with one line: the output path, the row count, the counts per
verdict and category, any id you left out or found hard to call, and
any tag you used that is not listed above, with its meaning.
