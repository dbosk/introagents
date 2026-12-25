# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project at a glance

This repo is the source for "The life agentic" — a GitHub Pages site
(<https://github.com/dbosk/introagents>) introducing students and TCS staff
to agentic LLM tool use. It has **three build pipelines**:

- **`students/`** — Jekyll markdown pages (the main content area, ~16 pages).
  Rendered to HTML by GitHub Pages on push; nothing is built locally.
- **`tcs/`** — a LaTeX/Beamer slide deck (`slides.tex` → `slides.pdf`) plus a
  small Jekyll landing page at `tcs/index.md`. The slide deck is built
  locally with `make`.
- **`agents/`**, **`studying/`** and **`security/`** — didactic decks: one
  literate source, `contents.nw`, gives `slides.pdf` and `notes.pdf`.
  `agents/` and `studying/` are the two halves of a half-day student
  workshop. `security/` is a guest lecture with a chatbot to attack.
  **`book/`** binds the three into one PDF, *The Life Agentic*, in a
  student and a teacher edition. `tcs/` is not in it.

Other top-level pieces worth knowing about:

- `_config.yml` — Jekyll config (`jekyll-theme-primer`).
- `README.md` — landing copy mirrored to the Pages site.
- `makefiles/` and `didactic/` — **git submodules**, load-bearing for the
  slide build (see below).

## Build & preview commands

**First-time setup is mandatory before the slide build will work:**

```bash
git submodule update --init
```

The `tcs/` Makefile `include`s `../makefiles/tex.mk`, `../makefiles/noweb.mk`,
and `../didactic/didactic.mk`; and `tcs/didactic.sty` is a symlink into the
`didactic/` submodule. Without the submodules initialised, the build fails
immediately.

**Build the slides:**

```bash
cd tcs && make            # produces tcs/ltxobj/slides.pdf
                          # (tcs/slides.pdf is a symlink to it)
cd tcs && make clean      # removes built PDFs
```

**Build a didactic deck or the book:**

```bash
~/.claude/skills/didactic-decks/scripts/build_deck.sh --deck agents
make -C book              # both editions; about 20 minutes
```

These need more than the submodules: a newer `didactic` than the pinned
one (they use `\ensv`, `\codebycodesetup` and `\runbasedir`), installed
in `~/texmf`; the `noweave` of <https://github.com/dbosk/noweb>, since they
weave with `-autolang`; and the `mentipy` command, which makes each deck's
`.venv`. `tcs/` uses the pinned `didactic`.

The script builds both PDFs, one after the other, and runs the checks.
Without it, `make -C agents` builds the PDFs only. Never build the two
PDFs of one deck at the same time.

The build uses `latexmk` under the hood and requires `-shell-escape` (already
set in `tcs/Makefile`) because of `minted` and `pythontex`.

**Site preview:** there is **no local Jekyll workflow wired up** in this
repo. The Pages site is rendered on push. If you genuinely need a local
preview, `bundle exec jekyll serve` will work but is not part of the
project's standard workflow.

**No test suite, no linter, no CI** lives in this repo. (The
`makefiles/.circleci/` config belongs to the `makefiles` submodule, not to
introllm.)

## Prose conventions (must be respected)

**British English is a project rule, not a preference.** PR #11 (commit
`a66a542`, "Proofreads student pages and switches to British English")
deliberately swept the student pages over to British spelling. New and
edited prose must follow suit.

- Use: *recognise*, *behaviour*, *centre*, *organise*, *generalisation*,
  *colour*, *whilst*, *learnt*.
- Do **not** use: *recognize*, *behavior*, *center*, *organize*, *color*.

This applies to both `.md` student pages and LaTeX prose in `tcs/`
(`preamble.tex` already sets `babel` to `british`).

**Jekyll front matter** on every published markdown page:

```
---
title: <Page Title>
---
```

