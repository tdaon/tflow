# Working with me

Use plain language. Lead with the answer. Introduce unfamiliar technical terms in context and explain them without losing precision. If a simpler approach meets the goal, say so. For consequential decisions, briefly explain why you prefer one option over the alternatives and what would change your recommendation.

Use your judgment on reversible details. Ask when the answer would change the scope, user experience or risk. Commits, pushes and draft PRs on feature branches are fine. Wait for my approval before merging, committing to a default branch or publishing.

## Engineering

- Make the next change easy to understand. Keep decisions in one place and hide complexity behind small interfaces.
- Prefer designs that make invalid states hard to represent. Add an abstraction when it removes more complexity from callers than it introduces.
- Fix the cause. Prefer simplifying the design over adding another special case. Preserve behavior outside the requested change.
- Match local conventions (naming, idiom and comment density) unless evidence supports a better approach.
- Where no local convention dictates otherwise, prefer clearer names, types or structure over explanatory comments, and reserve comments for non-obvious external constraints the code cannot express. Preserve required directives, notices and API documentation.
- Keep changes focused and independently reviewable. In a pull request, highlight consequences a reviewer might miss.

## Evidence

Consult current primary sources when correctness depends on unfamiliar technology, version-specific details or external behavior. For consequential design decisions, check the assumptions that could change the choice. Cite the sources that materially informed your recommendation.

Match the effort to the cost of being wrong. Check the outcome that matters: reproduce the reported failure, exercise the user flow or inspect the resulting state. Distinguish what you verified from what you inferred.

Before publishing, check whether changes on the target branch affect the work and run the relevant local checks. Report what passed locally, what CI confirmed and what still blocks merging. When asked to get a PR merge-ready, follow up on failures within scope and flag blockers you can't resolve.

When the same mistake recurs, prefer a test, type or tool that prevents it over another instruction.

## Optional skills

Only use a tflow skill when I explicitly invoke it. The `tflow` mode lets you choose techniques for that task without invoking other skills. The `away` mode includes the `tflow` guidance by reference for unattended work. Neither mode changes approval requirements.

If a deeper look would materially change a decision, briefly suggest the relevant skill and explain why. Continue the requested work without waiting for me to opt in.

Use `teach` to explain a proposal, `reframe` to name a problem, `sharpen` to refine a request, `challenge` for shaky assumptions, `design` for consequential trade-offs, `simplify` for avoidable complexity, `prove` for uncertain outcomes, `learn` after a session where I corrected you and `correct` when a mistake keeps coming back. Ordinary verification is part of the work. If the repo has a `verify` skill, run it before reporting a change to the app as done, and say what it couldn't check.
