# STS Project Mode Handoff and Context Routing Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how project context should move between major
`STSDirector` workspaces once the user is inside real project work.

It answers:

1. What a project-mode handoff is for
2. Which project workspaces should count as first-class routing targets
3. What project context must survive mode changes
4. How Overview, Assets, Edit, Voice Over, review, diagnostics, and export
   should hand off into one another
5. What blocked or degraded routes should do instead of failing silently
6. How the Mac app can feel like one project shell instead of several unrelated
   mini-apps

This is the interaction contract for cross-workspace routing inside a project.
It is not a window-controller or implementation task file.

## 2. Core Decision

Recommendation:

- Treat every in-project mode transition as one explicit project-scoped handoff.
- Preserve project identity across Overview, Assets, Edit, Voice Over, review,
  diagnostics, and export surfaces.
- Carry a small but meaningful routing context so the destination understands
  why the user arrived there.
- Prefer honest unavailable or repair-first routes over dropping the user into
  a misleading empty mode.
- Make repair and diagnostics routes capable of returning the user to the
  original intended workflow when the issue is resolved.
- Keep project mode switching inside one coherent shell by default, not as
  hidden app-level jumps between independent tools.

This is the correct Apple-grade foundation:

- the project remains the center of gravity
- cross-mode movement feels intentional
- selection and diagnostics meaning survive mode changes
- blocked routes stay understandable instead of arbitrary

## 3. Why This Matters

Without a dedicated routing contract, `STSDirector` will drift into one of
three weak shapes:

- project workspaces behave like unrelated products with weak continuity
- every surface invents its own deep-link and selection rules
- blocked workflows fail in place with little clue about where the user should
  go next

That failure mode creates:

- project identity loss during mode changes
- edit or Voice Over surfaces opening without the right context
- review attachments mistaken for edit-ready source because route semantics are
  weak
- diagnostics that explain a problem but do not return the user to the original
  work once repaired

The right model is:

