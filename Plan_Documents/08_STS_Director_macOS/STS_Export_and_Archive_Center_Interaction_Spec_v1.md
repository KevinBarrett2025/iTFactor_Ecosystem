# STS Export and Archive Center Interaction Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the interaction model for the cross-project Export and
Archive Center inside `STSDirector`.

It answers:

1. What the Export and Archive Center is in the Mac app
2. How export jobs, completed outputs, archive packages, and restore points
   should appear together without blurring their meaning
3. Which filters, row actions, and drill-down paths should exist first
4. How resend, reveal, repair, restore, and diagnostics handoffs should work
5. How the center should balance queue-like operational work with durable
   history
6. How the center can grow without becoming a generic log browser

This is an interaction contract for the Mac product surface.
It is not a background-jobs implementation document.

## 2. Core Decision

Recommendation:

- Build one cross-project `Export and Archive Center` with two coordinated
  sections:
  - `Exports`
  - `Archives`
- Treat the center as an operational history surface, not a catch-all admin log.
- Keep export and archive records visibly distinct while letting them share
  shell structure, filters, and status grammar.
- Make each row action-oriented: reveal, inspect provenance, resend, repair,
  restore, or retry should be reachable without burying the user in inspector
  trivia.
- Use the center for queue and history workflows that cut across projects, while
  preserving project-local detail panels for deeper context.

This is the correct Apple-grade foundation:

- the center feels useful every day
- export and archive truth stay separate
- operational actions stay close to the relevant history item
- future advanced workflows can grow without rewiring the shell

## 3. Why This Matters

Without a dedicated center interaction spec, `STSDirector` will drift into
confusing behavior:

- export jobs hide in one workspace while archive history hides elsewhere
- users cannot tell what finished, failed, or needs attention
- resend and restore actions are buried in unrelated inspectors
- archive rows look like delivery rows
- queue and history collapse into one noisy table
- the product later needs an entirely separate operations view

The right model is:

- one center for cross-project operational work
- typed sections
- compact rows
- strong filters
- clear action handoff

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`
- `08_STS_Director_macOS/STS_Delivery_Export_History_and_External_Handoff_Policy_v1.md`
- `08_STS_Director_macOS/STS_Project_Archive_and_Restore_Policy_v1.md`
- `08_STS_Director_macOS/STS_Project_Diagnostics_and_Health_Surface_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Browser_and_Workspace_Status_Model_v1.md`

It turns those laws into one Mac-center interaction surface:

- what appears in the list
- how rows differ
- what actions are available
- when the user stays in the center versus jumping into a project

## 5. Product Laws

## Law 1: Export and archive remain separate families

They may share a center, but they must not share row meaning or action
semantics.

## Law 2: Queue and history are coordinated, not identical

Active work needs progress and control. Historical work needs provenance and
recall. The center must support both without flattening them.

## Law 3: Cross-project value is the reason the center exists

If the user only needs one project’s local export view, that project can own
its detail. The center exists because the user needs one place to manage output
and archive work across the app.

## Law 4: Row actions must be explicit

Resend, reveal, restore, retry, and inspect are real actions and should not be
hidden behind generic ellipsis-only interactions.

## Law 5: Status must follow the shared status grammar

Center rows should use the same `In Progress`, `Completed`, `Needs Attention`,
and `Blocked` meanings defined elsewhere.

## Law 6: History survives missing local bytes

The center should still show delivery or archive records even when local files
are absent or externalized.

## Law 7: Restore is a flow, not an open command

Archive rows must lead into restore validation and destination choice, not
directly into opening project state in place.

## Law 8: The center is not a raw event ledger

Users need operationally meaningful rows, not every low-level event.

## 6. Center Definition

The Export and Archive Center is the cross-project operational surface inside
`STSDirector` for:

- active export jobs
- completed export history
- delivery outputs needing resend or reveal
- archive packages
- restore points
- archive validation and restore outcomes

It is not:

- a replacement for project-local export controls
- a generic admin console
- a source-media browser

## 7. Primary Structure

Recommended first serious structure:

- top toolbar with filters and search
- segmented or sidebar switch between `Exports` and `Archives`
- main list/table
- right-side inspector or detail drawer
- bottom inline action bar only if needed for multi-select later

Important rule:

- the primary visual split should be by family first, not by a giant mixed list

## 8. `Exports` Section

The `Exports` section should combine queue and durable delivery history.

Recommended row families:

- active export job
- completed output
- failed export
- delivery history item with resend or reveal actions

The user should be able to answer:

- what is running
- what completed
- what failed
- what was really delivered
- which outputs are still locally present

## 9. `Archives` Section

The `Archives` section should cover preservation and restore operations.

Recommended row families:

- archive package
- archive validation failure
- restore point or restore attempt
- degraded restore needing follow-up

The user should be able to answer:

- what was archived
- what can be restored
- what restore attempts succeeded or degraded
- what archive problems need repair

## 10. Row Model

Rows should be operational, compact, and clearly typed.

Recommended shared row fields:

- title or output/archive label
- project name
- project type or mode family
- primary status chip
- optional supporting chip
- time
- quick action cluster

Recommended export-specific row fields:

- output profile
- delivery family
- local-bytes presence indicator where relevant

Recommended archive-specific row fields:

- archive profile
- restore completeness if restored
- original project linkage

## 11. Row Actions

Every first-class row should expose the actions most likely to matter next.

Recommended export actions:

- `Reveal`
- `Inspect`
- `Resend`
- `Regenerate` where allowed
- `Open Project`

Recommended archive actions:

- `Inspect`
- `Restore`
- `Retry Validation`
- `Reveal`
- `Open Restored Project` where one exists

Rules:

- `Reveal` means show the current local file or package location when present
- `Inspect` opens provenance and diagnostics detail
- `Resend` creates new handoff history, not mutation of the old row
- `Restore` begins the restore flow, not an implicit open

## 12. Filter Model

The center needs strong filtering from day one.

Recommended first filters:

- family: `Exports` or `Archives`
- status: `In Progress`, `Completed`, `Needs Attention`, `Blocked`
- project type
- recency

Recommended later filters:

- delivery profile family
- archive completeness
- recipient class
- project or participant tags

Important rule:

- filters should help triage quickly without demanding advanced query skill

## 13. Search and Sort

Search should support real operational lookup.

Recommended searchable fields:

- project name
- output or archive label
- profile name
- package label

Recommended sort modes:

- newest first
- status severity
- project name
- last updated

## 14. Export Row States

Export rows should map to the shared status grammar plus export-specific detail.

Recommended patterns:

- `In Progress` plus `Exporting`
- `Completed`
- `Needs Attention` plus `Bytes Missing`
- `Blocked` plus `Export Failed`

Export-specific detail in the inspector may include:

- output profile used
- source or comp lineage
- delivery package linkage
- resend or supersession history

## 15. Archive Row States

Archive rows should map to shared status while keeping restore meaning explicit.

Recommended patterns:

- `Completed`
- `In Progress` plus `Restoring`
- `Needs Attention` plus `Restored Degraded`
- `Blocked` plus `Validation Failed`

Archive-specific detail in the inspector may include:

- archive profile
- manifest summary
- omitted or externalized items summary
- restore destination and resulting restored project if applicable

## 16. Inspector and Detail Drawer

The right-side inspector or drawer should explain row meaning without forcing
navigation away from the center.

Recommended export inspector sections:

- summary
- provenance
- delivery history
- byte availability
- actions

Recommended archive inspector sections:

- summary
- manifest and completeness
- restore history
- omitted or damaged items
- actions

Important rule:

- the inspector should answer "what is this and what can I do next?"

## 17. Action Handoff Rules

Some actions should stay in the center. Others should hand off into deeper
flows.

Stay in center:

- reveal
- quick inspect
- retry export
- resend preparation entry

Hand off to deeper flow:

- restore from archive
- project repair path
- detailed delivery package inspection if complex
- open project for editing context

## 18. Multi-Select and Bulk Actions

The first serious version should be conservative.

Allowed early bulk actions:

- reveal multiple completed exports later
- retry multiple failed exports later if low risk
- archive cleanup selection later with clear confirmation

Do not ship v1 with broad bulk destructive actions that obscure per-row meaning.

## 19. Empty, Busy, and Attention States

The center should remain useful in all common states.

Recommended empty states:

- `No exports yet`
- `No archives yet`
- `No items match this filter`

Recommended busy states:

- clear progress rows
- no blocking overlay for ordinary queue updates

Recommended attention states:

- pin or float `Needs Attention` and `Blocked` rows above healthy history when
  useful

## 20. Relationship to Project-Local Surfaces

The center should complement, not replace, project-local panels.

Recommended rules:

- project-local export panels remain the place to initiate or review output in
  context
- the center is where users manage cross-project operational work
- opening a row may route back into the owning project when local context is
  needed for repair or edit decisions

## 21. Diagnostics and Messaging Rules

The center should speak clearly and concisely.

Each row or inspector summary should answer:

- what happened
- whether it succeeded, degraded, or failed
- whether local bytes are present
- what action is possible next

Examples:

- `Completed. Delivered with Audition Master profile.`
- `Needs Attention. Output history is preserved, but local bytes are missing.`
- `Blocked. Archive validation failed before restore could begin.`

## 22. Future Seams

This spec should leave room for:

- richer package inspectors
- cross-project delivery filters
- archive comparison views
- acknowledgements or receipt tracking later
- more capable bulk actions later

Do not build those now.
Do build the center contract so they fit later.

## 23. Phased Delivery

## Phase 1

- freeze export-versus-archive center split
- freeze row model and primary actions
- freeze core filters and sorts
- freeze restore and resend handoff rules

## Phase 2

- add richer inspectors
- add stronger attention grouping
- add more cross-project filters

## Phase 3

- add richer bulk actions later
- add delivery acknowledgement or receipt views later
- add more advanced archive comparison or selection flows later

## 24. Final Recommendation

Lock this now:

- `STSDirector` gets one cross-project Export and Archive Center with distinct
  `Exports` and `Archives` sections
- rows stay operational and action-oriented
- export and archive history remain visually and semantically distinct
- resend and restore hand off into the correct deeper flows
- the center complements project-local context instead of replacing it

If STS gets this boundary right now, output and preservation work can feel like
one coherent operational surface instead of scattered queues, hidden history,
and ambiguous restore entry points.

## 25. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Project_Detail_Inspector_Grammar_v1.md`

Reason:

- the center, health surfaces, and status grammar are now locked, so the next
  unresolved seam is the inspector language shared across project, asset,
  export, archive, and mode-specific contexts

End of document.
