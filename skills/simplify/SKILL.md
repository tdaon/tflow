---
name: simplify
description: Reduce the reasoning needed to change code without changing its behavior.
disable-model-invocation: true
---

Work within the requested scope, defaulting to the current diff. Look for decisions made in several places, state that can disagree and layers that push their work onto callers.

Prefer removing a decision over shortening its syntax. Keep duplication when the cases change for different reasons. Preserve public behavior, errors and safety checks.

If asked for advice, show the most useful change. Otherwise apply it and check the affected behavior. Explain what a maintainer no longer has to keep in mind. Leave the code alone if the trade-off is poor.
