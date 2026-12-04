# Newest public model at the time of each study (tab:gains-when)

Prepared 2026-12-04 by an agent, for a new column in Table 1.3
(`tab:gains-when`, contents.nw:1005-1049). All entries await human review.
New sources are in `model-releases.bib` (16 entries, each with a provenance
block). Keys already in `known-items.bib` are reused where they cover a date.
The new QUOTE lines for those keys are at the end of this report, ready to
paste in. `known-items.bib` itself has not been edited.

## Method

- **The definition applied** (the caller's): for each row, the newest model
  from the vendor behind the row's AI that was available to the public on
  the first day of the data period, and any newer model released during
  the period, with its date. Where access was limited (a waitlist, a private
  beta, paying subscribers only), the vendor's own words are quoted. I
  counted language models only. Image, speech and video models (DALL·E,
  Whisper and the like) are left out.
- **Sources.** Vendor pages only: OpenAI's posts and help-centre release
  notes, Anthropic's news posts and API release notes, and GitHub's blog. Each
  page was downloaded with curl and its default user agent (no credentials)
  on 2026-12-04. The tags were stripped with a script (`python3 -I`, regex).
  Two OpenAI posts now show only "Updated: April 24, 2024", so their original
  dates were read from the Internet Archive's copy. FOUND-VIA says so in
  both cases.
- **Quotes checked by script.** A script normalises whitespace and checks
  that each QUOTE string occurs in the stripped text of its page. Results:
  - the 49 QUOTEs in `model-releases.bib`: 0 missing;
  - the 19 new QUOTEs for known-items keys listed below, plus 4 Anthropic
    quotes re-checked: 0 missing;
  - the 56 QUOTEs already in the provenance blocks of the five reused keys,
    checked against the pages as served today: 0 missing.

  A deliberately wrong quote, given as a negative control, was reported as
  missing. Both `scholar prov check` and the skill's `check_provenance.py`
  pass on `model-releases.bib` (16 entries, 0 errors).
- **What was not done.** Each date is checked as a known item: I opened the
  vendor's own page and compared it with a second vendor page. I did not run
  a literature search with `scholar`, because nothing here is a claim about
  research. For one gap I had no complete list of releases: OpenAI between
  March and September 2022 (row 2).

## Row by row

### 1. Brynjolfsson2025Generative: customer support, Fall 2020 and Winter 2021, "a recent version of the GPT family" (OpenAI)

- **Newest at the start (Fall 2020): GPT-3, but only in a private beta.**
  - OpenAI2020API: "OpenAI June 11, 2020 Product OpenAI API"; "Today the
    API runs models with weights from the GPT‑3 [...] family"; "we are
    launching today in a private beta rather than general availability";
    "You can now request access".
  - The waitlist was removed only on 18 November 2021. OpenAI2021NoWaitlist:
    "Our progress with safeguards makes it possible to remove the waitlist
    for GPT‑3."
- **Newest open to everyone: GPT-2 1.5B** (weights released 5 November
  2019). OpenAI2019GPT2Release: "OpenAI November 5, 2019 Release GPT‑2:
  1.5B release"; "we’re releasing the largest version (1.5B parameters) of
  GPT‑2 along with code and model weights".
- **Released during the period:** no OpenAI language model with a date in
  Fall 2020 to Winter 2021 among the posts I read.
  - OpenAI2022InstructGPT (27 January 2022) says the InstructGPT models
    "have been in beta on the API for more than a year", so they may have
    been in beta during the roll-out. The source gives no start date, so no
    date is claimed.
  - Codex came later, on 10 August 2021, and also as a private beta
    (OpenAI2021Codex).
- **Caveat: the definition does not fit well.** On the first day, no GPT-3
  model was "available to the public": it was in a beta that one had to
  request access to. The bound is GPT-3, then in private beta. The study's
  "recent version of the GPT family" fits GPT-3, but the study does not say
  so.
- **Proposed cell: "GPT-3 (beta, June 2020)"**

### 2. Cui2026Effects: programmers at three companies, from Sept. 2022, GitHub Copilot

- **The study's period** (who-gains.bib, MIT draft p. 5):
  - Microsoft: from "the first week of September 2022"; "The experiment
    ended on May 3rd, 2023".
  - Accenture: from "the last week of July 2023".
  - Anonymous Company: from "October 2023".

  The cell "from Sept. 2022" covers all three arms. The findings below are
  for the Microsoft arm (September 2022 to May 2023).
- **The model behind Copilot was OpenAI Codex.**
  - OpenAI2021Codex: "Codex is the model that powers GitHub Copilot, which
    we built and launched in partnership with GitHub a month ago."
  - Zhao2023Copilot (GitHub, 14 February 2023): "Since we first launched
    GitHub Copilot, we have worked to improve the quality and
    responsiveness of its code suggestions by upgrading the underlying
    Codex model." It also says "We upgraded GitHub Copilot to a new OpenAI
    Codex model".
  - Dohmke2023CopilotX (22 March 2023): "made with OpenAI’s Codex model, a
    descendent of GPT-3".
- **Copilot was available to the public, on a paid plan.**
  Dohmke2022Copilot (21 June 2022): "generally available to all developers
  for $10 USD/month or $100 USD/year. It will also be free to use for
  verified students and maintainers of popular open source projects." The
  study does not say who paid.
- **OpenAI's newest model at the start (1 September 2022).** The newest
  OpenAI language-model release I could date before September 2022 is
  OpenAI2022EditInsert (15 March 2022): "We’ve released new versions of
  GPT‑3 and Codex which can edit or insert content into existing text".
  - InstructGPT had been the API default since 27 January 2022
    (OpenAI2022InstructGPT).
  - **Gap:** I opened no complete list of OpenAI's releases for March to
    September 2022, so a later release before September is not ruled out.
- **Released during the Microsoft arm:**
  - ChatGPT, 30 November 2022: a free research preview, "fine-tuned from a
    model in the GPT‑3.5 series" (OpenAI2022ChatGPT).
  - A new Codex model in Copilot, 14 February 2023 (Zhao2023Copilot). The
    post gives no version and no roll-out schedule.
  - GPT-4, 14 March 2023: for ChatGPT Plus subscribers, and in the API
    "(with a waitlist)" (OpenAI2023GPT4).
  - GPT-4 in "GitHub Copilot X", from 22 March 2023: technical previews one
    had to sign up for ("Sign up for the technical preview"). They covered
    chat and pull-request descriptions (Dohmke2023CopilotX). Whether any
    programmers in the study had them is not known.
- **Left out:** which model ran Copilot during the Accenture and
  Anonymous Company arms (July and October 2023 onwards). I opened no GitHub
  source for mid-2023 or later.
- **Caveat.** The row's AI is a product, not a model. The vendor behind the
  model (OpenAI) is not the product's vendor (GitHub). The cell therefore
  names the model behind the product, not OpenAI's newest model.
- **Proposed cell: "OpenAI Codex"** (or "Codex (GPT-3 descendant)" if a hint
  at the base model is wanted).

### 3. Noy2023Experimental: professional writing, by March 2023, ChatGPT

- **The period.**
  - The working paper is dated 10 March 2023 and gives no dates for the
    experiment.
  - The participants "sign up for ChatGPT between the first and second
    task" (who-gains.bib), and ChatGPT opened on 30 November 2022.
  - So the data fall between 30 November 2022 and 10 March 2023. This is an
    inference from the two dates, not a date the study gives.
- **Newest at the start: ChatGPT, on a GPT-3.5 model, free.**
  OpenAI2022ChatGPT: "ChatGPT is fine-tuned from a model in the GPT‑3.5
  series, which finished training in early 2022."; "During the research
  preview, usage of ChatGPT is free."
- **Released during the period:**
  - ChatGPT Plus, a paid plan. OpenAI2026ChatGPTNotes: "Feb 9 2023
    Introducing ChatGPT Plus [...]"; on 13 February 2023, Plus users were
    defaulted "to a faster version of ChatGPT, formerly known as “Turbo”",
    and "We rolled out the ability to purchase ChatGPT Plus
    internationally".
  - gpt-3.5-turbo in the API, 1 March 2023 (OpenAI2023ChatGPTAPI, archived
    copy): "The ChatGPT model family we are releasing today, gpt-3.5-turbo,
    is the same model used in the ChatGPT product."
  - GPT-4 came on 14 March 2023, after the paper's date.
- **Caveat: the definition does not fit, because there is no first day.**
  The bound is "on or before 10 March 2023".
- **Proposed cell: "GPT-3.5 (ChatGPT)"**

### 4. DellAcqua2026Navigating: consultants, spring 2023, GPT-4

- **Newest at the start: GPT-4, released 14 March 2023**
  (OpenAI2023GPT4): "OpenAI March 14, 2023 Milestone GPT‑4".
  - Access was limited. The same page says: "We are releasing GPT‑4’s text
    input capability via ChatGPT and the API (with a waitlist)"; "ChatGPT
    Plus subscribers will get GPT‑4 access on chatgpt.com with a usage
    cap."
  - OpenAI2026ChatGPTNotes has the same date: "We’re excited to bring
    GPT-4, our latest model, to our ChatGPT Plus subscribers."
- **Released during the period:** no newer model. A new GPT-4 version,
  gpt-4-0613, came on 13 June 2023 (OpenAI2023FunctionCalling). That is
  after the study's "end of April" version, and it may or may not fall in
  its "spring".
- **Caveat.** The study fixed the model ("GPT-4 as available at the end of
  April, 2023"), so the column adds only the release date.
- **Proposed cell: "GPT-4 (from 14 Mar.)"**

### 5. Otis2026Uneven: entrepreneurs, May to Nov. 2023, GPT-4

- **Newest at the start (1 May 2023): GPT-4**, for paying ChatGPT Plus
  subscribers and in the API with a waitlist (OpenAI2023GPT4, as in row 4).
- **Released during the period:**
  - gpt-4-0613, a GPT-4 version, 13 June 2023 (OpenAI2023FunctionCalling):
    "Developers can now describe functions to gpt-4-0613".
  - GPT-4 opened to all paying API customers, 6 July 2023 (OpenAI2023GPT4API,
    archived copy): "Starting today, all paying API customers have access
    to GPT-4."
  - Image input in ChatGPT for Plus users, 25 September 2023
    (OpenAI2026ChatGPTNotes): "Image input will be generally available to
    Plus users on all platforms". The note names no model.
  - **GPT-4 Turbo, as a preview in the API, 6 November 2023**
    (OpenAI2023DevDay): "Today we’re launching a preview of the next
    generation of this model, GPT‑4 Turbo".
- **Caveat.** The study says "GPT-4-powered" but not which GPT-4 version, nor
  whether it moved to GPT-4 Turbo in November. The column only bounds this.
- **Proposed cell: "GPT-4; Turbo from 6 Nov."**

### 6. Kim2024Helping: mathematics task, Sept. to Oct. 2023, ChatGPT

- **Newest at the start (1 September 2023): GPT-4, but in ChatGPT only for
  paying subscribers.**
  - Plus subscribers had it since 14 March 2023 (OpenAI2026ChatGPTNotes,
    OpenAI2023GPT4).
  - ChatGPT Enterprise had it since 28 August 2023 (OpenAI2026ChatGPTNotes:
    "Introducing ChatGPT Enterprise [...] unlimited higher-speed GPT-4
    access").
  - ChatGPT's default model was GPT-3.5. OpenAI2026ChatGPTNotes, 3 August
    2023: "When starting a new chat as a Plus user, ChatGPT will remember
    your previously selected model — no more defaulting back to GPT-3.5."
    This shows that GPT-3.5 was the default. The note does not spell out
    which model free users had.
- **Released during the period:** no newer language model.
  - Image input for Plus users came on 25 September 2023 (as in row 5).
  - DALL·E 3 entered ChatGPT in beta on 16 October 2023 (OpenAI2026ChatGPTNotes),
    but it is an image model, so it is left out.
- **Caveat.** The study says "ChatGPT", not which plan. Separately, the
  authors' own check used "the default GPT-3.5" on 14 January 2024
  (who-gains.bib). That is the authors' query, not evidence about the
  students.
- **Proposed cell: "GPT-4 (paid plans only)"**

### 7. Becker2025Measuring: developers on their own projects, Feb. to June 2025, Claude 3.5 and 3.7 Sonnet

- **Newest at the start (1 February 2025): Claude 3.5 Sonnet (upgraded).**
  - Anthropic2024Claude35Upgrade (22 October 2024): "The upgraded Claude
    3.5 Sonnet is now available for all users."
  - Anthropic2026ReleaseNotes has no model launch between 4 November 2024
    (Claude Haiku 3.5) and 24 February 2025.
- **Released during the period:**
  - Claude 3.7 Sonnet, 24 February 2025 (Anthropic2025Claude37): "now
    available on all Claude plans—including Free, Pro, Team, and
    Enterprise"; "Extended thinking mode is available on all surfaces
    except the free Claude tier." Anthropic2026ReleaseNotes has the same
    date.
  - **Claude Opus 4 and Claude Sonnet 4, 22 May 2025** (Anthropic2025Claude4):
    "The Pro, Max, Team, and Enterprise Claude plans include both models
    and extended thinking, with Sonnet 4 also available to free users."
    Anthropic2026ReleaseNotes has the same date.
- **Caveats.**
  - The study itself says that most issues were done in February and March,
    "before models like Claude 4 Opus or Gemini 2.5 Pro were released"
    (who-gains.bib).
  - The developers "primarily" used Cursor Pro and Claude, so other models
    are not excluded. The definition looks only at Anthropic.
- **Proposed cell: "Claude 4 (from 22 May)"**

### 8. Cruces2026Does: sorted by education, Sept. to Nov. 2025, GPT-4.1 (OpenAI)

- **Newest at the start (1 September 2025): GPT-5, on all ChatGPT plans.**
  - OpenAI2026ChatGPTNotes, 7 August 2025: "GPT-5 is slowly rolling out to
    all users on ChatGPT Plus, Pro, Team, and Free plans worldwide"; "GPT-5
    in ChatGPT is our next flagship model and the new default for all
    logged-in users."; "GPT-5 is available to all ChatGPT Tiers."
  - Before that, OpenAI released the open-weight gpt-oss models on 5 August
    2025 (OpenAI2026ModelNotes).
- **Released during the period** (the study gives no end date within
  November):
  - GPT-5-Codex, 15 September 2025, in Codex only (OpenAI2026ChatGPTNotes:
    "Note: GPT-5-Codex is not currently supported in ChatGPT or the API.").
    It reached the API on 23 September 2025 (OpenAI2026ModelNotes).
  - GPT-5-Codex-Mini, 7 November 2025 (OpenAI2026ModelNotes).
  - **GPT-5.1, 12 November 2025** (OpenAI2026ChatGPTNotes): "rolling out
    first to paid (Pro, Plus, Go, Business) users, then to free and
    logged-out users".
  - GPT-5.1 Pro and GPT-5.1-Codex-Max, 19 November 2025
    (OpenAI2026ChatGPTNotes, OpenAI2026ModelNotes).
- **Caveat: the definition misleads most here.** The experiment fixed an
  embedded GPT-4.1, which is older than GPT-5 (GPT-4.1 reached ChatGPT on
  14 May 2025 according to OpenAI2026ChatGPTNotes). The column therefore
  shows what participants could have had outside the experiment, not what
  they used.
- **Proposed cell: "GPT-5; 5.1 from 12 Nov."**

## Summary of proposed cells

| Row | Study | Proposed cell |
|---|---|---|
| 1 | Customer support | GPT-3 (beta, June 2020) |
| 2 | Programmers, three companies | OpenAI Codex |
| 3 | Professional writing | GPT-3.5 (ChatGPT) |
| 4 | Consultants | GPT-4 (from 14 Mar.) |
| 5 | Entrepreneurs | GPT-4; Turbo from 6 Nov. |
| 6 | Mathematics task | GPT-4 (paid plans only) |
| 7 | Developers, own projects | Claude 4 (from 22 May) |
| 8 | Sorted by education | GPT-5; 5.1 from 12 Nov. |

The column needs a heading that says what it bounds, for example "Newest
model then" or "Newest public model". It also needs a caption sentence:
it gives the vendor's newest model at the start of the data period, or
released during it, and not what the participants used.

## Left out

- **Row 2, later arms:** which model powered Copilot from July 2023
  onwards. No GitHub source was opened for that time.
- **Row 2, before September 2022:** any OpenAI release between 15 March
  and September 2022. I opened no list of releases for that time.
- **Row 1:** the start date of the InstructGPT beta. The source says only
  "more than a year" before 27 January 2022.
- **Row 3:** the experiment's own dates. The working paper gives none, and
  I did not open the later published version.
- **Row 6:** a vendor sentence saying which model free ChatGPT users had in
  September 2023. Only the default for Plus users is quoted.
- **gpt-4-0613 (rows 4 and 5):** whether it reached ChatGPT. The post
  covers the API.
- **Image, speech and video models:** left out by choice.

## Search protocol (every page fetched, curl with default user agent, 2026-12-04)

| URL | Outcome |
|---|---|
| https://help.openai.com/en/articles/6825453-chatgpt-release-notes | 200; used (OpenAI2026ChatGPTNotes) |
| https://help.openai.com/en/articles/9624314-model-release-notes | 200; used (OpenAI2026ModelNotes) |
| https://openai.com/index/chatgpt/ | 200; used (OpenAI2022ChatGPT) |
| https://platform.claude.com/docs/en/release-notes/overview | 200; used (Anthropic2026ReleaseNotes) |
| https://github.blog/news-insights/product-news/github-copilot-is-generally-available-to-all-developers/ | 200; used (Dohmke2022Copilot) |
| https://openai.com/index/gpt-2-1-5b-release/ | 200; OpenAI2019GPT2Release |
| https://openai.com/index/openai-api/ | 200; OpenAI2020API |
| https://openai.com/index/api-no-waitlist/ | 200; OpenAI2021NoWaitlist |
| https://openai.com/index/gpt-3-apps/ | 200; used in COUNTER of OpenAI2020API only |
| https://openai.com/index/openai-codex/ | 200; OpenAI2021Codex |
| https://openai.com/index/instruction-following/ | 200; OpenAI2022InstructGPT |
| https://openai.com/index/gpt-3-edit-insert/ | 200; OpenAI2022EditInsert |
| https://github.blog/news-insights/product-news/github-copilot-now-has-a-better-ai-model-and-new-capabilities/ | 200; Zhao2023Copilot |
| https://github.blog/news-insights/product-news/github-copilot-x-the-ai-powered-developer-experience/ | 200; Dohmke2023CopilotX |
| https://openai.com/index/introducing-chatgpt-and-whisper-apis/ | 200; shows only "Updated: April 24, 2024", so the archived copy was used |
| https://archive.org/wayback/available?url=openai.com/blog/introducing-chatgpt-and-whisper-apis&timestamp=20230302 | snapshot 20230302224815 |
| http://web.archive.org/web/20230302224815/https://openai.com/blog/introducing-chatgpt-and-whisper-apis | 200; OpenAI2023ChatGPTAPI |
| https://openai.com/index/gpt-4-research/ | 200; OpenAI2023GPT4 |
| https://openai.com/index/function-calling-and-other-api-updates/ | 200; OpenAI2023FunctionCalling |
| https://openai.com/index/gpt-4-api-general-availability/ | 200; shows only "Updated: April 24, 2024"; body quoted, date from the archived copy |
| https://archive.org/wayback/available?url=openai.com/blog/gpt-4-api-general-availability&timestamp=20230707 | snapshot 20230708004952 |
| http://web.archive.org/web/20230708004952/https://openai.com/blog/gpt-4-api-general-availability | 200; OpenAI2023GPT4API |
| https://openai.com/index/new-models-and-developer-products-announced-at-devday/ | 200; OpenAI2023DevDay |
| https://openai.com/index/introducing-gpt-5/ | 200; header read, not used (the release notes give the date and the plans) |
| https://openai.com/index/gpt-5-1/ | 200; header read, not used (as above) |
| https://www.anthropic.com/news/3-5-models-and-computer-use | 200; Anthropic2024Claude35Upgrade |
| https://www.anthropic.com/news/claude-3-7-sonnet | 200; Anthropic2025Claude37 |
| https://www.anthropic.com/news/claude-4 | 200; Anthropic2025Claude4 |

No page refused the default user agent, and no bot check or login form
was served. The URLs of vendor posts were tried directly; no search
engine was used.

The provenance blocks already in `known-items.bib` say their pages were
downloaded with "User-Agent Mozilla/5.0" on 2026-12-01. Today's downloads
used curl's default user agent, and all 56 of their existing QUOTEs are
still on the pages.

## Text to add to known-items.bib (not edited by me)

The three existing keys below gain new QUOTE lines. In each block, add the
lines after the last QUOTE line. Add the following sentence to the
FOUND-VIA line: "Re-opened with curl (default user agent) on 2026-12-04
for the QUOTEs dated 2026-12-04; all earlier QUOTEs still on the page."
You may also extend the CLAIM line.

**OpenAI2026ChatGPTNotes** (extend the CLAIM with: ChatGPT Plus from
February 2023, GPT-3.5 the default in August 2023, GPT-4 for ChatGPT
Enterprise from 28 August 2023, image input for Plus from 25 September 2023,
GPT-5 on all tiers, and GPT-5.1 paid users first):

```
% QUOTE (9 Feb 2023): "Feb 9 2023 Introducing ChatGPT Plus As we recently announced, our Plus plan comes with early access to new, experimental features."
% QUOTE (13 Feb 2023): "We’ve updated performance of the ChatGPT model on our free plan in order to serve more users. Based on user feedback, we are now defaulting Plus users to a faster version of ChatGPT, formerly known as “Turbo”."
% QUOTE (13 Feb 2023, 2): "We rolled out the ability to purchase ChatGPT Plus internationally"
% QUOTE (3 Aug 2023 heading): "August 3, 2023 Updates to ChatGPT"
% QUOTE (3 Aug 2023): "When starting a new chat as a Plus user, ChatGPT will remember your previously selected model — no more defaulting back to GPT-3.5."
% QUOTE (28 Aug 2023): "August 28, 2023 Introducing ChatGPT Enterprise Today we’re launching ChatGPT Enterprise, which offers enterprise-grade security and privacy, unlimited higher-speed GPT-4 access"
% QUOTE (25 Sep 2023): "September 25, 2023 New voice and image capabilities in ChatGPT"
% QUOTE (25 Sep 2023, 2): "Image input will be generally available to Plus users on all platforms"
% QUOTE (7 Aug 2025, 2): "GPT-5 in ChatGPT is our next flagship model and the new default for all logged-in users."
% QUOTE (7 Aug 2025, 3): "GPT-5 is available to all ChatGPT Tiers."
% QUOTE (12 Nov 2025, 2): "GPT-5.1 Instant and Thinking are rolling out first to paid (Pro, Plus, Go, Business) users, then to free and logged-out users"
```

**OpenAI2026ModelNotes** (extend the CLAIM with: gpt-oss on 5 August 2025,
GPT-5 on 7 August 2025, GPT-5-codex on 15 September 2025 and in the API on
23 September 2025, GPT-5-Codex-Mini on 7 November 2025, GPT-5.1-Codex-Max
on 19 November 2025):

```
% QUOTE (5 Aug 2025): "August 5, 2025 Introducing two open-weight models: gpt-oss-120b and gpt-oss-20b We’re releasing two open-weight reasoning models"
% QUOTE (7 Aug 2025): "August 7, 2025 GPT-5 GPT-5 is slowly rolling out to all users on ChatGPT Plus, Pro, Team, and Free plans worldwide"
% QUOTE (15 Sep 2025): "September 15, 2025 Introducing GPT-5-codex We’re adding GPT-5-codex, a GPT-5 variant optimized for agentic coding in Codex."
% QUOTE (23 Sep 2025): "September 23, 2025 GPT-5-codex now available in Responses API"
% QUOTE (7 Nov 2025): "November 7, 2025 Introducing GPT-5-Codex-Mini Today we are introducing a new GPT-5-Codex-Mini model option to Codex CLI and the IDE Extension."
% QUOTE (19 Nov 2025): "November 19, 2025 Introducing GPT-5-Codex-Max GPT-5.1-Codex-Max is our new frontier agentic coding model"
```

**OpenAI2022ChatGPT** (extend the CLAIM with: fine-tuned from a model in
the GPT-3.5 series):

```
% QUOTE (body, model): "ChatGPT is fine-tuned from a model in the GPT‑3.5 series, which finished training in early 2022."
```

(The hyphen in "GPT‑3.5" is U+2011, the non-breaking hyphen, as on the
page.)

**Dohmke2022Copilot** (extend the CLAIM with: for $10 a month or $100 a
year, free for verified students and maintainers of popular open-source
projects):

```
% QUOTE (subtitle, price): "generally available to all developers for $10 USD/month or $100 USD/year. It will also be free to use for verified students and maintainers of popular open source projects."
```

**Anthropic2026ReleaseNotes**: no new QUOTE is needed. The quotes for 22
October 2024, 4 November 2024, 24 February 2025 and 22 May 2025 were
re-checked on today's page and are all there. Optionally add to the
COUNTER: "re-read 2026-12-04: no entry between 4 November 2024 and 24
February 2025 launches a model."
