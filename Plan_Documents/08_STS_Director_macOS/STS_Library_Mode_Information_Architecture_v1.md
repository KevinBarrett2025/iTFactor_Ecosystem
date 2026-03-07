# STS Library Mode Information Architecture

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the information architecture for `STSDirector` `Library`
mode on macOS.

It answers:

1. What `Library` mode is inside the Mac app
2. Which destinations belong inside `Library` mode first
3. How Home, Projects, Owner Library, Inbox, Shared Review, Scripts, and
   Documents should differ
4. How sidebar grouping, search, selection, and inspector behavior should stay
   coherent
5. Which workflows should hand off into Edit, Live, Voice Over, or
   Export/Archive Center instead of being absorbed into `Library`
6. How the navigation shell can scale without becoming Finder, a dashboard
   slurry, or an admin junk drawer

This is the product IA contract for `Library` mode.
It is not a visual mockup or persistence-schema spec.

## 2. Core Decision

Recommendation:

- Treat `Library` mode as a typed navigation architecture over several distinct
  work families, not as one giant mixed browser.
- Keep `Projects` as the primary work container and durable navigation anchor.
- Keep `Home` as the triage and resume entry surface.
- Keep `Owner Library` and `Inbox` as explicit intake surfaces.
- Keep `Shared Review` as a scoped collaboration and review surface.
- Add `Scripts` and `Documents` as reference-resource surfaces with their own
  identities, not as arbitrary file trees.
- Use one stable grouped sidebar so users can always tell what kind of thing
  they are browsing.
- Let deeper workflows hand off into the correct mode or center instead of
  forcing every task to finish inside `Library`.

This is the correct Apple-grade foundation:

- the Mac app stays navigable
- object families remain legible
- project-first work remains central
- supporting resources stay accessible without flattening the product

## 3. Why This Matters

Without a real library-mode IA, `STSDirector` will drift toward one of three
bad shapes:

- a generic sidebar where projects, owner media, review artifacts, and
  documents all look equivalent
- a Finder-like content browser that leaks implementation storage concepts into
  product navigation
- a dashboard-plus-list hybrid where every destination partially duplicates the
  others

That failure mode looks like:

- Home cards, project rows, owner takes, and scripts all mixed in the same list
- intake state hiding inside browsing views
- scripts and documents treated like loose attachments without stable identity
- Shared Review pretending to be a project list
- exports, diagnostics, or live-session state leaking into the library shell as
  permanent clutter

The right model is:

