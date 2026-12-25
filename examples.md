# Skill examples

For everyday work, ask directly: "Implement this ticket", "Explain this code" or "Review this diff".

These examples use `/` commands for Copilot and Claude Code. In Codex, use `$` instead, as in `$tflow`.

## Main mode: `/tflow`

- `/tflow Fix duplicate notifications after retries. Show that a legitimate second notification still gets delivered.`
- `/tflow Investigate why startup slowed down. Identify the bottleneck before proposing changes. No edits yet.`
- `/tflow Migrate the CLI and web app to the new parser. Keep the output identical for both clients and verify them together.`

Use this mode when you want the agent to choose the approach for one task. Use a focused skill below when you already know which question matters.

## Unattended mode: `/away`

- `/away Fix duplicate notifications after retries. Verify that a second legitimate notification still arrives. Leave the changes local.`

Use this instead of `/tflow` when you won't be around to answer questions. Expect the agent to try safe alternatives and report what it verified, where it stopped and what needs your decision.

## Focused skills

### Teach: How does this idea work?

- `/teach` explains the most recent proposal in the conversation.
- `/teach I understand a mutex. Why would we need a file lock if two processes start at once?`

Expect a concrete example showing what changes, where the approach can fail and how to judge the trade-off yourself.

### Reframe: What do I call this problem?

- `/reframe Two people edit the same record. The second save silently overwrites the first person's changes.`
- `/reframe Our tests pass locally but fail in CI. What terms would help me distinguish the possible causes?`

Expect plain-language explanations tied to your example and a clearer description of the problem.

### Sharpen: How can I ask for a better result?

- `/sharpen Make startup faster without changing what users see.`
- `/sharpen Help me ask for a fix to the flaky CI test without assuming it's a timing issue.`

Expect a prompt you can reuse, with a way to check success and a brief explanation of what changed. The agent does not execute the prompt.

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

### Create verification skill: How can agents check their work here?

- `/create-verification-skill`
- `/create-verification-skill Focus on the payments API. Retries must never charge a customer twice. Use the local test database only.`

Run it once per repository. Expect a `verify` skill that agents can use on their own, evidence that it catches a deliberate fault and a list of what it can't check.

### Learn: What should change next time?

- `/learn I had to explain our date format twice today. Where should that live?`
- `/learn Did any of our instructions make this task harder? What could we remove?`

Expect short lists of what to change, what to save for later and what to drop. The agent waits for approval before changing files, creating issues or saving a preference.

### Correct: How do we stop repeating this?

- `/correct`
- `/correct I keep fixing the same validation bug. Look through the last 30 pull requests.`
- `/correct Review only. What keeps going wrong in this repo?`

Expect up to three fixes, each with its evidence and a check shown to fail on a real past mistake. Only mistakes that happened at least twice count.