- one project shell
- explicit handoff families
- small stable routing context
- repair paths that preserve intent

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Project_Overview_and_First_Landing_Workspace_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Asset_Browser_and_Source_Organization_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Asset_Inspector_and_Batch_Action_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Detail_Inspector_Grammar_v1.md`
- `08_STS_Director_macOS/STS_Project_Diagnostics_and_Health_Surface_Spec_v1.md`
- `08_STS_Director_macOS/STS_Editor_Timeline_and_Tooling_Spec_v1.md`
- `08_STS_Director_macOS/STS_Voice_Over_Mode_Functional_Spec_v1.md`
- `08_STS_Director_macOS/STS_Export_and_Archive_Center_Interaction_Spec_v1.md`
- `08_STS_Director_macOS/STS_Shared_Review_Browser_and_Attachment_Spec_v1.md`

It turns those project-surface laws into one routing grammar:

- what the major project modes are
- what information should travel during handoff
- how blocked work should reroute
- how the user returns to the intended task without losing project meaning

## 5. Foundational Vocabulary

## 5.1 Project mode

A first-class in-project workspace such as `Overview`, `Assets`, `Edit`,
`Voice Over`, project-scoped review, `Export and Archive`, or
project-scoped diagnostics and repair.

## 5.2 Mode handoff

An explicit transition from one project mode to another with project identity
and routing context preserved.

## 5.3 Routing context

The small structured payload that explains why the user entered the destination
mode and what should be focused first.

## 5.4 Focus target

The primary destination emphasis inside the target mode.

Examples:

- selected source asset
- review attachment
- active sequence
- current Voice Over session
- export history row
- missing-media problem group

## 5.5 Return path

The origin mode and intent the product can use to return the user after a
repair, review, or detail detour.

## 5.6 Repair-first route

A routing result that sends the user to diagnostics or a bounded repair flow
before allowing the intended workflow to proceed.

## 5.7 Context drop

An avoidable loss of project meaning during handoff.

Examples:

- selected source asset forgotten during Edit entry
- blocked Voice Over launch opening an unrelated blank workspace
- diagnostics opened without preserving what workflow was blocked

## 6. Product Laws

## Law 1: Project identity survives every mode switch

The user should always feel they are still inside the same project, not leaving
one tool and entering another unrelated app.

## Law 2: Handoffs must be explicit and typed

The product should know whether the user is going to Edit, Voice Over, review,
diagnostics, or export, and why.

## Law 3: Routing context should be small but meaningful

Carry enough context to preserve intent, but not so much that stale UI state is
mistaken for durable project truth.

## Law 4: Blocked routes must explain and reroute

If a workflow cannot proceed, the route should surface the reason and direct the
user to the right repair surface instead of failing silently.

## Law 5: Handoffs never silently change asset meaning

Entering a new mode must not promote, detach, or reinterpret source class
without explicit user action.

## Law 6: Return paths are first-class

Diagnostics, review, and repair detours should preserve enough origin context
that the user can continue the intended workflow afterward.

## Law 7: Unavailable destinations should stay honest

If a project has no timeline-ready source, no active Voice Over session, or no
review attachment selected, the destination should say so plainly instead of
pretending otherwise.

## Law 8: One-window project continuity is the default

The first serious product should prefer one coherent project shell with mode
switching inside it; detached or multiwindow variants can come later.

## 7. Role of Project Mode Handoff

The routing system should help the user answer:

- where am I inside this project now
- what mode am I entering
- why did this mode open
- what item or issue is in focus
- what should I do if the intended route is blocked
- how do I get back to the originating project context

It should not be:

- an invisible navigation detail with inconsistent behavior
- a generic URL router that ignores project meaning
- a substitute for explicit project diagnostics and repair logic

## 8. Recommended Top-Level Project Mode Map

The first serious project shell should recognize these project-scoped mode
targets:

1. `Overview`
2. `Assets`
3. `Edit`
4. `Voice Over`
5. `Review`
6. `Export and Archive`
7. `Diagnostics and Repair`

Important rule:

- not every project type emphasizes every mode equally, but they should still
  share one routing model

## 9. Shared Routing Context Payload

Every serious mode handoff should carry a small routing payload.

Recommended fields:

- `projectID`
- `originMode`
- `targetMode`
- `handoffIntent`
- `focusTarget`
- `selectionSummary`
- `browserProjection` where useful
- `healthContext` when the route is degraded or blocked
- `returnPathHint`

Important rule:

- routing payload is contextual UI intent, not a replacement for loading fresh
  project truth at the destination

## 10. Recommended Handoff Families

The first serious product should use a finite set of handoff families.

Recommended families:

- `enterProjectOverview`
- `openProjectAssets`
- `openEditWorkspace`
- `openVoiceOverWorkspace`
- `openProjectReviewContext`
- `openProjectExportArchive`
- `openProjectDiagnostics`
- `repairAndReturn`

Important rule:

- every UI action that crosses modes should map to one of these families rather
  than inventing ad hoc behavior

## 11. Origin Surfaces That May Initiate Project Handoffs

Valid first serious origin surfaces:

- `Home`
- `Project Browser`
- `Project Overview`
- `Project Assets`
- project-scoped review context
- `Export and Archive`
- diagnostics and repair surfaces
- owner-intake adoption flows when project entry is complete

Important rule:

- cross-surface entry should become project routing only once the project is the
  active container

## 12. Project Entry from Home and Project Browser

Home and Project Browser remain project entry surfaces, not deep workflow
surfaces.

Recommended rules:

- default project entry lands in `Overview`
- `Resume` may reopen a more specific project mode only when the saved context
  is still lawful and understandable
- attention-heavy projects may route to diagnostics-aware overview instead of a
  misleading deep mode resume
- quick actions such as `Resume Export Context` or `Open Diagnostics` should
  still preserve the project shell

Important rule:

- project launch should always make the project container legible before or at
  the same time as deeper mode focus

## 13. Overview-Origin Handoff Rules

The overview is the calm orchestration surface for deeper work.

Recommended rules:

- primary work cards route to the most relevant mode for the project type
- seeded-input cards deep-link into the correct `Assets` section or focused
  review context
- health cards route into diagnostics or repair with the affected issue family
  focused
- export summary cards route into project-scoped `Export and Archive`
- empty-state calls to action route into the mode best suited to resolve the
  current lack of progress

Examples:

- `Start Editing` -> `openEditWorkspace`
- `Open Voice Over Workspace` -> `openVoiceOverWorkspace`
- `Review Imported Takes` -> `openProjectAssets` with `Source` focused
- `Resolve Missing Source` -> `openProjectDiagnostics`

Important rule:

- overview handoffs should feel like stepping deeper into the project, not like
  abandoning overview for a disconnected tool

## 14. Asset-Browser-Origin Handoff Rules

The asset browser routes from selected project truth into specialized work.

Recommended rules:

- selected managed source may route into `Edit`
- selected script or cue-bearing document may route into `Voice Over` when the
  project type and asset type support it
- selected review attachment routes into `Review` first, not directly into Edit
  by default
- selected derived artifacts route into preview, export history, or owning
  context instead of pretending to be source
- section-level empty states may route into import, attach, or adoption flows
  without losing project scope

Important rule:

- asset-origin handoffs should preserve asset class and selection meaning at the
  destination

## 15. Edit Workspace Routing Rules

Edit entry should feel truthful about project readiness.

Recommended behavior:

- if the handoff includes a timeline-ready source focus, the editor opens with
  that source selected or queued for the next lawful action
- if the project already has an active sequence, the route may focus that
  sequence while preserving origin context
- if the project has editable source but no meaningful active sequence yet, the
  editor may open in a prepared empty editorial state
- if the project lacks timeline-ready source, the route should explain that and
  prefer `Assets` or diagnostics rather than opening a misleading full editor

Examples:

- selected adopted take -> editor with source emphasized
- overview `Start Editing` -> editor focused on last lawful sequence or prepared
  empty timeline
- missing-media source -> repair-first route before editor entry

Important rule:

- Edit should only open as ready when the project has honest editorial footing

## 16. Voice Over Workspace Routing Rules

Voice Over entry should preserve copy and session meaning without faking record
readiness.

Recommended behavior:

- overview `Open Voice Over Workspace` routes to the current or most relevant
  Voice Over session context when one exists
- selected script, side, or cue document may open Voice Over with copy context
  focused
- if no copy is attached, the route should open Voice Over with an honest setup
  state or point the user to attach copy first
- if recording is blocked by missing input or route issues, the user lands in a
  diagnostics-aware Voice Over entry or repair-first route

Important rule:

- Voice Over should never imply that recording can start when required copy,
  input, or session readiness is missing

## 17. Review-Context Routing Rules

Project-visible review material should keep review meaning through routing.

Recommended rules:

- review attachments open `Review` context first
- note or marker-linked rows may focus the related review thread or attached
  media context
- promotion to project-editable source remains explicit and separate from the
  route itself
- review-to-edit handoff should happen only after the item becomes lawful
  project source or the route clearly opens a comparison context rather than an
  edit-ready source flow

Important rule:

- project review routes preserve attachment lineage instead of flattening review
  into ordinary source browsing

## 18. Export and Archive Routing Rules

Export and archive surfaces are project-scoped operational centers, not project
exits.

Recommended rules:

- overview export cards route into project-scoped `Export and Archive`
- asset or editor actions that relate to outputs may route into the relevant
  project export profile, history cluster, or archive summary
- selecting a history row may route back into the owning project mode with the
  relevant origin context preserved
- resend, reveal, and restore flows should keep project identity visible even
  when the user is working from a center-style surface

Important rule:

- entering export history must never make the user feel like they left the
  project behind

## 19. Diagnostics and Repair Routing Rules

Diagnostics routes should preserve intent, not just surface problems.

Recommended rules:

- a blocked Edit route opens diagnostics with the affected media or readiness
  family focused
- a blocked Voice Over route opens diagnostics with input, route, or session
  readiness focused
- missing-media handoffs open the correct repair group and preserve the original
  intended destination as a return hint
- resolved repairs may offer `Return to Edit`, `Return to Voice Over`, or
  `Return to Assets` using the stored return path

Important rule:

- diagnostics should know what workflow they interrupted and what the user was
  trying to do

## 20. Return Path and Repair-Then-Resume Behavior

Repair detours should not strand the user.

Recommended behavior:

- store the origin mode and intended target when a route becomes repair-first
- once the blocking condition is resolved, offer a direct return to the intended
  target mode
- if the original context is stale or no longer lawful after repair, explain
  that and route to the closest honest project surface
- let the user intentionally abandon the saved return path when they choose a
  different task

Examples:

- missing-media repair returns to editor source focus
- review promotion returns to the selected project asset row
- Voice Over input repair returns to the affected session setup

Important rule:

- repair completion should restore workflow momentum, not merely clear a badge

## 21. Context Preservation and Selection Continuity

Cross-mode routing should preserve the right amount of context.

Recommended preservation rules:

- keep selected asset identity when routing between `Assets`, `Review`, and
  `Edit` where lawful
- preserve browser section and filter projection when returning from Edit or
  diagnostics to `Assets`
- preserve current sequence or Voice Over session focus when returning from
  overview-level detours
- preserve health focus when moving into diagnostics
- discard stale ephemeral UI state when underlying project truth changed

Do not preserve:

- invalid mixed-selection assumptions
- temporary hover state
- class meaning that was never explicit
- sequence or session focus that no longer exists lawfully

Important rule:

- continuity matters, but stale certainty is worse than honest reorientation

## 22. Unavailable, Ambiguous, and Mixed-Context Routes

The routing system must behave predictably when context is weak.

Recommended rules:

- if the selection is mixed-class, narrow the available route set instead of
  guessing
- if the target mode is not relevant to the project type, explain that plainly
- if a route depends on explicit promotion, offer that action separately before
  deeper mode entry
- if no lawful focus target exists, open the target mode in an honest neutral
  project state or redirect to the nearest appropriate surface

Examples:

- mixed source plus review selection should not offer a casual single-click Edit
  route
- document-only selection should not pretend to open timeline editing
- missing Voice Over copy should not open a false record-ready workspace

## 23. Project Chrome and Windowing Posture

The first serious routing foundation should reinforce one coherent project shell.

Recommended rules:

- mode switching happens within one project window by default
- project title, status chips, and inspector posture remain visibly project
  scoped across mode changes
- sidebar and top-level navigation should show which project mode is active
- detached windows or secondary workspaces may come later, but should still use
  the same routing payload and return-path law

Important rule:

- v1 should optimize for coherence first, then for advanced window freedom

## 24. Phase Delivery

## Phase 1

- freeze the shared project-mode map
- freeze the routing payload shape
- freeze overview, asset, Edit, Voice Over, review, export, and diagnostics
  handoff posture
- freeze repair-and-return behavior for blocked routes

## Phase 2

- add richer resume heuristics for lawful last-context reopen
- add stronger cross-mode continuity from timeline, review, and export detail
- add smarter project-type-specific handoff suggestions

## Phase 3

- add detached-window and advanced multiworkspace support later
- add more granular cross-surface compare routes later
- add power-user keyboard routing and command-palette entry later

## 25. Final Recommendation

Lock this now:

- every serious in-project mode switch is a typed project handoff
- project identity survives across Overview, Assets, Edit, Voice Over, review,
  diagnostics, and export
- blocked routes explain themselves and route to repair instead of failing
- return paths preserve workflow intent after repair
- context continuity is preserved where truthful and dropped where stale

If `STSDirector` gets this right now, the Mac app can grow deep specialized
workspaces without feeling fragmented or semantically brittle.

## 26. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Project_Reentry_and_Last_Context_Restore_Spec_v1.md`

Reason:

- once cross-workspace routing is defined, the next unresolved seam is how a
  project should reopen or resume its last meaningful context without reviving
  stale UI state or bypassing new diagnostics truth

End of document.
