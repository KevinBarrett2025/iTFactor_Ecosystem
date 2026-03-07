# STS Project Browser and Workspace Status Model

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the shared status grammar for `STSDirector` across Home,
Project Browser, Edit, Voice Over, Live, Export/Archive Center, and System
surfaces.

It answers:

1. Which top-level status families should exist across Mac workspaces
2. How project rows, workspace chrome, badges, and summary chips should align
3. How mode-specific statuses should inherit from shared product meaning
4. How readiness, activity, degradation, and blockage should differ
5. How users should move between list-level status and workspace-level detail
6. How future richer diagnostics can grow without redefining core status terms

This is the cross-surface status-language spec.
It is not a visual design comp.

## 2. Core Decision

Recommendation:

- Use one shared status grammar across `STSDirector` instead of allowing each
  mode to invent its own badge language.
- Separate four top-level ideas clearly:
  - readiness
  - activity
  - attention
  - blockage
- Keep list rows and workspace chrome concise, while inspectors, diagnostics
  panels, and centers provide the deeper explanation.
- Allow mode-specific detail, but require it to map back to shared user-facing
  meanings like `Ready`, `In Progress`, `Needs Attention`, and `Blocked`.
- Prefer explicit text chips and grouped status clusters over icon-only or
  color-only semantics.

This is the correct Apple-grade foundation:

- the app feels coherent across modes
- users do not relearn status every time they switch surfaces
- deeper diagnostics can extend the model instead of replacing it

## 3. Why This Matters

Without a shared status model, the Mac app will become semantically fragmented:

- Project Browser says `Needs Attention`
- Voice Over says `Warning`
- Live says `Degraded`
- Export Center says `Queued` or `Failed`
- Archive Center says `Incomplete`

Users then have to learn multiple dialects for the same product truth.

The right model is:

