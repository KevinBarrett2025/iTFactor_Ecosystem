# STS Home and Project Browser Interaction Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `STSDirector` Home and Project Browser should behave
as the Mac user’s default navigation, triage, and project-entry surfaces.

It answers:

1. What Home is versus what Project Browser is
2. How they differ from Owner Library, Shared Review, and Export/Archive Center
3. Which sections, rows, cards, filters, and actions they need first
4. How status, diagnostics, and quick actions should appear without noise
5. How users should enter projects, resume work, or notice blocked states
6. How these surfaces can scale into a serious workstation without turning into
   Finder or a generic dashboard

This is the interaction contract for Home and Project Browser.
It is not a database schema document.

## 2. Core Decision

Recommendation:

- Treat `Home` as a triage and resume surface.
- Treat `Project Browser` as the durable navigation and filtering surface for
  project work.
- Keep both surfaces project-first, not filesystem-first.
- Let Home be selective, prioritized, and editorial.
- Let Project Browser be comprehensive, filterable, and operationally stable.
- Preserve clear boundaries between:
  - Home
  - Project Browser
  - Owner Library
  - Shared Review Bin
  - Export and Archive Center

This is the correct Apple-grade foundation:

- users can resume quickly
- projects remain the main organizing unit
- supporting surfaces stay distinct
- the Mac app feels intentional instead of dashboard soup

## 3. Why This Matters

Without a dedicated Home and Project Browser contract, the Mac app will drift
into one of two weak shapes:

- a vague dashboard that duplicates everything badly
- a Finder-like project list with no triage value

That failure mode looks like:

- Home becomes a noisy feed
- Project Browser becomes a flat table with no operational clarity
- blocked projects hide among routine work
- Owner Library items blur into project rows
- Export and archive problems have no meaningful route back into active work

The right model is:

