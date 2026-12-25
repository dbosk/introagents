---
title: AGENTS.md
---

# AGENTS.md

`AGENTS.md` is a simple Markdown file that tells coding agents how to work in a
project.

Think of it as a README for agents: a predictable place for setup commands,
test commands, code style notes, security warnings, and other project-specific
instructions that would be awkward to repeat in every chat.

## Intended learning outcomes covered on this page

After working through this page, students should be better able to:

- distinguish between persistent instructions and reusable memory or context
- use `AGENTS.md` and skills appropriately as reusable instruction layers in a
  project workflow

## What belongs in it

Common things to include are:

- setup, build, and test commands
- where important code lives
- code style or naming conventions
- testing expectations
- security or data-handling constraints
- commit or pull request expectations

## Why not put this in `README.md`?

`README.md` is mainly for humans.
`AGENTS.md` is mainly for coding agents.

That separation keeps the human README shorter while still giving agents the
practical instructions they need.

## A minimal example

`AGENTS.md` has no required schema. It is just Markdown.

```markdown
# AGENTS.md

## Setup commands

- Install dependencies: `uv sync`
- Run tests: `pytest`

## Code style

- Use small functions.
- Prefer explicit names over clever abbreviations.

## Before finishing

- Run the relevant tests.
- Summarize any limitations or follow-up risks.
```

## How precedence works

For `AGENTS.md` itself, two rules are especially useful:

- the closest `AGENTS.md` in the directory tree wins
- explicit user instructions in chat override the file

That means a monorepo can have one top-level `AGENTS.md` plus smaller nested
files for subprojects.

## `AGENTS.md` and Claude Code

`AGENTS.md` is cross-agent. `CLAUDE.md` is Claude Code's own always-loaded
instructions file.

By default, Claude Code [reads `AGENTS.md` only when there is no `CLAUDE.md`](https://code.claude.com/docs/en/memory#agents-md)
in the folder you start it in or above it. This needs version 2.1.277 or
later. If there is a `CLAUDE.md`, it reads that one instead. The nearest-wins
rule above is the `AGENTS.md` convention, not a general rule for every
Claude-specific file.

If a repository uses `AGENTS.md` and you also want instructions for Claude
Code only, create a `CLAUDE.md` that imports it:

```markdown
@AGENTS.md

## Claude Code

- Use plan mode for larger changes.
```

That way you keep one shared set of project instructions for many tools, while
still allowing Claude-specific additions.

## Contrast with skills and memory

Keep one repository and one task fixed:

> Explain code in a beginner-friendly way, and run `pytest -q` before finishing
> if code changed.

If that guidance should apply across the whole repository and across tools, it
belongs in `AGENTS.md`.

If the guidance is instead `Use plan mode for non-trivial changes`, that is not
cross-agent. It belongs in a tool-specific file such as `CLAUDE.md`.

If the guidance is a reusable explanation procedure such as `start with an
analogy, then show the control flow, then mention one misconception`, that is a
skill.

If the guidance is temporary, such as `Sofia only needs a rough answer before
today's meeting`, that is session context, not an `AGENTS.md` rule.

Some teams go one step further and keep `AGENTS.md` and `CLAUDE.md` literally
the same by making one a symlink to the other. That can work well when your
operating system, editor, and Git setup all handle symlinks cleanly, but the
import pattern above is the more portable default.

## When students should create one

Create `AGENTS.md` when:

- you keep repeating the same build, test, or style instructions
- several people or several tools work in the same repository
- you want project instructions in version control instead of hidden in chat
- you want a cleaner handoff between humans and agents

## Next step

- [Get started with Claude Code](claude-code.html)
- [Learn what skills are](skills.html)
- [Get started with OpenCode](opencode.html)

## Official links

- [AGENTS.md](https://agents.md)
- [How Claude remembers your project](https://docs.anthropic.com/en/docs/claude-code/memory)