- one shared top-level language
- local mode-specific detail underneath
- consistent severity ordering
- explicit transition between summary and explanation

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Director_Functional_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Diagnostics_and_Health_Surface_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Missing_Media_and_Repair_Policy_v1.md`
- `08_STS_Director_macOS/STS_Remote_Coach_Console_Interaction_Spec_v1.md`
- `08_STS_Director_macOS/STS_Voice_Over_Mode_Functional_Spec_v1.md`
- `08_STS_Director_macOS/STS_Owner_Library_Browser_and_Inbox_Spec_v1.md`
- `08_STS_Director_macOS/STS_Delivery_Export_History_and_External_Handoff_Policy_v1.md`

It turns those workflow and diagnostics rules into one shared status language:

- what the list row says
- what the workspace chrome says
- which badges cluster together
- when a state becomes attention or blockage

## 5. Product Laws

## Law 1: Shared meaning outranks local wording drift

If two spaces describe the same seriousness, they should use the same shared
status family.

## Law 2: Status is summary, diagnostics are explanation

Status surfaces should orient the user quickly, not attempt to explain every
cause inline.

## Law 3: Severity order must stay stable

Users should always be able to infer that `Blocked` outranks `Needs Attention`,
which outranks `In Progress`, which outranks `Ready`.

## Law 4: Activity and health are different dimensions

`Recording`, `Exporting`, or `Restoring` describe active work.
`Needs Attention` and `Blocked` describe health consequence.

## Law 5: Mode-specific terms must map back to shared terms

`Recording`, `Connecting`, or `Regenerating` may appear locally, but their
surrounding chrome must still reveal whether the workspace is healthy,
degraded, or blocked.

## Law 6: Text is mandatory

Status may use color and icon support, but not without explicit text.

## Law 7: Rows and workspaces should not over-speak

List rows summarize.
Workspace chrome summarizes slightly more.
Deep detail belongs in inspectors and diagnostics panels.

## Law 8: Status history should not be implied from current badges alone

If history matters, the user should reach a dedicated history or diagnostics
surface instead of interpreting transient badges as full audit truth.

## 6. Shared Status Dimensions

The first serious product foundation should use two primary dimensions:

1. workflow activity
2. health severity

## 6.1 Workflow activity dimension

Recommended shared values:

- `idle`
- `inProgress`
- `paused`
- `completed`

Mode-specific variants may include:

- `recording`
- `connecting`
- `exporting`
- `restoring`
- `regenerating`

Important rule:

- mode-specific variants should still map to one shared activity concept

## 6.2 Health severity dimension

Recommended shared values:

- `ready`
- `needsAttention`
- `blocked`

Important rule:

- `needsAttention` may coexist with active work
- `blocked` means the named workflow cannot continue safely

## 7. Shared User-Facing Labels

The Mac app should standardize the top-level labels users see most often.

Recommended primary labels:

- `Ready`
- `In Progress`
- `Paused`
- `Needs Attention`
- `Blocked`
- `Completed` where historical or queue surfaces need it

Recommended supporting local labels:

- `Recording`
- `Connecting`
- `Exporting`
- `Restoring`
- `Regenerating`

Rule:

- local labels describe what is happening
- primary labels describe the shared product meaning

## 8. Status Families by Surface Type

Different surfaces need different density, not different truth.

## 8.1 Browser rows

Use:

- one primary status chip
- at most one supporting chip where useful

Examples:

- `Ready`
- `Needs Attention`
- `Blocked`
- `In Progress` plus `Exporting`

## 8.2 Workspace chrome

Use:

- primary health badge
- activity label if active work is ongoing
- one or more compact mode-specific badges where critical

Examples:

- `Needs Attention` plus `Recording`
- `Blocked` plus `No Input`
- `Ready` plus `Live`

## 8.3 Center rows

Use:

- activity first for queue-like workflows
- health badge second if degraded or blocked

Examples:

- `Exporting`
- `Completed`
- `Needs Attention` plus `Bytes Missing`
- `Blocked` plus `Archive Validation Failed`

## 8.4 Inspector summaries

Use:

- explicit typed state text
- consequence
- next action

This is where status can be slightly richer without becoming diagnostics sludge.

## 9. Project Browser Row Model

Project Browser rows should remain fast to scan.

Recommended row structure:

- project title
- project type
- recency or activity metadata
- primary status chip
- optional supporting chip

Recommended examples:

- `Ready`
- `In Progress`
- `Needs Attention`
- `Blocked`

Optional supporting chips:

- `Exporting`
- `Restoring`
- `Recording` for Voice Over project session later

Do not:

- show more than two chips in the row by default
- embed full issue explanations in row chrome

## 10. Home Cards and Pinned Items

Home cards can be slightly more expressive than rows.

Recommended card status structure:

- primary status chip
- optional one-line summary
- optional action hint

Examples:

- `Needs Attention`
  `Archive restored with omissions`
- `In Progress`
  `2 exports still running`
- `Blocked`
  `Source media required before export`

## 11. Edit Workspace Status Model

The Edit workspace should center the project and sequence state.

Recommended chrome:

- primary project health chip
- activity chip when rendering or exporting
- current selection or sequence context elsewhere in the top bar

Examples:

- `Ready`
- `In Progress` plus `Exporting`
- `Needs Attention` plus `Preview Drift`
- `Blocked` plus `Source Missing`

Important rule:

- export or render activity must not erase the project’s health meaning

## 12. Voice Over Workspace Status Model

Voice Over mode needs stronger live operational status.

Recommended top-bar cluster:

- primary health chip
- transport/activity chip
- one technical chip when needed

Examples:

- `Ready` plus `Idle`
- `In Progress` plus `Recording`
- `Needs Attention` plus `Echo Risk`
- `Blocked` plus `No Input`

Take-level or cue-level markers may add more context, but the top cluster should
remain concise.

## 13. Live Workspace Status Model

The live coach console should map its badges to the same shared meanings.

Recommended top-bar cluster:

- primary health chip
- connection or activity chip
- recording state chip

Examples:

- `Ready` plus `Live`
- `In Progress` plus `Recording`
- `Needs Attention` plus `Connection Degraded`
- `Blocked` plus `Revoked`

Important rule:

- session-state badges should explain the degraded condition clearly

## 14. Export and Archive Center Status Model

These centers are queue-heavy and history-aware, so activity needs stronger
weight there.

Recommended export row examples:

- `In Progress` plus `Exporting`
- `Completed`
- `Needs Attention` plus `Bytes Missing`
- `Blocked` plus `Export Failed`

Recommended archive row examples:

- `Completed`
- `Needs Attention` plus `Restored Degraded`
- `Blocked` plus `Validation Failed`
- `In Progress` plus `Restoring`

## 15. System and Admin Space Status Model

System and future admin views may carry richer environment truth, but they
should still use the same top-level severity language.

Examples:

- `Ready`
- `Needs Attention`
- `Blocked`

Supporting detail may include:

- environment health
- override status
- connectivity state

Important rule:

- admin depth should not introduce a different severity ladder

## 16. State Transition Rules

Status changes should feel stable and trustworthy.

Recommended rules:

- primary status changes only when user-meaningful consequence changes
- transient background work may update the supporting chip without constantly
  reclassifying the whole workspace
- completion should persist long enough to be noticed in queue surfaces
- `needsAttention` should persist until the issue resolves or is explicitly
  acknowledged where product rules allow

Do not:

- thrash between `Ready` and `Needs Attention` on noisy transient signals
- show `Completed` as the main status for ordinary active project rows

## 17. Badge and Chip Composition Rules

The status model should stay compact.

Recommended limits:

- list rows: one primary chip, one supporting chip max
- workspace top bar: one primary chip, up to two compact supporting chips
- issue panels: richer typed rows allowed

Primary chip should represent:

- health or overall state

Supporting chips should represent:

- activity
- one critical local condition

## 18. Copy Style Rules

Status text should be short, factual, and scannable.

Preferred style:

- one to three words per chip
- title case
- consequence words over technical jargon

Examples:

- `Ready`
- `Needs Attention`
- `Bytes Missing`
- `No Input`
- `Connection Degraded`

Avoid:

- verbose sentence chips
- engineering abbreviations
- ambiguous euphemisms like `Odd State`

## 19. Accessibility Requirements

The shared status model must remain usable with assistive tech.

Required rules:

- color never stands alone
- severity order remains consistent everywhere
- chip text is screen-reader friendly
- keyboard navigation reaches status-triggered summaries
- supporting chips do not obscure the primary chip’s meaning

## 20. Future Seams

This model should leave room for:

- richer status filters
- customizable browser columns later
- aggregate health center later
- environment-wide status rollups later

Do not build those now.
Do build the status grammar so they fit later.

## 21. Phased Delivery

## Phase 1

- freeze shared top-level labels
- freeze health versus activity separation
- freeze row and workspace chip density rules
- freeze center-specific status posture

## Phase 2

- add richer filters and grouping
- add stronger status summaries in Home and Project Browser
- add more refined mode-specific supporting chips

## Phase 3

- add aggregate health center later
- add power-user status customization later
- add broader system rollups later

## 22. Final Recommendation

Lock this now:

- `STSDirector` uses one shared status grammar across browser rows, workspace
  chrome, and queue centers
- readiness, activity, attention, and blockage stay distinct
- mode-specific labels extend shared meaning instead of replacing it
- rows stay compact, workspaces stay clear, and details stay contextual
- future diagnostics depth must preserve this same status language

If STS gets this boundary right now, the Mac app can feel coherent and premium
across Home, Project Browser, Edit, Voice Over, Live, and System spaces instead
of reading like several unrelated products glued together.

## 23. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Export_and_Archive_Center_Interaction_Spec_v1.md`

Reason:

- the shared status language is now locked, so the next unresolved seam is the
  actual interaction contract for the cross-project Export and Archive Center:
  queue model, filters, row actions, reveal behavior, and handoff into repair
  or restore flows

End of document.
