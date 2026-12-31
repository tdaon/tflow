---
name: eval
description: Test whether a change to a skill or instruction improves what agents actually do.
disable-model-invocation: true
---

Compare the current text with the proposed one. To test whether something earns its place, compare with and without it.

Before running anything, choose a realistic task and write down what would make you keep the change.

Run each version with fresh agents in separate clean copies, more than once. A clean repo copy is not enough, because personal instructions and skills still load from the home folder. Give each run its own home and agent config folders (`HOME`, `CLAUDE_CONFIG_DIR`, `CODEX_HOME`, `COPILOT_HOME`) holding only the version under test. Agents cannot invoke explicit-only skills, so put the text of the skill under test in the prompt. Give them the request a user would type. Nothing they can read should reveal that this is a test or what it measures. If you can't use separate home folders, continue only if neither version is installed where the agents load from, and say so in the result. If you can't isolate the versions at all, say so and stop.

Run the shorter version first, or no instruction when testing whether one earns its place. If it passes every realistic task, the extra text is not needed, so stop. Never make a task harder just to find a gain.

Run objective checks first. For judgment calls, have a fresh agent grade the outputs without knowing which version produced them.

Read the outputs yourself. Report the results, the variation between runs and whether to keep, trim or reject the change. Call differences within that variation inconclusive. Leave the files under test unchanged.