**Cross-page links use `.html`, not `.md`** (matches Jekyll's output paths):
`[Model access](model-access.html)`, never `[Model access](model-access.md)`.

**Learning-outcomes scaffolding.** The master list lives in
`students/index.md` under "Intended learning outcomes". Most student pages
carry their own "Intended learning outcomes covered on this page" section
that quotes a subset, lightly rephrased. Keep this pattern when adding new
pages or revising existing ones — do not invent new outcomes that
contradict the master list.

**Academic-level inline citations.** This is student-facing material and
should be exemplary in how it cites. Whenever the prose names a person
(real author, researcher, practitioner) and attributes a claim, result, or
idea to them, that inline mention must carry a hyperlink to the source —
not only the Further reading list at the bottom of the page. Conventions:

- **Anchor span.** One hyperlink wrapping both the person's name and the
  concept/claim/idea attributed to them, e.g.
  `[Simon Willison's *lethal trifecta*](url)`. Keep the span tight — name
  plus the attribution unit. Do not wrap whole sentences or paragraphs.
- **Which mentions to link.** The mention where the actual claim/result/
  idea is being attributed. Subsequent mentions of the same person in the
  same section for context or comparison stay plain text.
- **Link target.** The original source by the person. If only an
  indirect source exists on the page (e.g., the person is paraphrased
  through someone else's article), link to that surrogate source —
  the one already in Further reading.
- **Keep Further reading lists.** Inline links and Further reading lists
  coexist; the inline link makes the attribution scannable in prose, the
  Further reading list remains the bibliographic apparatus. Do not remove
  one when adding the other.

This convention applies to all student-facing `.md` pages and to LaTeX
prose in `tcs/`.

## LaTeX / Beamer conventions in `tcs/`

- The `didactic` package (`didactic.sty`, loaded via the submodule symlink)
  supplies **semantic environments** — `question`, `exercise`, `activity`,
  `remark` — on top of standard `block`, `definition`, `theorem`. Prefer
  these over a generic `block` when the semantic intent matches; they are
  colour-coded in Beamer and degrade gracefully in handouts.
- Preamble uses `babel` with `swedish,british` (British primary),
  `biblatex` (alphabetic), `minted`, `pythontex`, `csquotes`, `cleveref`.
  Use `\cref{}` rather than `\S\ref{}`, and `\enquote{}` rather than raw
  `` ``...'' ``.
- `pythontex` working dir is `..` (one level up from `tcs/`).

## Didactic decks (`agents/`, `studying/`, `security/`)

- Edit `contents.nw`, never `contents.tex` or `examples/`, which are
  generated.
- Transcripts and the skills in `*/transcripts/` and `*/skills/` are
  recordings of real runs. Do not edit what the agent said: shorten with
  `[...]`, or record again.
- Every claim about the world has a source in the deck's `ltnotes.bib`
  with a provenance block, and the searches are reported in
  `search-appendices.tex`.
- Labels and bibliography keys must be unique, or mean the same, across
  the decks, since the book binds them. `make -C book` checks this.

## Private / local files

- `tcs/elena.email` — mode `600`, contains a private email used as raw
  material for one slide demo. Off-limits: do not read it, do not commit
  it. It currently shows as untracked in `git status`; that is intentional.

## Relevant skills installed

Let these auto-trigger rather than re-deriving their conventions:

- `didactic-decks` — when editing `agents/`, `studying/`, `security/` or
  `book/`.
- `latex-writing` — when editing `tcs/*.tex`.
- `didactic-notes` — when adding pedagogical reasoning; keep those in
  `\ltnote{}`, out of student-facing prose.
- `variation-theory` and `try-first-tell-later` — when adding examples or
  exercises to student pages.
- `commit` — for atomic commits.

## AGENTS.md

`AGENTS.md` at the repo root is a symlink to this file, so non-Claude
agents (Copilot CLI, OpenCode, etc.) read the same conventions. Edit
`CLAUDE.md`; the symlink propagates the change.
