# STS Project Asset Browser and Source Organization Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the in-project asset browser for `STSDirector` and how it
should organize project-managed source, supporting documents, review
attachments, and derived artifacts once the user is inside real project work.

It answers:

1. What the project asset browser is for
2. How source, review attachments, supporting docs, and derived artifacts
   should differ inside a project
3. Which sections, groupings, filters, and row models should exist first
4. How the browser should relate to overview, timeline, Voice Over, and export
   work
5. How project assets should stay app-defined and lineage-aware instead of
   collapsing into filesystem UI
6. How the browser can scale into a more serious workstation without becoming a
   generic file navigator

This is the interaction contract for the in-project asset browser.
It is not a persistence schema or implementation task list.

## 2. Core Decision

Recommendation:

- Treat the project asset browser as a typed in-project source organization
  surface, not a generic file list.
- Keep `projectManagedSource`, `projectReviewAttachment`,
  `projectSupportingDocument`, and derived artifacts visibly distinct.
- Default the browser toward project-trustworthy managed source while still
  keeping supporting and review context reachable.
- Use sections and filters to preserve meaning rather than flattening all asset
  kinds into one anonymous bucket.
- Let the browser hand off into timeline, overview, Voice Over, review, and
  export workflows without pretending to be all of them at once.
- Keep provenance, ingest class, and health inspectable so the user always
  knows what kind of item they are acting on.

This is the correct Apple-grade foundation:

- project media stays legible
- ingest truth survives inside the project
- timeline and mode entry stay coherent
- the browser feels curated rather than filesystem-heavy

## 3. Why This Matters

Without a dedicated in-project asset-browser contract, the Mac app will drift
into one of three weak shapes:

- an editor bin that mixes source, review, docs, and exports with little
  semantic structure
- a Finder-like sidebar where path and folder happen to imply meaning
- a timeline-only workflow where project assets become hard to reason about
  outside clip insertion

That failure mode creates:

- review proxies mistaken for editable source
- supporting documents lost among media rows
- derived artifacts confused with source
- weak project-scale organization once projects grow

The right model is:

- one typed asset browser
- stable organization rules
- explicit project classes
- direct but disciplined handoff into deeper workspaces

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Project_Overview_and_First_Landing_Workspace_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`
- `08_STS_Director_macOS/STS_Editor_Timeline_and_Tooling_Spec_v1.md`
- `08_STS_Director_macOS/STS_Import_and_Reference_Media_Mode_Spec_v1.md`
- `03_Media_Library/STS_Project_Ingest_Defaults_and_Promotion_Rules_v1.md`
- `08_STS_Director_macOS/STS_Project_Detail_Inspector_Grammar_v1.md`

It turns project and ingest laws into one working browser:

- what belongs in the project browser
- how it is grouped
- what actions are safe by default
- how it relates to Edit, Voice Over, and review-aware work

## 5. Foundational Vocabulary

## 5.1 Project asset browser

The in-project surface for browsing and organizing all project-associated
assets, attachments, documents, and derived outputs.

## 5.2 Source section

The browser area showing `projectManagedSource` items trusted for real editing,
export, and archive selection.

## 5.3 Review section

The browser area showing `projectReviewAttachment` items that remain review
scoped and not yet primary editable source.

## 5.4 Supporting documents section

The browser area showing scripts, PDFs, notes, cue sheets, briefs, or other
`projectSupportingDocument` items.

## 5.5 Derived section

The browser area showing project-generated artifacts such as waveforms,
thumbnails, proxies, previews, or later exports, with source distinction
preserved.

## 5.6 Browser organization view

A stable grouping or filter state used to project the project’s assets.

## 6. Product Laws

## Law 1: Project browser organization is type-first, not path-first

The browser should show project meaning and lineage, not arbitrary folder
layouts.

## Law 2: Managed source stays primary

The items most trusted for real project work should remain the browser’s
default focus.

## Law 3: Review attachment is visible but semantically distinct

Review artifacts may appear in the project, but they must never masquerade as
ordinary project source.

## Law 4: Supporting documents are first-class project context

Scripts, cue sheets, notes, and briefs must be reachable without being mixed
into clip-only grammar.

## Law 5: Derived artifacts remain useful but secondary

The browser should expose derived outputs when they matter without teaching the
user that they are the same thing as source.

## Law 6: Browser actions must respect asset class

Insert, promote, attach, reveal, or review actions should differ according to
what the selected item actually is.

## Law 7: Import and ingest truth must survive inside the project

A user should be able to tell whether an item arrived through owner pull, local
import, review attachment, or supporting-doc import.

## Law 8: The asset browser serves workflows; it does not replace them

The browser launches work in Edit, Voice Over, review, and export spaces, but
should not absorb those spaces entirely.

## 7. Role of the Project Asset Browser

The in-project browser should help the user answer:

- what source is in this project
- what type of project item each thing is
- what is review-only versus edit-ready
- what supporting context exists
- what derived outputs are available
- what to do with the selected item next

It should not be:

- a backup browser
- a raw export finder
- the only place project meaning is visible

## 8. Recommended First Browser Organization

The first serious browser should support a stable organization model.

Recommended default sections:

1. `Source`
2. `Review Attachments`
3. `Documents`
4. `Derived`

Recommended optional projections later:

- by role
- by recency
- by media family
- by sequence usage

Important rule:

- the default view should preserve typed sections instead of flattening
  everything into one grid

## 9. Source Section

`Source` should be the default anchor for most projects.

Recommended contents:

- owner-pulled media now adopted into the project
- local media imports promoted into project source
- managed stills, audio, or video intended for real editorial or VO use

Recommended row fields:

- asset title
- media family
- duration or key size metadata
- source status chip
- usage summary later

Recommended default actions:

- reveal in project
- insert or add to timeline
- open in Voice Over context where relevant
- mark favorite or tag later

Important rule:

- only project-trustworthy source belongs here by default

## 10. Review Attachments Section

`Review Attachments` should keep project-visible review context available
without weakening source truth.

Recommended contents:

- `projectReviewAttachment` items
- attached review proxies
- retained review stills
- note packages and marker-linked review context later

Recommended row fields:

- review title
- family
- scope or attachment chip
- related source or session summary

Recommended actions:

- open review detail
- reveal linked project context
- promote to editable source when policy allows
- detach from project later where appropriate

Important rule:

- actions that enter serious editing should either be disabled or route through
  explicit promotion if the item is not yet true project source

## 11. Documents Section

`Documents` should keep contextual project material visible and organized.

Recommended contents:

- attached scripts
- cue sheets
- note bundles
- delivery briefs
- PDFs or other supporting docs

Recommended row fields:

- document title
- document class
- relationship summary
- optional status or attachment chip

Recommended actions:

- open or preview
- reveal related script or source context
- attach to workflow-specific spaces
- duplicate or version later

Important rule:

- documents should not borrow the same row grammar as source media clips

## 12. Derived Section

`Derived` should expose useful outputs without teaching the user that they are
new source.

Recommended contents:

- thumbnails
- waveforms
- proxies
- SmartFill outputs
- PiP variants
- conformed media later

Recommended row fields:

- artifact title
- artifact family
- lineage summary
- generation state or output chip

Recommended actions:

- preview
- reveal source relationship
- use in allowed workflows
- regenerate later where lawful

Important rule:

- exported deliverables and archive packages should primarily live in the
  Export/Archive Center even if project overview references them

## 13. Filters and Projections

The browser should allow focused work without losing semantic clarity.

Recommended first filters:

- asset class
- media family
- status
- favorites or tagged later

Recommended later projections:

- unused in current sequence
- recently added
- missing or degraded
- attached versus adopted

Important rule:

- filters should narrow within typed meaning, not erase it

## 14. Row and Grid Grammar

The browser may use list or grid presentation where appropriate, but the
underlying meaning should remain stable.

Recommended rules:

- media source may support thumbnail-first rows or grids
- documents may use denser list rows
- review attachments should show scoped chips
- derived items should show lineage-aware supporting text

Do not:

- use one visual grammar that makes clips, cue sheets, and review proxies look
  interchangeable

## 15. Relationship to Project Overview

Project Overview explains the project.
The asset browser organizes what the project actually contains.

Recommended rules:

- overview seeded-input cards should deep-link into the relevant browser section
- overview health cards should reveal the relevant browser filter when the issue
  is asset-related
- opening a project from overview into deeper work may land in the browser when
  asset organization is the likely next step

## 16. Relationship to Edit Workspace

The editor depends on the asset browser, but the browser should remain broader
than timeline insertion.

Recommended rules:

- source rows should support insert and audition actions
- browser selection should sync with inspector and preview where useful
- review and document sections should remain visible without pretending to be
  timeline bins
- editor mode should reuse the same project asset truth rather than creating a
  second hidden media browser

## 17. Relationship to Voice Over Workspace

Voice Over projects need their own emphasis without forking the model.

Recommended rules:

- VO-relevant audio source remains in `Source`
- scripts and cue documents remain in `Documents`
- derived takes or comp artifacts appear in `Derived`
- the browser should support VO workflows without becoming a private VO-only
  asset model

## 18. Health and Diagnostics in the Browser

Asset health should be visible where it affects action.

Recommended examples:

- missing source required for edit
- degraded review attachment
- unattached script expected by template
- derived artifact stale or absent

Recommended surfaces:

- compact status chips in rows
- issue summary near the section
- inspector detail for explanation and repair

Important rule:

- asset-browser diagnostics should link into repair or promotion flows, not
  become a noisy log

## 19. Inspector Relationship

The browser should pair with the shared project inspector grammar.

Recommended inspector emphasis by asset class:

- source: identity, status, provenance, usage, actions
- review attachment: scope, project relationship, notes context, promotion path
- document: class, attachment context, workflow relevance
- derived: lineage, generation state, safe actions

Important rule:

- the inspector should reinforce asset class distinctions instead of flattening
  them

## 20. Empty and Early States

The asset browser must still feel intentional in early or sparse projects.

Recommended examples:

- `No source media yet`
- `Add adopted media to begin editing`
- `No supporting documents attached`
- `Review attachments will appear here when added to the project`

Important rule:

- empty state messaging should reflect the current project type and likely next
  action

## 21. Phase Delivery

## Phase 1

- freeze typed browser sections
- freeze default row/action grammar by asset class
- freeze relationship to overview, editor, and Voice Over
- freeze diagnostics and inspector posture for the browser

## Phase 2

- add richer projections such as by sequence usage or recency
- add stronger tagging and favorite organization
- add better multi-select and batch actions later

## Phase 3

- add more advanced collections and saved views later
- add deeper role-aware and sequence-aware organization later
- add referenced-media depth only after managed behavior is proven

## 22. Final Recommendation

Lock this now:

- the in-project asset browser is typed and app-defined
- `Source`, `Review Attachments`, `Documents`, and `Derived` remain distinct
- managed project source stays primary
- review and document context stay first-class but semantically separate
- the browser launches workflows without replacing them

If `STSDirector` gets this right now, in-project organization can feel
professional and legible without reverting to a filesystem-shaped UI.

## 23. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Project_Asset_Inspector_and_Batch_Action_Spec_v1.md`

Reason:

- once the browser and section organization are defined, the next unresolved
  seam is the asset-detail action model itself: how selection, inspector depth,
  batch actions, promotion, detach, insert, and reveal behaviors should work
  consistently across source, review, docs, and derived items

End of document.