- Home for what matters now
- Project Browser for where work lives
- status and quick actions that guide without overwhelming

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Director_Functional_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Browser_and_Workspace_Status_Model_v1.md`
- `08_STS_Director_macOS/STS_Project_Diagnostics_and_Health_Surface_Spec_v1.md`
- `08_STS_Director_macOS/STS_Owner_Library_Browser_and_Inbox_Spec_v1.md`
- `08_STS_Director_macOS/STS_Export_and_Archive_Center_Interaction_Spec_v1.md`

It turns those laws into day-to-day Mac navigation behavior:

- what shows up first
- what the user can scan quickly
- what is merely navigational versus actionable
- how projects, issues, and next steps stay organized

## 5. Product Laws

## Law 1: Home is for triage, not exhaustive browsing

Home should highlight what matters now, not list every project equally.

## Law 2: Project Browser is the durable source of project navigation truth

If the user wants the full set of projects, filters, and stable browsing, they
go to Project Browser.

## Law 3: Projects remain the primary work container

Home and Project Browser should both reinforce the project-first model instead
of encouraging loose file navigation.

## Law 4: Status should guide, not dominate

Health badges and action hints should help prioritization, but should not turn
Home or Project Browser into an issue console.

## Law 5: Surfaces must stay distinct

Owner Library is not Project Browser.
Shared Review is not Home.
Export and Archive Center is not Project Browser history.

## Law 6: Quick actions must respect context

Actions like `Open`, `Resume Export Context`, or `Reveal Diagnostics` may be
present, but meaning-changing workflows should still hand off into the right
surface.

## Law 7: Browser rows stay compact

The row model should remain scannable and avoid turning into a mini inspector.

## Law 8: Home should privilege recency and consequence

Blocked work, unfinished exports, active sessions, and pinned or recent projects
should outrank informational clutter.

## 6. Surface Definitions

## 6.1 Home

Purpose:

- resume work
- notice what needs action
- jump back into the most relevant project or live workflow

## 6.2 Project Browser

Purpose:

- browse all projects
- filter by type, status, and recency
- enter projects deliberately
- inspect operational state without leaving the browsing surface

## 6.3 What these are not

Home is not:

- a global log stream
- a full project database browser
- a replacement for Export and Archive Center

Project Browser is not:

- Owner Library
- a raw filesystem view
- a queue surface for every output job

## 7. Home Information Model

Home should show a curated small set of high-signal sections.

Recommended sections:

1. `Continue Working`
2. `Needs Attention`
3. `Active Sessions`
4. `Unfinished Exports`
5. `Pinned Projects`
6. `Recent Projects`

Optional future sections:

- review requests
- smart collections
- suggested starts

Important rule:

- each section should justify its presence by urgency, recency, or user intent

## 8. Home Section Behavior

## 8.1 `Continue Working`

Use for:

- last active projects
- last active edit sequences
- recent Voice Over sessions

## 8.2 `Needs Attention`

Use for:

- blocked projects
- degraded restores
- missing-media problems with clear next action

Important rule:

- this section is prioritized by consequence, not merely count of issues

## 8.3 `Active Sessions`

Use for:

- joinable live sessions
- active local Voice Over sessions
- current recording or restore work later where appropriate

## 8.4 `Unfinished Exports`

Use for:

- active export jobs
- failed export jobs needing retry

Important rule:

- deeper queue management still belongs in Export and Archive Center

## 8.5 `Pinned Projects`

Use for:

- user-designated durable anchors

## 8.6 `Recent Projects`

Use for:

- short recency-based re-entry path

## 9. Home Card Model

Home cards may be richer than Project Browser rows, but still disciplined.

Recommended card contents:

- title
- project or session type
- primary status chip
- optional one-line summary
- optional quick action

Examples:

- `Needs Attention`
  `Archive restored with omissions`
- `In Progress`
  `Exporting audition master`
- `Blocked`
  `Source media required before export`

Quick actions may include:

- `Open`
- `Resume`
- `View Diagnostics`
- `Go to Center`

## 10. Project Browser Information Model

Project Browser should expose stable project navigation and filtering.

Recommended top-level structure:

- search field
- filter bar
- project list or table
- optional inspector

Recommended first filters:

- project type
- status
- recency

Reserved later filters:

- participant
- tag
- archive state
- delivery activity

## 11. Project Browser Row Model

Rows should follow the already-locked status model.

Recommended row fields:

- project title
- project type
- recency or activity metadata
- primary status chip
- optional supporting chip

Supporting metadata may include:

- last opened time
- active export count
- active session marker later

Do not:

- add full issue prose to the row
- add more than two chips by default

## 12. Project Browser Actions

Recommended default row actions:

- `Open`
- `Quick Look` or select to inspect
- `Reveal Diagnostics`
- `Show in Export/Archive Center` when relevant later

Recommended contextual actions later:

- pin or unpin
- duplicate template
- archive project

Important rule:

- queue-oriented actions should usually hand off into the center

## 13. Selection and Inspector Behavior

Selection in Project Browser should reveal a right-side inspector when the shell
supports it.

Recommended inspector purpose here:

- summarize project identity
- show current health
- show last meaningful activity
- offer safe next actions

The Project Browser inspector should help decisions.
It should not duplicate the full in-project detail experience.

## 14. Relationship to Owner Library

The user should never confuse Project Browser with Owner Library.

Project Browser shows:

- local or synced project records
- project status
- project activity

Owner Library shows:

- owner-side source candidates
- pull eligibility
- availability and freshness
- whether items are already in Director

Important rule:

- an item being visible in Owner Library does not make it a project row

## 15. Relationship to Shared Review and Export/Archive Center

The separation between these surfaces must remain explicit.

Shared Review Bin is for:

- scoped review artifacts
- notes
- advisory ratings

Export and Archive Center is for:

- export jobs
- delivery history
- archive packages
- restore flows

Home and Project Browser may link to those surfaces, but must not absorb them.

## 16. Triage and Ordering Rules

The app should help users notice consequence without feeling chaotic.

Recommended Home ordering:

1. blocked or urgent attention
2. active work
3. pinned anchors
4. recent work

Recommended Project Browser ordering defaults:

- last updated
- status filter optional, not forced

Do not:

- auto-sort ordinary projects by warning severity all the time
- hide recent active work because old blocked work exists elsewhere

## 17. Diagnostics Integration

Diagnostics should stay close enough to be useful, but not take over navigation.

Recommended behaviors:

- Home cards may surface one-line issue summaries
- Project Browser rows may show primary health chips
- both surfaces may offer `View Diagnostics`
- deeper issue explanation lives in inspector, issue panel, or center

Important rule:

- neither Home nor Project Browser should become the full diagnostics panel

## 18. Empty and Sparse States

These surfaces should still feel intentional when the workspace is quiet.

Recommended Home empty states:

- `No recent work yet`
- `Start your first project`
- `Imports and exports will appear here when active`

Recommended Project Browser empty states:

- `No projects yet`
- clear create-project action
- optional pointer to Owner Library if source exists but no project has been
  created

## 19. Copy and Interaction Style

Home and Project Browser should feel calm, professional, and Mac-native.

Recommended copy characteristics:

- short card summaries
- explicit status text
- action labels as verbs

Recommended interaction characteristics:

- double-click or primary action to open project
- keyboard-friendly list navigation
- filters that stay legible without advanced query syntax

## 20. Future Seams

This spec should leave room for:

- smarter collections
- suggested starts
- richer status filters
- project groups or folders later
- deeper participant-aware browsing later

Do not build those now.
Do build the navigation contract so these features fit later.

## 21. Phased Delivery

## Phase 1

- freeze Home versus Project Browser role split
- freeze high-signal Home sections
- freeze Project Browser row and filter posture
- freeze surface boundaries against Owner Library and Center views

## Phase 2

- add richer pins and collections
- add stronger cross-links into export, archive, and diagnostics surfaces
- add smarter section ranking

## Phase 3

- add suggested starts later
- add richer grouping or folders later
- add more participant-aware browsing later

## 22. Final Recommendation

Lock this now:

- Home is for triage and resume
- Project Browser is for durable project navigation
- both stay project-first, not filesystem-first
- status and quick actions guide the user without turning navigation into a log
- Owner Library, Shared Review, and Export/Archive Center remain distinct

If STS gets this boundary right now, the Mac app’s default landing and browsing
surfaces can feel focused and premium instead of bloated, noisy, or Finder-like.

## 23. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Library_Mode_Information_Architecture_v1.md`

Reason:

- Home and Project Browser are now governed, so the next unresolved seam is the
  broader `Library` mode information architecture: how projects, scripts,
  documents, owner imports, and shared review entry points should coexist
  without collapsing into one generic sidebar

End of document.