- one stable `Library` shell
- clearly typed destinations
- explicit handoffs between navigation and execution
- consistent rules for search, selection, and inspection

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Director_Functional_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Browser_and_Workspace_Status_Model_v1.md`
- `08_STS_Director_macOS/STS_Home_and_Project_Browser_Interaction_Spec_v1.md`
- `08_STS_Director_macOS/STS_Owner_Library_Browser_and_Inbox_Spec_v1.md`
- `08_STS_Director_macOS/STS_Import_and_Reference_Media_Mode_Spec_v1.md`
- `03_Media_Library/STS_Media_Library_Review_and_Permissions_Spec_v1.md`
- `05_Script_and_Teleprompter/STS_Script_and_Teleprompter_Domain_Spec_v1.md`
- `05_Script_and_Teleprompter/STS_Script_Packaging_and_Distribution_Policy_v1.md`

It turns those domain and workflow laws into one navigation model:

- what the sidebar contains
- which surfaces are peers versus handoffs
- how typed browsing stays clear
- how reusable script and document resources fit without becoming filesystem UI

## 5. Foundational Vocabulary

## 5.1 Library mode

The default navigation domain in `STSDirector` for browsing, triage, intake,
review entry, and reference-resource discovery.

## 5.2 Destination

A stable first-class navigation surface in `Library` mode with one primary job.

## 5.3 Project surface

A destination whose main job is entering, finding, or triaging project work.

## 5.4 Intake surface

A destination whose main job is discovering owner-side candidates, transfer
state, or project-adoption decisions.

## 5.5 Review surface

A destination whose main job is exposing scoped review artifacts, notes, and
advisory collaboration context.

## 5.6 Resource surface

A destination whose main job is exposing reusable scripts or supporting
documents without pretending they are raw local files.

## 5.7 Handoff surface

A specialized mode or center outside `Library` that should be entered when the
user moves from navigation into active execution.

Examples:

- `Edit`
- `Voice Over`
- `Live`
- `Export and Archive Center`

## 6. Product Laws

## Law 1: Library mode is a navigation architecture, not a storage tree

The product should expose work families and decisions, not raw folder topology.

## Law 2: Projects stay central

Most serious work in `STSDirector` should still converge on project context even
when it starts from Home, intake, scripts, or review.

## Law 3: Intake remains distinct from project browsing

`Owner Library` and `Inbox` should not be collapsed into `Projects` just because
all three may eventually feed project work.

## Law 4: Shared Review remains scoped

Review artifacts and notes may connect to projects, but they must not masquerade
as project truth or owner source truth.

## Law 5: Scripts and documents are resources, not generic files

They need durable identity, preview, version, and attachment rules rather than a
raw Finder-like tree.

## Law 6: Sidebar groups stay small and stable

Users should not have to rediscover the app’s navigation categories every time
new features appear.

## Law 7: Search must preserve family boundaries

If search ever spans multiple destinations, results must remain clearly grouped
by type instead of flattening projects, takes, scripts, documents, and review
artifacts into one ambiguous list.

## Law 8: Specialized work should hand off instead of bloating Library mode

Editing, Live control, Voice Over execution, export operations, and archive
operations should keep their own deeper workspaces.

## 7. Recommended Navigation Architecture

`Library` mode should start with one grouped sidebar.

Recommended first grouped structure:

1. `Start`
   - `Home`
2. `Work`
   - `Projects`
3. `Intake`
   - `Owner Library`
   - `Inbox`
4. `Review`
   - `Shared Review`
5. `Resources`
   - `Scripts`
   - `Documents`

Important rules:

- destination labels should be stable
- badge counts should be sparse and meaningful
- groups should reflect object families, not implementation teams
- destinations should remain typed even if a future unified search exists

## 8. Destination Roles

Each destination needs one primary job and a clear non-job.

## 8.1 Home

Primary job:

- triage and resume

It should show:

- high-signal cards
- blocked or active work
- recent and pinned re-entry points

It should not become:

- the exhaustive browser for all projects
- a log stream
- a mixed queue for every object family

## 8.2 Projects

Primary job:

- durable project browsing and entry

It should show:

- project rows
- project filters
- project activity and status
- compact inspection

It should not show:

- owner-side source candidates as peer rows
- raw script and document resources as if they were projects

## 8.3 Owner Library

Primary job:

- metadata-first discovery of owner-side source candidates

It should show:

- candidate source items
- freshness and availability
- pull eligibility
- whether a candidate is already in Director

It should not become:

- a project list
- a backup browser
- a general-purpose review surface

## 8.4 Inbox

Primary job:

- intake decisions, transfer monitoring, and exception resolution

It should show:

- newly arrived items
- active pulls
- ready-for-project items
- blocked or failed intake states

It should not become:

- a permanent library
- a shadow project browser

## 8.5 Shared Review

Primary job:

- scoped review artifacts, notes, and advisory collaboration state

It should show:

- review packages
- reviewer annotations or notes later
- attachment and project relationship
- review scope and expiry where relevant

It should not become:

- owner-source discovery
- project master truth
- the catch-all place for exports or archives

## 8.6 Scripts

Primary job:

- browse and manage canonical script resources and versioned script truth

It should show:

- script identity
- current usable revision
- usage context across sessions or projects later
- readiness for binding, packaging, or attachment

It should not become:

- a teleprompter-only surface
- a dump of transient session text
- a raw document folder

## 8.7 Documents

Primary job:

- browse and manage supporting non-script reference resources

It should show:

- document identity
- document class
- relationship to projects, sessions, or packages later
- version or revision context where meaningful

It should not become:

- a replacement for project-local notes panels
- arbitrary local-disk browsing
- a place where scripts lose their stronger typed identity

## 9. Sidebar Grammar

The sidebar should communicate what family of work the user is entering before
they even read the content view.

Recommended rules:

- `Home` is always singular and near the top
- `Projects` is the only exhaustive project navigation destination
- `Owner Library` and `Inbox` remain adjacent because both are intake-related
- `Scripts` and `Documents` remain grouped as reusable resources
- `Shared Review` remains visually distinct from both `Projects` and intake

Avoid:

- nesting dozens of dynamic children in the sidebar
- placing every recent project as a sidebar child
- showing raw filesystem roots
- letting one object family borrow another family’s iconography or row grammar

## 10. Search and Filtering Model

The initial product should prefer scoped search and filters.

Recommended first posture:

- `Projects` search searches projects
- `Owner Library` search searches owner candidates
- `Scripts` search searches scripts
- `Documents` search searches supporting documents
- `Inbox` and `Shared Review` search later if needed

If future library-wide search exists, it must:

- group results by family
- label each group clearly
- keep row grammar family-specific
- preserve source destination identity

Do not:

- flatten all result families into one mixed list
- let project filters affect owner-library results
- let search hide whether the item is local, indexed-only, review-scoped, or
  reusable

## 11. Selection and Inspector Behavior

`Library` mode should reuse the shared inspector grammar where it helps, but the
selection model must stay destination-aware.

Recommended rules:

- selection should reveal family-appropriate detail, not generic metadata sludge
- `Projects` selection uses project summary and health
- `Owner Library` selection uses intake and pull context
- `Shared Review` selection uses review scope and attachment context
- `Scripts` selection uses version, scope, and packaging context
- `Documents` selection uses type, relation, and attachment context

Important rule:

- cross-family multiselect should not exist in the first serious version

## 12. Cross-Surface Handoff Rules

`Library` mode should help the user reach the next right workspace without
pretending to complete every workflow itself.

Recommended handoffs:

- `Home` -> `Projects`, `Live`, `Voice Over`, `Export and Archive Center`
- `Projects` -> project workspace, diagnostics, Edit, Voice Over, Center views
- `Owner Library` -> `Inbox`, project creation, or materialization flow
- `Inbox` -> project workspace or repair flow once ready
- `Shared Review` -> project attachment, review detail, or delivery context
- `Scripts` -> session binding, package creation, or project attachment
- `Documents` -> project attachment, session companion packaging, or preview

Important rule:

- the destination that discovers an item does not need to be the same surface
  that executes the deeper workflow

## 13. What Does Not Belong In Library Mode

`Library` mode should link to these things, not absorb them:

- full edit timeline work
- full Voice Over recording and comp workflow
- live session control workspace
- export queue operations
- archive restore execution
- global admin and trust operations

This keeps navigation calm and lets expert workflows deepen in the right place.

## 14. Relationship to Storage and Filesystem Reality

The app may manage files, packages, caches, and archives underneath, but
`Library` mode should not present those storage details directly as primary
navigation.

Important rules:

- managed object identity outranks path identity
- project membership outranks file location for project work
- resource surfaces expose typed metadata, not arbitrary directory trees
- backup or archive locations should never appear as ordinary library roots

## 15. Phase Delivery

## Phase 1

- freeze the destination set and grouping model
- freeze Home versus Projects versus intake boundaries
- freeze Scripts and Documents as distinct resource surfaces
- freeze handoff posture to deeper modes and centers

## Phase 2

- add richer badges and smart collections where justified
- add grouped cross-library search later
- add stronger usage and relationship summaries for scripts and documents

## Phase 3

- add user-defined collections or saved views later
- add deeper linking across resources, review, and project usage later
- add more intelligent recommendations later

## 16. Final Recommendation

Lock this now:

- `Library` mode is one grouped navigation architecture
- `Projects` stays the durable project truth entry point
- `Home` stays the triage and resume entry surface
- `Owner Library` and `Inbox` stay intake-specific
- `Shared Review` stays scoped
- `Scripts` and `Documents` stay typed resource surfaces
- search, sidebar grammar, and inspectors must preserve family boundaries

If `STSDirector` gets this right now, the Mac app can grow into a serious
workstation without ever turning into a confused file browser or a bloated
command center.

## 17. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Script_and_Document_Library_Interaction_Spec_v1.md`

Reason:

- the broader `Library` shell is now defined, so the next unresolved seam is
  how `Scripts` and `Documents` behave as typed resource surfaces, how they
  differ from project attachments, and how they hand off into session, project,
  and package workflows

End of document.
