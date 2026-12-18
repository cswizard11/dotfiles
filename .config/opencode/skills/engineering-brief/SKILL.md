---
name: Engineering Brief
description: Orchestrator workflow for consolidating a design, maintaining a living engineering brief as decisions change, or preparing a handoff for substantial implementation.
---

# Engineering brief

Preserve the value of the discussion without reproducing it. A competent
teammate who wasn't there should understand the problem, the agreed design,
and the constraints well enough to implement it without retracing the
conversation.

Design with the whole system in mind. Implement in small, independently
reviewable increments. The brief describes the whole design, not an assignment
or authorization to implement it.

## Ownership and storage

The orchestrator alone maintains the brief. Workers may read it, identify
discrepancies, and propose changes. If you're a worker, report findings to
the orchestrator rather than editing the brief or coordinating other agents.

- Keep small, self-contained handoffs conversational when persistence adds
  little value. For substantial or ongoing work, use a Markdown file under
  `.engineering/` at the project root unless the user specifies otherwise.
- Look for an existing relevant brief first. Use `.engineering/brief.md`
  for a single design or `.engineering/briefs/<topic>.md` for multiple
  designs. Reuse existing paths; don't reorganize unrelated material or
  overwrite another document. Create directories only as needed.
- In Git repositories, keep `.engineering/` local. From the repository root,
  check for tracked content with `git ls-files -- .engineering/` and check
  the intended file with `git check-ignore -v -- <path>`. If tracked content
  or conflicting rules prevent local-only storage, resolve that with the
  user before writing. Never untrack files or edit shared `.gitignore` rules.
- If needed, append `/.engineering/` on its own line to the local exclude
  file resolved by `git rev-parse --git-path info/exclude`. Preserve existing
  entries, avoid duplicates, and verify the intended path is ignored before
  writing. Outside Git, skip exclusion. Tell the user where the brief lives.

## Capture intent

Read the current brief, if any, and reconcile it with the conversation,
relevant research, and established project constraints. Distinguish approved
decisions from suggestions, exploratory ideas, and open questions. Ask only
when an ambiguity materially affects the design or the requested handoff.

Be prescriptive where intent is established and flexible elsewhere. Decide
what to retain by its continuing value, not its level of technical detail.
Would a new teammate make a materially different decision without it?

- Preserve deliberate boundaries, conventions, dependencies, and constraints
  that future implementations or reviews need to respect. Explain why when
  the reason isn't apparent. Record significant rejected alternatives when
  doing so prevents reopening settled decisions.
- Distinguish designing to accommodate a foreseeable change from implementing
  that change. Preserve intentional architectural boundaries and their
  rationale without expanding the current scope to include hypothetical
  future requirements.
- Keep temporary directions such as “only define the builder inputs today”
  in the assignment. Leave routine choices evident from the code out of
  the brief unless they establish a lasting pattern.

## Organize around the system

Use the sections that help a reader understand this design. Combine related
material and omit empty headings. Scale detail to the work, not the length
of the conversation.

- **Objective:** What problem are we solving, for whom, and why?
- **Requirements and scope:** Required outcomes, constraints, and explicit
  exclusions. Include operating assumptions that affect correctness or review.
- **Architecture and areas of work:** Describe logical components, their
  responsibilities, interfaces, and relationships. Use a small diagram when
  it makes a boundary or flow clearer. Capture real dependencies without
  implying an execution order.
- **Decisions and rationale:** Place these near the affected component or
  together when they span the design. Don't repeat the architecture.
- **Relevant research:** Preserve findings that affect implementation,
  including limitations and specific references where useful. Link to
  supporting reports rather than copying them.
- **Acceptance criteria:** Describe observable outcomes that demonstrate
  the original problem is solved. Add component-level criteria only when
  they clarify what success means.
- **Outstanding decisions:** Identify unresolved tradeoffs and what depends
  on them. Distinguish decisions needed now from those that can wait.

For larger designs, give each substantial area its own descriptive heading.
Don't impose numbered phases, mandatory subdivisions, or a task sequence.
Tooling and validation can evolve alongside the components they support.

## Maintain the current design

- Update an established brief as decisions are made, constraints are
  verified, or accepted corrections establish lasting patterns. Routine
  maintenance doesn't require separate approval. Preserve user edits.
- Replace obsolete guidance rather than accumulating a conversation log.
  Refine individual areas as understanding grows. Leave unexplored areas
  high-level rather than inventing details for symmetry.
- If findings invalidate an assumption, flag the conflict and its impact.
  Don't silently substitute a new design. Bring consequential changes to
  the user and incorporate the resulting decision.
- Track progress in component headings, not a separate checklist. Leave
  untouched areas unmarked. Use short markers such as `— In progress`,
  `— Awaiting review`, and `— Complete` when helpful. Mark an area complete
  only when the user has accepted the work covering it. Acceptance of one
  increment doesn't complete a larger area. No separate bookkeeping command
  or commit is required.

## Handoff

When implementation is authorized, give the implementer and reviewer the
same current brief or relevant sections, including shared constraints and
rationale. Separately state the authorized increment, any specific directions
from the discussion, what's excluded, and how to evaluate the result.

The user can choose part of an area or combine work across areas. If the
scope is materially unclear, clarify it rather than assuming the entire
brief is authorized. Future work isn't a defect in the current increment
unless its absence breaks a current requirement. Completing an assignment
doesn't authorize starting another.
