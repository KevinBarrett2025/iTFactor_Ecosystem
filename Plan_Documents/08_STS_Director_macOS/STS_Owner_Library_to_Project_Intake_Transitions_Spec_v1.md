# STS Owner Library to Project Intake Transitions Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the end-to-end interaction flow from `Owner Library`
discovery through inbox transfer state into project creation, project
assignment, and adopted Mac work inside `STSDirector`.

It answers:

1. How owner-library candidates should move into inbox work
2. How inbox state should hand off into `Ready for Project`
3. How create-project versus add-to-existing-project decisions should work
4. How project adoption should differ from `keep indexed only` or dismissed
   states
5. How batch pulls and mixed candidate sets should behave without losing per-item
   truth
6. How the Mac app can make intake feel calm and deterministic instead of like a
   hidden import pipeline

This is the interaction contract for owner intake transitions.
It is not a transfer-engine or persistence implementation file.

## 2. Core Decision

Recommendation:

- Treat owner intake as one explicit cross-surface transition model:
  - `Owner Library` for discovery
  - `Inbox` for transfer and exceptions
  - `Ready for Project` for organization
  - `Projects` for adopted work
- Keep each step honest about what is known and what is not yet done.
- Require explicit project assignment before pulled media becomes active project
  work.
- Let create-project and add-to-existing-project remain the two primary adoption
  routes.
- Keep per-item truth visible even when pulls happen in batches.
- Preserve deterministic landing classes so owner pull becomes managed project
  source only after successful materialization and explicit project assignment.

This is the correct Apple-grade foundation:

- discovery stays lightweight
- transfer stays honest
- project adoption stays deliberate
- the Mac app feels intentional instead of procedural

## 3. Why This Matters

Without a full transition model, intake will fragment across several partial
surfaces:

- the browser suggests project actions without clarifying transfer state
- the inbox completes transfer but leaves project meaning ambiguous
- project creation appears disconnected from what was just pulled
- batch pulls hide item-specific blockers

That failure mode creates:

- ambiguous “already in Director” states
- media that feels half-imported
- weak project-creation timing
- user confusion about when a take is truly usable

The right model is:

- one end-to-end intake story
- clear transition points
- honest partial states
- stable next actions at every stage

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Owner_Library_Browser_and_Inbox_Spec_v1.md`
- `03_Media_Library/STS_Inbox_Transfer_State_Machine_v1.md`
- `03_Media_Library/STS_Owner_to_Director_Media_Pull_Model_v1.md`
- `03_Media_Library/STS_Project_Ingest_Defaults_and_Promotion_Rules_v1.md`
- `08_STS_Director_macOS/STS_Home_and_Project_Browser_Interaction_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Browser_and_Workspace_Status_Model_v1.md`
- `08_STS_Director_macOS/STS_Project_Template_and_Derived_Artifact_Spec_v1.md`

It turns those laws into one user-visible flow:

- how a candidate enters inbox state
- how materialization becomes project-ready truth
- how adoption creates or enriches a project
- how exceptions and non-adoption choices leave the system clean

## 5. Foundational Vocabulary

## 5.1 Candidate

An owner-library item that is discoverable but not yet accepted into transfer
work.

## 5.2 Intake transition

A user-visible step that moves an item from one cross-surface meaning to
another.

## 5.3 Ready for Project

An inbox state where materialization succeeded and the item can now be organized
into project work safely.

## 5.4 Project assignment

The explicit choice to place a project-ready item into a new or existing
project.

## 5.5 Adopted item

A previously project-ready item that has been assigned into a project and is now
resolved from intake.

## 5.6 Indexed only

A state where the owner intentionally keeps the item discoverable in the browser
without pulling it into current Mac work.

## 6. Product Laws

## Law 1: Discovery, transfer, and project adoption are separate meanings

Seeing an item, pulling an item, and assigning an item into a project are three
different steps and should remain visible as such.

## Law 2: Project-ready is not yet adopted

An item may be fully materialized and still await project organization.

## Law 3: Owner pull defaults toward real project source only after success

Owner media pulled for project use should land as managed project source once
materialized and assigned, not before.

## Law 4: Every intake item needs one canonical next action

At each meaningful state, the user should know whether the next step is pull,
wait, retry, assign, dismiss, or keep indexed only.

## Law 5: Batch convenience must not hide item truth

Grouped pulls may share a workflow, but each item still needs its own readiness,
failure, and adoption state.

## Law 6: Project creation should emerge naturally from ready media

The app should help the user form a project at the point where media is truly
ready, not force early project choices before transfer truth exists.

## Law 7: Dismiss and keep-indexed-only must leave project truth untouched

Closing intake work must never silently delete source or imply project adoption.

## Law 8: Intake should reduce ambiguity, not create a second project browser

The inbox organizes transitions into projects; it should not become the long-term
home of adopted work.

## 7. End-to-End Transition Model

The first serious intake flow should use these major stages:

1. `Candidate in Owner Library`
2. `Accepted into Inbox`
3. `Transfer Active or Blocked`
4. `Ready for Project`
5. `Assigned to Project`
6. `Adopted and Resolved`

Valid side exits:

- `Keep Indexed Only`
- `Dismissed`
- `Canceled`
- `Failed and Retry Pending`

## 8. Stage 1: Candidate in Owner Library

In `Owner Library`, the user should see:

- what exists
- what is already in Director
- what has related inbox activity
- what is eligible to pull

Recommended actions from this stage:

- `Request Pull`
- `Add to Pull Queue`
- `Mark for Later`
- `Reveal Inbox State`
- `Create Project from Selection` only as a guided shortcut that still goes
  through transfer truth

Important rule:

- project creation from the browser should not bypass inbox transfer and
  materialization rules

## 9. Stage 2: Accepted into Inbox

Once the owner requests pull, the candidate becomes an inbox transfer item.

Recommended visible truths:

- accepted intent
- queue or preparation state
- whether this is a single item or batch member
- current next action

Recommended first user states:

- `Queued`
- `Preparing`
- `Waiting for Source`
- `Transferring`
- `Validating`
- `Materializing`

Important rule:

- while transfer is in progress, project assignment should not imply readiness

## 10. Stage 3: Transfer Active or Blocked

The inbox should own all active transfer and exception states.

Recommended behavior:

- active items remain in `In Transfer`
- blocked items move into `Needs Attention`
- retries and cancellations remain inbox actions
- the browser may show related inbox activity, but the inbox remains the
  authoritative workflow surface

Important rule:

- the owner should not need to infer failure from the absence of progress

## 11. Stage 4: Ready for Project

`Ready for Project` is the key transition seam between intake and project work.

Use this state when:

- transfer succeeded
- validation succeeded
- materialization succeeded
- the item is safe to assign

The surface should help the user answer:

- should this create a new project
- should this join an existing project
- should this wait briefly unassigned

Recommended row contents:

- item identity
- source summary
- project-readiness chip
- suggested project relationship later
- primary assignment action

Recommended default actions:

- `Create Project`
- `Add to Existing Project`
- `Keep Unassigned for Now`
- `Reveal Source Details`

## 12. Stage 5: Create Project

Create-project flow should feel like an organizational continuation of intake,
not a context reset.

Recommended flow:

1. user selects one or more project-ready items
2. user chooses `Create Project`
3. app chooses project type and template
4. created project receives the items as `projectManagedSource`
5. intake items resolve as adopted

Recommended defaults:

- prefill project title from session or selection context when helpful
- suggest project type from media class and source context
- keep template choice explicit but lightweight

Important rules:

- project creation should not occur before the media is project-ready
- new projects created from batch intake should still preserve per-item lineage

## 13. Stage 6: Add to Existing Project

Existing-project assignment should be equally first-class.

Recommended flow:

1. user selects one or more project-ready items
2. user chooses `Add to Existing Project`
3. app filters to compatible project types
4. user confirms destination
5. items resolve as adopted into that project

Recommended compatibility cues:

- project type fit
- existing related session or role
- project status if blocked or archived

Important rule:

- the chooser should protect against confusing assignment into archived or
  incompatible projects without becoming overbearing

## 14. Keep Indexed Only and Deferred Work

Not every candidate should become project work immediately.

Recommended rules:

- `Keep Indexed Only` remains available before transfer begins
- `Keep Unassigned for Now` remains available after project-ready state
- deferred project-ready items should remain discoverable in a dedicated inbox
  bucket until adopted or dismissed

Important distinction:

- `Keep Indexed Only` means no pull
- `Keep Unassigned for Now` means pull succeeded, but organization is deferred

## 15. Dismissal and Resolution

Resolved intake items should leave default inbox work surfaces once their job is
done.

Recommended resolved outcomes:

- `Adopted`
- `Kept Indexed Only`
- `Dismissed`
- `Canceled`

Recommended rules:

- adopted items should now be reached through `Projects`
- dismissed items should remain available through history or diagnostics when
  justified
- dismissal must not remove already materialized managed assets

## 16. Batch Pull Behavior

Batch pulls should accelerate owner workflows without flattening item meaning.

Recommended rules:

- batch items may share queue and progress context
- each item still resolves independently into project-ready, failed, or adopted
- create-project may operate on selected batch items as a set
- mixed-outcome batches should show partial success honestly

Examples:

- one session batch creates one new project
- a multi-session batch resolves into several existing projects later
- some items fail while others reach project-ready

## 17. Home and Project Browser Integration

Once intake becomes meaningful, Home and Projects should reflect it without
duplicating the inbox.

Recommended behaviors:

- Home may show `Ready for Project` and `Needs Attention` summaries
- Project Browser should only show adopted work, not project-ready inbox items
- newly created projects from intake should appear immediately in recent or
  active sections

Important rule:

- Home may link into intake, but it should not become the primary intake
  workflow surface

## 18. Inspector and Detail Behavior

The inspector should help at each stage without replacing the primary action
model.

Recommended inspector emphasis by stage:

- candidate: metadata, pull eligibility, adoption status
- active transfer: progress, reason, next action
- project-ready: source summary, lineage, project assignment choices
- adopted: reveal destination project and resolved state

Important rule:

- the inspector should explain why the current next action exists

## 19. Empty and Sparse States

These transitions should still feel deliberate when quiet.

Recommended states:

- `No items waiting to pull`
- `No transfers in progress`
- `No items ready for project`
- `Pulled media will appear here when it is safe to organize`

## 20. Phase Delivery

## Phase 1

- freeze the transition stages from candidate to adopted
- freeze `Ready for Project` as a distinct pre-adoption seam
- freeze create-project and add-to-existing-project as the primary adoption
  choices

## Phase 2

- add better suggested project matching
- add stronger batch grouping and template suggestions
- add better deferred organization tools

## Phase 3

- add smarter automation and recommendation flows later
- add richer project-compatibility reasoning later
- add multi-project batch assignment depth later

## 21. Final Recommendation

Lock this now:

- owner intake is one explicit cross-surface transition model
- `Owner Library` discovers
- `Inbox` transfers and handles exceptions
- `Ready for Project` is the pre-adoption seam
- adoption means create new project or add to existing project
- adopted items leave intake and become project truth

If `STSDirector` gets this right now, the Mac intake path can feel calm,
trustworthy, and project-first instead of like a brittle import wizard.

## 22. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Project_Creation_Entry_and_Template_Selection_Spec_v1.md`

Reason:

- intake transitions are now defined through adoption, so the next unresolved
  seam is the project-creation entry experience itself: how template choice,
  project type suggestion, naming, and first-workspace landing should behave
  when projects are created from Home, intake, or other entry points

End of document.
