# tflow

A collection of engineering principles and skills I use when working with coding agents.

Modern models are already pretty good at engineering. I'd rather give them clear expectations, good tools and room to exercise judgment than prescribe every step they take.

tflow is where I experiment with that balance. It works with GitHub Copilot, Claude Code and Codex.

## How I use it

Most of the time, I just ask the agent to do something. The [shared instructions](instructions.md) cover how I like to collaborate and what I expect from a finished change.

For more involved work, I reach for **`/tflow`** (`$tflow` in Codex).

```text
/tflow The office coffee machine went offline and somehow took down payroll.
Find out why, fix it and prove we can pay people without espresso.
```

The agent decides where to dig deeper, which assumptions to challenge, what can run in parallel and how to verify the result. My approval rules stay the same.

When I'm stepping away, I use **`/away`** (`$away` in Codex). It includes `/tflow` by reference, so I only invoke `/away`. The agent works toward a checkable result and leaves a short summary of the evidence and anything that needs my attention. It can't wake a stopped session, grant permissions or publish automatically.

## The usual path

1. **Once per repo:** run `/create-verification-skill`, so agents can check their own work.
2. **Each task:** just ask. Use `/tflow` when it's involved, or `/away` when you're stepping away.
3. **If you had to correct the agent:** run `/learn` before closing the session.
4. **Now and then:** run `/correct` to fix mistakes that keep coming back. You can also schedule it (see below).
5. **Before keeping a new instruction:** run `/eval` to see whether it changes anything.

Reach for the other skills only when you're stuck on that particular question.

To schedule `correct`, use a scheduler that runs on your machine and can read your skills. Point the prompt at the file, because a scheduled `/correct` may not start an explicit-only skill:

```text
Read ~/.claude/skills/correct/SKILL.md and follow it for this repo. Review only.
```

## Philosophy

- Give the agent standards, not a script.
- Prefer simpler designs over clever implementations.
- Verify behavior rather than trusting explanations.
- Turn recurring mistakes into better tools, types and tests.
- Remove instructions that no longer earn their place.

Models keep improving. Every so often I find a rule that solves a problem the model no longer has.

## Focused skills

When I already know which question matters, I use a focused skill. The agent can suggest one, but I decide when to run it.

| Skill | Example |
| --- | --- |
| `teach` | I understand retries. Why could this one charge a customer twice? |
| `reframe` | Two people save the same form. The last one wins. What do we call that? |
| `sharpen` | Turn "make startup faster" into a request we can measure. |
| `challenge` | Do we need Kafka for twelve events a day? |
| `tradeoffs` | Where should retries live so callers cannot double-submit? |
| `learn` | Which correction from this session is worth keeping? |
| `correct` | Which mistakes keep coming back, and what would make them impossible? |
| `eval` | Does this instruction change what the agent does, or just add words? |
| `create-verification-skill` | How can an agent prove a change works in this repo? |

**Don't treat this as a mandatory sequence.** Most tickets should still start with a simple natural-language request. Reach for a skill when you want the agent to focus its attention on a particular engineering concern.

`learn` looks at one session. `correct` looks across a repo's history and fixes what keeps recurring. Both build on `reflect` and `correct` from Lauren Tan's [pstack](https://github.com/cursor/plugins/tree/main/pstack) (MIT).

See [skill examples](examples.md) for prompts and when to use each skill.

## Install

These are my defaults. Give the [instructions](instructions.md) a read before making them yours.

On macOS or Linux, clone the repository and run the installer:

```sh
git clone https://github.com/tdaon/tflow.git
cd tflow
./install.sh
```

On Windows, run the PowerShell installer from the checkout instead:

```powershell
git clone https://github.com/tdaon/tflow.git
cd tflow
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Windows only lets you link single files with Developer Mode on (Settings > System > For developers) or from an administrator shell, so turn one of those on first. Skill folders fall back to junctions and need neither.

The installer links the instructions and skills for all three agents to this checkout. Keep it in place. If the installer reports a conflict, back up the existing file and move it aside before retrying.

Start a fresh session. In Codex, a global `AGENTS.override.md` takes precedence.

## Update

From the same checkout, pull the latest changes and link any new skills:

```sh
git pull --ff-only && ./install.sh
```

On Windows, run `git pull --ff-only` followed by `powershell -ExecutionPolicy Bypass -File .\install.ps1`.

Start a new session to pick up the changes.
