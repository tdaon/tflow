# Skill examples

For everyday work, ask directly: "Implement this ticket", "Explain this code" or "Review this diff".

These examples use `/` commands for Copilot and Claude Code. In Codex, use `$` instead, as in `$tflow`.

## Main mode: `/tflow`

- `/tflow Fix duplicate notifications after retries. Show that a legitimate second notification still gets delivered.`
- `/tflow Investigate why startup slowed down. Identify the bottleneck before proposing changes. No edits yet.`
- `/tflow Migrate the CLI and web app to the new parser. Keep the output identical for both clients and verify them together.`

Use this mode when you want the agent to choose the approach for one task. Use a focused skill below when you already know which question matters.

## Focused skills

### Challenge: Is this worth doing?

- `/challenge Should we add an ask-t skill, or would asking the agent directly work just as well?`
- `/challenge This ticket proposes adding Redis. What evidence suggests caching would fix the slowdown?`

Expect a recommendation, the strongest alternative and what would change the decision.

### Design: How should it work?

- `/design Where should retries live so that two callers cannot submit the same payment twice?`
- `/design How should we identify and manage multiple development environments for one workspace?`

Expect a comparison of concrete designs and their trade-offs before implementation.

### Simplify: What can we remove?

- `/simplify Reduce the number of states in this diff while preserving error handling.`
- `/simplify Which abstractions make this module harder to follow? Suggest changes only.`

By default, the agent can edit the current diff and check that behavior is preserved. Ask for suggestions only if you want to decide first.

### Prove: How do we know?

- `/prove Can two workspaces start at the same time without losing either SSH configuration? Compare the fix with the original failure.`
- `/prove Is this faster than main on the same workload?`

Expect a verdict, repeatable evidence and a clear account of what remains unverified.

### Learn: What should change next time?

- `/learn I keep correcting the same validation bug. Could a type or test prevent it?`
- `/learn Did any of our instructions make this task harder? What could we remove?`

Expect a proposed improvement and a way to evaluate it. The agent waits for approval before changing files or saving a preference.
