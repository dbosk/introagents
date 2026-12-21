---
title: Getting started with agents and skills
---

# Getting started with agents and skills

This section holds the first of two workshops for students on working
with AI agents. It needs a laptop with a terminal, and no earlier
programming.

You start an agent in a folder of your own course material, and see what
it can do there that a chat in the browser cannot. You then open the same
folder in VS Code or VSCodium, where the agent's instructions and skills
come along, because they are files.

The rest is about skills, and about having the agent write them:

- one that works by the
  [EECS Code of Honour](https://www.kth.se/en/eecs/utbildning/hederskodex/inledning-1.17237);
- one that finds deadlines and course information in Canvas, with the
  program [`canvaslms`](https://github.com/dbosk/canvaslms);
- and the two together, so that the agent looks up what the course at
  hand says about generative AI before it helps you.

The material is built from one source into slides and lecture notes. The
notes say how the examples were recorded, and hold the complete skills
that the agent wrote.

## Before the workshop

1. Install an agent and get access to a model. The student guide has the
   steps, in [Claude Code](../students/claude-code.html) and
   [Model access](../students/model-access.html).
2. Install [VS Code](https://code.visualstudio.com/) or
   [VSCodium](https://vscodium.com/).
3. Make a folder with some notes that you wrote yourself in a course, as
   text files or PDF files. Leave out other people's material and
   personal data. Put it somewhere easy to find, such as `my-course` in
   your `Documents` folder: you will go there in the terminal.
4. If you want to try the part on Canvas yourself: install
   [`canvaslms`](https://github.com/dbosk/canvaslms) with
   [pipx](https://pipx.pypa.io/); it needs Python 3.10 or later.
   Wait with giving it access to your Canvas account until we have talked
   about it in the workshop.

KTH advises great caution with AI agents. Read
[KTH's recommendations](https://intra.kth.se/en/utbildning/e-larande/e-larande-nyheter/ai-agenter-tank-pa-riskerna-och-folj-kth-s-rekommendationer-1.1464834)
before you come; the workshop starts from them.

## Source

- [Browse the `agents/` folder on GitHub](https://github.com/dbosk/introagents/tree/main/agents)
- [The skills that the agent wrote](https://github.com/dbosk/introagents/tree/main/agents/skills)

For the wider picture of working with agents, see the
[student guide](../students/), in particular
[Skills](../students/skills.html).
