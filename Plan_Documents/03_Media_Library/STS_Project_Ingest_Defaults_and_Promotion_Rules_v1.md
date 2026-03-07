# STS Project Ingest Defaults and Promotion Rules

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how media, review artifacts, and supporting documents should land inside `STSDirector` projects by default, and when those items must be explicitly promoted before they are treated as real editable project source.

It answers:

1. What "adding to a project" should mean across owner pull, local import, shared review, and document lanes
2. Which landing modes should exist before an item becomes full project source
3. How different project types should default their ingest behavior
4. When an attached item must be promoted before editing, export, or archive
5. How lineage, audit, and user messaging should stay clear
6. How future pro-capable workflows can expand without breaking the product foundation

This is a product and systems-boundary spec.
It is not an implementation ticket list.

## 2. Core Decision

Recommendation:

- Treat project ingest as an explicit policy step between discovery and real project membership.
- Do not equate browsing, indexing, or review visibility with editable project adoption.
- Default owner pull and local media import toward managed project source once validation and materialization succeed.
- Default shared review artifacts toward attached review state, not hidden source-master adoption.
- Default supporting docs toward project-document attachment, not media-source import.
- Require explicit promotion whenever an item changes class from review attachment or light reference into editable project source.

This is the correct Apple-grade foundation:

- project truth stays honest
- review scope stays bounded
- source provenance stays clear
- advanced workflows can grow without turning ingest into guesswork

## 3. Why This Matters

Without strong ingest defaults, the Mac product will collapse into ambiguous behavior fast.

That failure mode looks like:

- a browsed library item silently becoming project source
- a review proxy being edited as if it were the original take
- supporting docs mixed into source-media rules
- imports landing in different classes depending on which screen initiated them
- project archive including attachments that were never truly adopted
- users not understanding what is durable, editable, or export-worthy

The right model is:

