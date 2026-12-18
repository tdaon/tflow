# tflow

tflow is a starting point for working with coding agents across Copilot, Claude Code and Codex.

## Main mode: `/tflow`

Give the agent a goal and a way to tell whether it succeeded. Use `/tflow` in Copilot or Claude Code and `$tflow` in Codex.

```text
/tflow Fix duplicate notifications after retries. Show that a legitimate second notification still gets delivered.
```

For that task, the agent chooses where to dig deeper, delegates independent work when useful and verifies the combined result. You opt in each time. Your approval rules stay the same.

## Philosophy

Be clear about the outcome, the boundaries and what counts as evidence. Let the agent choose how to get there.

Match the effort to the risk. A wording change might need only a read-through. A fix for a race condition needs evidence that the original failure no longer occurs.

Keep the defaults small. When a mistake recurs, consider whether a test, a type or a better interface could prevent it.

## Layers

1. **Personal preferences** define how you collaborate and which actions need your approval.
2. **Engineering principles** guide decisions about design, complexity and verification.
3. **Repository knowledge** stays with the code. It covers project-specific constraints and the reasons behind them.
4. **Optional skills** provide deeper workflows when a task calls for them.

[instructions.md](instructions.md) contains the first two layers. Review these defaults before installing.

## Focused skills

When you already know which question matters, use a focused skill directly. Agents can suggest one, but you decide when to run it.

| Skill | Example |
| --- | --- |
| `challenge` | Do we need a queue for this workload? |
| `design` | Where should retries live so callers cannot double-submit? |
| `simplify` | Reduce the number of states in this diff without changing behavior. |
| `prove` | Can two workspaces start concurrently without losing either configuration? |
| `learn` | Which correction from this session is worth keeping? |

**Don't treat this as a mandatory sequence.** Most tickets should still start with a simple natural-language request. Reach for a skill when you want the agent to focus its attention on a particular engineering concern.

See [skill examples](examples.md) for prompts and when to use each skill.

## Install

On macOS or Linux, use a GitHub account with access to this private repository:

```sh
git clone https://github.com/tdaon/tflow.git
cd tflow
./install.sh
```

The installer links the instructions and skills for all three agents to this checkout. Keep it in place. If the installer reports a conflict, back up the existing file and move it aside before retrying.

Start a fresh session. In Codex, a global `AGENTS.override.md` takes precedence.

## Update

From the same checkout, pull the latest changes and link any new skills:

```sh
git pull --ff-only && ./install.sh
```

Start a new session to pick up the changes.
