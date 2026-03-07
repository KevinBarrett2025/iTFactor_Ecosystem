# STS Project Detail Inspector Grammar

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the shared grammar for right-side detail inspectors across
`STSDirector` project, asset, export, archive, Live, and Voice Over surfaces.

It answers:

1. What the inspector is for in the Mac app
2. Which information and controls belong in the inspector versus elsewhere
3. What section order and density should remain consistent across modes
4. How inspectors should balance summary, provenance, controls, diagnostics, and
   actions
5. How blocking issues, contextual issues, and advanced settings should be
   presented
6. How the inspector can scale across many work modes without becoming a junk
   drawer

This is the interaction grammar for shared inspectors.
It is not a visual component library.

## 2. Core Decision

Recommendation:

- Treat the inspector as the Mac app’s contextual meaning-and-action rail.
- Use one shared section grammar across inspector-capable surfaces, even when
  the exact content differs by mode.
- Keep the top of the inspector focused on identity and state, the middle on
  context and settings, and the bottom on actions and secondary diagnostics.
- Surface urgent blockers in workspace chrome or contextual banners first, then
  let the inspector explain and guide repair.
- Keep inspectors dense enough for expert use, but structured enough that the
  user always knows where to look for summary, provenance, controls, health, and
  actions.

This is the correct Apple-grade foundation:

- complexity has a home
- users can scan predictably
- mode-specific detail fits one shared shell
- diagnostics and action do not sprawl across random popovers

## 3. Why This Matters

Without a shared inspector grammar, `STSDirector` will accumulate five
different sidebars:

- browser detail panel
- editor sidebar
- Voice Over technical pane
- export/archive inspector
- diagnostics drawer

That failure mode looks like:

- summary changes location from mode to mode
- actions appear above metadata in one place and below it in another
- provenance is sometimes visible and sometimes hidden behind popovers
- the inspector becomes a dumping ground for anything that did not fit elsewhere
- users cannot build Mac-native muscle memory

The right model is:

- one inspector role
- stable section order
- mode-specific content within shared rules

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Director_Functional_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Diagnostics_and_Health_Surface_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Browser_and_Workspace_Status_Model_v1.md`
- `08_STS_Director_macOS/STS_Editor_Timeline_and_Tooling_Spec_v1.md`
- `08_STS_Director_macOS/STS_Voice_Over_Mode_Functional_Spec_v1.md`
- `08_STS_Director_macOS/STS_Export_and_Archive_Center_Interaction_Spec_v1.md`
- `08_STS_Director_macOS/STS_Owner_Library_Browser_and_Inbox_Spec_v1.md`

It turns those surface-level rules into one right-rail interaction language:

- what the inspector always starts with
- what changes by mode
- where actions go
- where health and provenance live

## 5. Product Laws

## Law 1: The inspector is contextual, not global

It explains and acts on the current selection, current row, current session, or
current item in view.

## Law 2: The inspector is not the first place a blocker appears

If something blocks recording, export, or restore, the workspace should say so
clearly before the user opens the inspector.

## Law 3: Section order must stay stable

Users should not need to rediscover where summary, provenance, settings, health,
or actions live in each mode.

## Law 4: The inspector owns structured complexity

Detailed controls, metadata, and typed actions belong here rather than in
floating transient UI.

## Law 5: Provenance should be available without overwhelming the default view

Lineage matters, but the first visible layer should still prioritize practical
meaning and next action.

## Law 6: Inspector actions must be safe by placement

Frequently used non-destructive actions may be prominent.
Meaning-changing or destructive actions should be clearly separated and
confirmed.

## Law 7: Empty selection should produce a useful neutral inspector

The right rail should not collapse into a confusing blank void.

## Law 8: Advanced mode depth should extend the same grammar

Voice Over, Live, export, archive, and editor inspectors may deepen later, but
they should not abandon the shared section model.

## 6. Inspector Definition

The inspector is the persistent or revealable right-side detail surface that
helps the user answer:

- what is selected
- what state it is in
- why it matters
- what settings are available
- what can happen next

It is not:

- a substitute for primary workspace controls
- a hidden log console
- a place to bury critical failure truth

## 7. Shared Section Grammar

Every serious inspector should map to the same core section order.

Recommended section stack:

1. identity
2. status
3. context
4. controls or settings
5. provenance
6. health or diagnostics
7. actions

Not every inspector needs every section, but the order should remain stable.

## 7.1 Identity

Always near the top.

Contains:

- item title or label
- type or family
- key role context

Examples:

- project name and project type
- clip name and track role
- archive label and original project
- owner library item and availability class

## 7.2 Status

Immediately follows identity.

Contains:

- primary status chip
- supporting chips where useful
- one-line current state summary

Important rule:

- this should map to the shared status grammar already defined elsewhere

## 7.3 Context

Explains why the selected thing matters.

Contains examples such as:

- session context
- current project adoption state
- active cue or take context
- export profile or archive profile context

## 7.4 Controls or settings

The place for context-sensitive tuning and editable fields.

Contains:

- clip timing
- transform or crop
- SmartFill controls
- VO input or export settings
- metadata options where editing is appropriate

Important rule:

- controls belong here when they change the selected thing directly

## 7.5 Provenance

The place for lineage and origin.

Contains examples such as:

- source mode
- origin session
- package linkage
- delivery or archive lineage
- restore origin

## 7.6 Health or diagnostics

Explains issue meaning if relevant.

Contains:

- item health state
- why the issue matters
- whether work is degraded or blocked
- what auto-repair already attempted

## 7.7 Actions

The bottom action region for next steps.

Contains:

- reveal
- resend
- restore
- repair
- request pull
- create project

Actions should be grouped by safety and frequency.

## 8. Safety Tiers for Actions

Inspector actions should be visually separated by consequence.

Recommended action group tiers:

- `primarySafe`
- `secondarySafe`
- `meaningChanging`
- `destructiveOrRisky`

## 8.1 `primarySafe`

Examples:

- reveal
- preview
- open project
- inspect history

## 8.2 `secondarySafe`

Examples:

- duplicate template
- mark for later
- copy summary

## 8.3 `meaningChanging`

Examples:

- restore from archive
- resend delivery
- request pull
- promote to managed
- apply repair candidate

These require clear explanation and often confirmation.

## 8.4 `destructiveOrRisky`

Examples:

- remove local output
- detach from project
- archive-then-remove later

These should be visually separated and never mixed with primary safe actions.

## 9. Default Inspector States

The inspector should behave predictably even when nothing or many things are
selected.

## 9.1 Nothing selected

Recommended content:

- workspace summary
- relevant status summary
- common next actions

Examples:

- in Edit: current sequence summary and export availability
- in Export Center: selected filter summary and active job count
- in Project Browser: selected filter and project count

## 9.2 Single selection

This is the primary intended inspector mode.

Behavior:

- full section grammar available

## 9.3 Multi-selection later

Reserved for advanced cases.

Recommended early behavior:

- compact batch summary
- safe shared actions only

Do not expose confusing mixed metadata editing in the first serious version.

## 10. Mode-Specific Mappings

Each mode may specialize the shared grammar while preserving section order.

## 10.1 Project Browser and Home

Typical sections:

- identity
- status
- context
- provenance
- health if relevant
- actions

Examples:

- current Mac adoption state
- pull eligibility
- related inbox activity
- create project

## 10.2 Edit workspace

Typical sections:

- identity
- status
- controls
- provenance if needed
- actions

Examples:

- clip timing
- transform
- crop
- audio gain
- output settings where relevant

## 10.3 Voice Over workspace

Typical sections:

- identity
- status
- context
- controls
- health
- actions

Examples:

- input routing
- cue metadata
- take tags
- export settings
- technical warnings

## 10.4 Export Center

Typical sections:

- identity
- status
- context
- provenance
- health
- actions

Examples:

- output profile
- delivery history
- byte availability
- resend action

## 10.5 Archive Center

Typical sections:

- identity
- status
- context
- provenance
- health
- actions

Examples:

- archive profile
- manifest completeness
- restore history
- omitted or damaged items
- restore action

## 10.6 Live workspace

Typical sections:

- identity
- status
- context
- controls
- health
- actions

Examples:

- participant role
- current anchor
- connection quality
- marker or note controls

## 11. Density and Disclosure Rules

The inspector should not present every field at once.

Recommended disclosure model:

- top two sections mostly expanded by default
- middle sections partially expanded depending on mode
- provenance and diagnostics collapsible when not urgent
- action section always discoverable

Important rule:

- collapse complexity, not consequence

If something is blocked:

- the relevant health explanation should be visible without requiring expansion

## 12. Copy Style

Inspector language should be concise and operational.

Recommended patterns:

- labels are short noun phrases
- summaries are one sentence or less
- action labels are verbs

Examples:

- `Source Mode`
- `Archive Completeness`
- `Current Mac Adoption`
- `Repair Available`
- `Reveal Output`

Avoid:

- paragraph-heavy metadata dumps at top level
- unexplained internal IDs as primary labels

## 13. Diagnostics Placement Rules

Inspectors should cooperate with diagnostics panels rather than compete with
them.

Recommended rules:

- inspector gives typed summary and local next action
- diagnostics panels give broader issue family explanation
- issue drawers handle multi-item or cross-project cases

Do not:

- bury multi-item health incidents only in per-item inspector views
- duplicate full diagnostics prose in every inspector section

## 14. Provenance Depth Rules

Provenance needs a stable treatment.

Recommended top-level provenance content:

- origin
- source mode
- lineage summary
- last meaningful transition

Recommended deeper provenance later:

- package IDs
- archive manifest references
- detailed lineage trees

Important rule:

- the first layer should answer practical trust questions before forensic ones

## 15. Accessibility Requirements

Inspectors must remain highly usable for keyboard and assistive workflows.

Required rules:

- predictable tab order by section
- clear section headings
- status text not color-only
- action groups labeled by consequence where useful
- collapsible sections announce expanded state

## 16. Future Seams

This grammar should leave room for:

- richer package inspectors
- pinned inspector sections later
- user-customizable inspector density later
- advanced provenance drill-down later

Do not build those now.
Do build the grammar so these can attach later without breaking muscle memory.

## 17. Phased Delivery

## Phase 1

- freeze shared section grammar
- freeze action safety tiers
- freeze empty-selection and single-selection behavior
- freeze mode-specific mappings for core spaces

## Phase 2

- add richer diagnostics integration
- add more robust provenance drill-down
- add limited multi-selection summaries

## Phase 3

- add inspector customization later
- add deeper forensic provenance later
- add more advanced batch actions later

## 18. Final Recommendation

Lock this now:

- the inspector is `STSDirector`’s contextual meaning-and-action rail
- section order stays stable across modes
- summary and status stay near the top
- controls and provenance live in the middle
- health and actions remain clear and consequence-aware

If STS gets this boundary right now, every inspector-capable surface in the Mac
app can feel like part of one disciplined product instead of a collection of
different sidebars that happen to sit on the right.

## 19. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Home_and_Project_Browser_Interaction_Spec_v1.md`

Reason:

- browser rows, status grammar, diagnostics, and inspector language are now
  locked, so the next unresolved seam is the broader interaction contract for
  Home and Project Browser as the Mac user’s default navigation and triage
  surfaces

End of document.