- discovery is not membership
- attach is not adopt
- promotion is explicit
- project type influences defaults without changing core laws
- every transition preserves lineage and audit history

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Owner_to_Director_Media_Pull_Model_v1.md`
- `STS_Pull_Eligibility_and_Backpressure_Policy_v1.md`
- `STS_Mac_Materialization_and_Storage_Tiering_Policy_v1.md`
- `STS_Project_and_Asset_Management_Spec_v1.md`
- `STS_Import_and_Reference_Media_Mode_Spec_v1.md`
- `STS_Project_Template_and_Derived_Artifact_Spec_v1.md`

It turns those boundary rules into product-default behavior:

- what happens when the user says "add this to my project"
- what class the item receives first
- when the system must ask for promotion instead of assuming it
- which items count as editable source, review attachment, or supporting context

## 5. Product Laws

## Law 1: Browsing is never project membership

An item discovered in Owner Library, Inbox, search, or review surfaces is not part of a project until an explicit ingest action succeeds.

## Law 2: Default landing class must be deterministic

The same ingest intent should produce the same initial project class every time for a given item type and source lane.

## Law 3: Editable source requires managed adoption

If an item is going to drive real editing, export, or archive truth, it must land as or be promoted into managed project source.

## Law 4: Shared review is not source by default

Shared review artifacts may attach to a project for review, discussion, comparison, or select context, but they must not silently become primary editable source.

## Law 5: Supporting docs are not media assets

Scripts, PDFs, notes, briefs, shot lists, and coaching docs should attach as project documents unless the product explicitly models a different typed class.

## Law 6: Promotion changes meaning and must be explicit

If an item moves from attached review or light reference into editable project source, that change must be deliberate, lineage-preserving, and auditable.

## Law 7: Project defaults may vary, but laws do not

An `AuditionProject` may default differently than a `VoiceOverProject`, but the system still must respect explicit membership, truthful source class, and auditable promotion.

## Law 8: Backup roots remain outside project ingest

Private backup repositories, including iCloud Drive backup roots, must never appear as normal ingest sources or implicit project sources.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Ingest intent

The user-facing action that declares what the user wants to do with an item.

Recommended intents:

- `attachForReview`
- `addToProjectSource`
- `importAsSupportingDoc`
- `promoteToEditableSource`

## 6.2 Landing mode

The initial project class assigned after ingest succeeds.

Recommended landing modes:

- `projectManagedSource`
- `projectReviewAttachment`
- `projectSupportingDocument`
- future `projectLinkedReference`

## 6.3 Promotion

The explicit transition from one project class to a stronger or more durable class, most importantly from review attachment into editable source.

## 6.4 Project-ready

A truthful state meaning the item has completed whatever validation, transfer, and materialization steps are required for its current landing mode.

## 6.5 Source lane

The lane from which the item enters project ingest.

Recommended lanes:

- `ownerPull`
- `localImport`
- `sharedReview`
- `supportingDocImport`

## 6.6 Project source

A managed, project-trustworthy source item that may participate in real editing graphs, delivery prep, and archive selection.

## 6.7 Review attachment

A bounded project item visible for reference, review, feedback, or comparison, but not yet trusted as primary editable source.

## 6.8 Supporting document

A non-media or non-edit-source item that supports the project context, such as script, cue sheet, notes, or delivery brief.

## 7. Ingest Intents and Landing Modes

The first serious product foundation should use a small set of explicit actions with stable outcomes.

## 7.1 `Attach for Review`

Use when:

- the user wants a shared review artifact visible in the project
- the item is useful for notes, ratings, comparison, or coach context
- source adoption is not yet warranted

Default landing mode:

- `projectReviewAttachment`

Not allowed to imply:

- full source editability
- source-original archive inclusion
- silent replacement of existing project source

## 7.2 `Add to Project Source`

Use when:

- the user is pulling owner media for real editing
- the user imports local audio or video intended as working source
- the project needs a durable managed source item

Default landing mode:

- `projectManagedSource`

Requires:

- eligibility to pull or import
- successful staging or validation
- successful materialization into managed source

## 7.3 `Import as Supporting Doc`

Use when:

- the incoming item is a script, PDF, notes package, brief, cue sheet, or similar context object
- the item supports work without pretending to be a source clip

Default landing mode:

- `projectSupportingDocument`

## 7.4 `Promote to Editable Source`

Use when:

- a review attachment needs to become real editable source
- a previously lighter item class needs to enter the editing graph
- the user explicitly accepts the change in meaning and storage consequence

Default landing result:

- transition into `projectManagedSource`

Requires:

- valid source or promotable artifact lineage
- policy approval for that artifact type
- new managed materialization if the current item is only a review artifact or proxy

## 8. Source Lanes and Default Project Behavior

## 8.1 Owner pull

Examples:

- selected take from `STSCapture`
- session-selected clip set
- owner-owned audition media from the capture library

Default action:

- `Add to Project Source`

Default landing mode:

- `projectManagedSource`

Reason:

- owner pull exists to move real owned media into serious Mac work
- if the user chooses the pull for project use, the product should not strand it in attachment limbo

Important guardrails:

- metadata visibility alone is not enough
- pull eligibility must pass
- the item is not project-ready until staging and materialization complete

## 8.2 Local media import

Examples:

- locally stored video clip
- audio recording
- still image intended for reel or slate package

Default action:

- `Add to Project Source`

Default landing mode:

- `projectManagedSource`

Reason:

- local import for media typically means the user intends real project use
- managed-copy posture remains the safe V1 default

## 8.3 Shared review artifact

Examples:

- coach-visible review proxy
- scoped shared take preview
- previously shared review clip with notes

Default action:

- `Attach for Review`

Default landing mode:

- `projectReviewAttachment`

Reason:

- shared review is deliberately lower-trust and narrower-scope than owner source
- it should support review and decision-making first

Important guardrails:

- no hidden conversion to source
- editing controls that require true source must remain disabled or prompt for promotion
- archive and delivery flows should treat attached review as reference unless promoted

## 8.4 Supporting document import

Examples:

- script PDF
- scene notes
- delivery checklist
- shot plan
- coaching packet

Default action:

- `Import as Supporting Doc`

Default landing mode:

- `projectSupportingDocument`

Reason:

- documents are part of project context, not media-source truth

## 9. Project-Type Defaults

Project type should influence what the product recommends first, but not override source-class truth.

## 9.1 `AuditionProject`

Preferred defaults:

- owner pulls become `projectManagedSource`
- shared review clips attach for comparison and note context
- scripts and sides attach as supporting docs

Promotion posture:

- review attachments may promote to source when the owner explicitly wants them inside the edit graph

## 9.2 `ReelProject`

Preferred defaults:

- owner pulls and local imports become `projectManagedSource`
- shared review artifacts usually remain review-only references unless the user explicitly promotes
- supporting docs remain contextual

Promotion posture:

- stronger bias toward full source because reels are more edit-intensive

## 9.3 `VoiceOverProject`

Preferred defaults:

- local audio imports and in-app recordings become `projectManagedSource`
- scripts, cue sheets, and copy docs attach as supporting docs
- review artifacts attach only when they are truly review material, not production audio

Promotion posture:

- attachments should promote rarely; most meaningful media should enter as source from the start

## 9.4 `CoachingSessionProject`

Preferred defaults:

- shared review artifacts attach for session context
- scripts and notes attach as supporting docs
- only owner-approved selected items promote into source if the session evolves into real editorial work

Promotion posture:

- strongest bias toward attachment-first, source-later

## 10. Promotion Rules

Promotion must be explicit, narrow, and lineage-safe.

## 10.1 Allowed promotions

The first serious product foundation should support:

- `projectReviewAttachment` -> `projectManagedSource`
- future `projectLinkedReference` -> `projectManagedSource`

The system should not support vague or hidden sideways conversion.

## 10.2 Promotion prerequisites

Before promoting an item to editable source, the system should confirm:

- the item has stable identity and provenance
- the source or backing artifact is still accessible
- policy allows that artifact type to become source
- the target project can accept the item type
- storage and ingest constraints permit materialization

## 10.3 Promotion consequences

When promotion succeeds, the system should:

- create or bind a new managed source record
- preserve linkage to the prior attachment or reference record
- preserve any review notes and advisory feedback without rewriting them as source truth
- emit audit and lineage events
- expose the item to edit, export, and archive pathways appropriate to source media

## 10.4 Promotion failures

If promotion fails, the system should:

- keep the prior attachment intact
- explain the blocking reason
- avoid creating half-source ambiguous states

## 11. User-Facing Action Model

The product should speak in clear verbs instead of filesystem jargon.

Recommended user-facing actions:

- `Attach for Review`
- `Add to Project Source`
- `Import as Supporting Doc`
- `Promote to Editable Source`

Recommended behavioral rules:

- destructive or meaning-changing actions should require confirmation when ambiguity is high
- actions that only attach should not imply ownership or source durability
- the project UI should show the current class of each item

Recommended labels for item class:

- `Source`
- `Review`
- `Document`

## 12. Lineage and Audit Requirements

Every ingest action should preserve enough information to answer:

- where the item came from
- which ingest intent was chosen
- which landing mode was assigned
- whether later promotion occurred
- who initiated the action
- which project received the item
- whether the item is source, review, or document class

Minimum serious event families:

- ingest requested
- ingest admitted
- ingest materialized
- ingest attached
- promotion requested
- promotion succeeded
- promotion blocked

## 13. Phased Delivery

## Phase 1

Support:

- `ownerPull` -> `projectManagedSource`
- `localImport` -> `projectManagedSource`
- `sharedReview` -> `projectReviewAttachment`
- `supportingDocImport` -> `projectSupportingDocument`

## Phase 2

Add:

- explicit attachment-to-source promotion flow
- stronger project-type defaults and templates
- clearer archive and delivery eligibility indicators by class

## Phase 3

Add:

- future advanced linked-reference promotion paths
- collaboration-aware ingest policies
- smarter suggestion systems that recommend but never silently change source class

## 14. Final Recommendation

Lock the system around one simple truth:

- discovery is not membership
- review is not source
- docs are not clips
- editing requires managed source
- promotion must be explicit

That gives `STSDirector` the right ingest foundation for fast execution now and far more advanced workflows later without corrupting project truth.
