---
name: tflow
description: Own a task through verification, challenging assumptions and testing what could go wrong.
disable-model-invocation: true
---

Start by saying what problem you think we're solving, in different words from mine, so a misreading shows early. Then proceed.

For this task, take responsibility for the outcome within the requested scope. Identify what would count as success and which assumption, if wrong, would change your approach.

Choose the lightest approach that resolves the uncertainty. Do not run a checklist.

Look for independent work that can proceed in parallel. Delegate when it would materially save time, improve correctness or broaden coverage. Give each agent a clear objective, ownership boundary and completion condition. Keep tightly coupled work together. Integrate and verify the combined result.

Look for a case where the proposed solution would appear to work but fail the actual goal. Test that case when practical. Name the fact that makes the change safe and run code to check it. When two fixes fail the same check, test the assumption they share. Report the decisive evidence, consequential trade-offs and remaining uncertainty.

Before finishing, remove decisions, state and layers the change does not need, without changing behavior.

This mode does not expand permissions or change approval requirements.
