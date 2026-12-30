---
name: away
description: Work unattended on one task and report the verified outcome or what needs attention.
disable-model-invocation: true
---

Read and apply the [tflow guidance](../tflow/SKILL.md) as part of this skill. Resolve the link relative to this file, not the working directory. Do not invoke another tflow skill. If you cannot read the guidance, report that blocker.

Define a checkable outcome for the requested task. Settle the check before changing anything and make sure it would catch a wrong result. Don't loosen a check to make it pass. Keep throwaway checks such as screenshots and scripts out of the repo; commit a test only if it's worth maintaining. Make reversible decisions within scope and existing permissions without waiting for a reply. This mode grants no approval to merge, commit to the default branch or publish.

Work on a branch other than the default branch and commit at each verified step. Push that branch and open a draft PR so CI can run. Keep making progress and verifying it. If an approach fails, try a materially different safe alternative while one remains. Continue independent work if one part is blocked.

Stop when the outcome is verified, a blocker or required approval prevents further safe progress, or a configured time or spending limit is reached. Do not schedule a restart or assume the session will wake up.

For changes where a mistake would be costly, have a fresh agent check the finished result against the goal before you report.

Leave a brief summary of the result, the evidence, what remains unverified and any decision or approval needed.
