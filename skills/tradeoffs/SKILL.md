---
name: tradeoffs
description: Compare design choices through real callers, constraints and failure modes.
disable-model-invocation: true
---

Trace a representative use case through the current system. Identify which decisions callers have to make, who owns the state and what must remain true when something fails.

Show how the proposed boundary changes that use case. A small before-and-after example is often clearer than a component diagram. Compare viable alternatives on the trade-off that matters here, including the cost of migration.

Recommend the smallest design that meets today's requirements. Explain which complexity it removes and which it moves elsewhere. Leave implementation for an explicit request.
