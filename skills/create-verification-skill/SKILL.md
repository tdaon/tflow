---
name: create-verification-skill
description: Write a repo skill for running the app and verifying changes.
disable-model-invocation: true
---

Find out how this repo's app is built, run and used. Write a skill named `verify` that lets a fresh agent start it, exercise the affected behavior and tell success from failure. Put it where the repo keeps agent skills. If there is no such place, use `.claude/skills/verify/` for Claude Code and Copilot, or `.agents/skills/verify/` for Codex. Update an existing verification skill rather than adding a second one.

Leave the new skill agent-invocable, with a description saying when to use it. Reuse existing commands and add a script only where steps are mechanical. Use local or test environments, and say what must never be touched.

In the repo's own agent instructions, say to run `verify` before reporting a change to the app as done and to say what it couldn't check, so agents without my personal instructions use it too. Add it to the instruction file the repo already has; if there is none, create `AGENTS.md`.

Prove the skill works: have a fresh agent follow it, then introduce a deliberate fault and check that the skill catches it. Remove the fault without committing it. Report what passed, what the skill can't verify and anything that blocked a step.
