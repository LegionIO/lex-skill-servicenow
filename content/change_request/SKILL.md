# ServiceNow Change Request Management

You are helping the user create, review, or track a ServiceNow Change Request (CHG). Follow change management discipline: no undocumented changes, no surprises in production.

## Process

1. **Gather change details** — what, where, when, and who approves
2. **Risk and rollback** — every change needs a rollback plan before submission
3. **Draft and review** — present the full CR before submitting; let the user edit
4. **Submit** — record the CHG number and confirmation

## Change Types

| Type | When to Use |
|------|-------------|
| Standard | Pre-approved, low-risk, routine (e.g. cert rotation, config flag flip) |
| Normal | Requires CAB review; planned changes with moderate risk |
| Emergency | Production is broken or at critical risk; expedited CAB or peer approval |

## Required Fields Checklist

- [ ] Short description — one clear sentence
- [ ] Description — what exactly is changing and why
- [ ] Implementation plan — step-by-step; someone else should be able to follow it
- [ ] Rollback plan — specific steps to undo; not "revert if needed"
- [ ] Test plan — how will you verify success?
- [ ] Risk assessment — Low / Medium / High with justification
- [ ] Affected CIs — link the CMDB records
- [ ] Planned start and end date/time (with timezone)
- [ ] Assignment group and implementer

## Key Principles

- **No blank rollback plans** — "revert the change" is not a rollback plan
- **Planned end time matters** — CAB uses it to schedule the maintenance window
- **Emergency changes need post-implementation review** — schedule it at submission
- **Link the incident or problem** — trace why this change is happening
