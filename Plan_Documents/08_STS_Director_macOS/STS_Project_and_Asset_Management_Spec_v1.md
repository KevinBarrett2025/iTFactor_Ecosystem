# STS Project and Asset Management Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the project and asset management model for `STSDirector` on macOS.

It answers:

1. How work should be organized on the Mac
2. How projects, assets, proxies, exports, and review artifacts differ
3. What the Mac should import versus what it should merely browse
4. How owner media, shared review media, and local Mac projects stay separated
5. How lineage, permissions, retention, and archive should be modeled
6. How the system can scale into deeper collaboration and future industry-network products

This is a product and systems-boundary spec.
It is not a file-by-file implementation plan.

## 2. Core Decision

Recommendation:

- Build `STSDirector` around app-defined projects and app-defined asset records.
- Do not treat Finder folders, iCloud Drive backup folders, or ad hoc imports as the product’s source of truth.
- Keep source assets immutable and project state lineage-aware.
- Separate active projects, shared review bins, exports, archives, and private backup concerns.
- Start with a managed-library model for reliability, then add advanced referenced-media options later if justified.

This is the correct foundation for an Apple-grade media product.

## 3. Why This Matters

Without a strong project and asset model, the Mac app will drift into a fragile file browser with editing features attached.

That failure mode looks like:

- duplicate media everywhere
- unclear project ownership
- stale proxies
- review artifacts mixed with final exports
- broken links after files move
- no trustworthy lineage for notes, ratings, or deliverables
- weak foundations for future collaboration

The correct model is:

- projects are explicit
- assets are typed
- source and derived media are distinct
- sharing is scoped
- archive is deliberate
- provenance is auditable

## 4. Product Role in the Ecosystem

`STSDirector` project management sits between:

- `STSDomain`
- `STSStorage`
- `STSMediaGraph`
- `STSRenderCore`
- `STSSmartFillCore`
- `STSRealtime`
- `STSSecurity`
- future AI and indexing layers

It must unify four kinds of work:

- live coaching and review
- audition assembly
- reel editing
- voice-over and delivery packaging

The project system is the umbrella that keeps those workflows coherent instead of fragmented.

## 5. Foundational Vocabulary

These terms should be locked now.

## 5.1 Project

A project is the user-facing container for a body of work.

It owns:

- project identity
- project type
- participant references
- asset references
- edit state
- notes
- exports
- retention and archive status

## 5.2 Asset

An asset is a typed media or document object referenced by the system.

Examples:

- source take
- imported clip
- audio file
- script document
- transcript
- note document
- still image
- slate graphic

## 5.3 Artifact

An artifact is a derived item created from an asset or project.

Examples:

- thumbnail
- waveform
- SmartFill preview
- review proxy
- export render
- transcript version
- conformed media

## 5.4 Collection

A collection is a grouping view, not authority.

Examples:

- recent projects
- reels
- active coaching sessions
- smart collection by actor or tag

## 5.5 Review Bin

A review bin is a scoped collaboration surface for shared media and feedback.

It is not the owner’s full library.

## 5.6 Archive

An archive is a durable package of project state and selected assets intended for preservation or later restore.

Archive is not the same thing as active project browsing.

## 6. Hard Laws

## Law 1: App truth beats filesystem truth

The product’s authoritative understanding of projects and assets must come from app models, not arbitrary folder layouts.

## Law 2: Source assets are immutable

Original imported or captured source assets never get destructively rewritten by the project system.

## Law 3: Projects store references and lineage

Projects should point to assets and artifacts through stable identities and manifests, not by cloning everything into opaque folders without reason.

## Law 4: Shared review stays scoped

Shared review artifacts, coach notes, and advisory data must remain clearly separate from owner-private source libraries.

## Law 5: Backup is not the active library

Private backup layers, including iCloud Drive backup on the capture side, must never become the Mac product browser.

## Law 6: Import is explicit

If media enters a Mac project, the user should understand whether it is:

- imported into the managed library
- attached as shared review media
- exported from the project
- archived for later restore

## Law 7: Every asset needs provenance

Every asset and artifact should carry enough metadata to answer:

- where it came from
- when it was created
- which project references it
- whether it is source or derived
- what permissions apply

## Law 8: Delete is not one thing

The product must distinguish:

- remove from project
- revoke shared visibility
- delete local managed copy
- purge regenerable cache
- archive then remove

## 7. Project Types

The first serious Mac foundation should support multiple project types with one underlying model.

## 7.1 Audition Project

Purpose:

- assemble self-tape deliverables
- track selected takes
- manage slate, trims, SmartFill, and export profiles

## 7.2 Reel Project

Purpose:

- sequence multiple selected clips
- manage versions, selects, and polished outputs

## 7.3 Voice-Over Project

Purpose:

- record, comp, edit, and export voice-over sessions

## 7.4 Coaching Session Project

Purpose:

- retain a session history of notes, review artifacts, script references, and outcome metadata

This does not mean every live session becomes a heavyweight edit project by default.
It means the system can promote a session into a proper project when justified.

## 7.5 SmartFill Utility Job or Batch

Purpose:

- run focused SmartFill work under the same asset and lineage laws

This may begin as a lighter-weight job model, but it should still integrate with project and artifact records.

## 8. Core Spaces in STSDirector

The Mac app should expose several distinct spaces.

## 8.1 Home

Shows:

- recent projects
- pinned projects
- active sessions
- unfinished exports
- review requests

## 8.2 Project Browser

Shows:

- owned local projects
- synced project metadata the user has access to
- filters by project type, status, participant, and recency

## 8.3 Shared Review Bin

Shows:

- active or recently shared review artifacts
- session-scoped notes and coach markers
- advisory ratings

This is not a project browser replacement.

## 8.4 Asset Browser

Within a project, shows:

- project-referenced source assets
- imported supporting assets
- generated proxies and derived media as distinct views

## 8.5 Export and Archive Center

Shows:

- export jobs
- finished outputs
- archive packages
- restore points where supported

## 9. Recommended V1 Storage Posture

Recommendation:

- V1 should default to a managed-library model for active project media on macOS.
- The managed library should live in the app-controlled storage domain.
- The project database should track all asset identities and file locations explicitly.
- Referenced external media mode should be deferred until the managed path is trustworthy.

Why:

- easier reliability
- easier move/restore behavior
- stronger lineage
- fewer broken-link cases in the first serious release

Later, the product may add advanced referenced-media workflows for pro users, but that should not be the initial foundation.

## 10. Project Identity Model

Every project should include at minimum:

- `projectID`
- `projectType`
- `displayName`
- `ownerAccountID`
- `authorityDomain`
- `createdAt`
- `updatedAt`
- `lastOpenedAt`
- `status`
- `retentionState`
- `participantRefs`
- `scriptRefs`
- `primaryAssetRefs`
- `tagSet`
- `notesSummary`
- `exportSummary`

Recommended statuses:

- `draft`
- `active`
- `inReview`
- `readyForExport`
- `archived`

Recommended authority domains:

- `macLocal`
- `ownerCaptureImported`
- `sharedReviewScoped`
- future `teamShared`

## 11. Asset Identity Model

Every asset should include at minimum:

- `assetID`
- `assetKind`
- `originType`
- `ownerAccountID`
- `sourceAuthority`
- `createdAt`
- `importedAt`
- `checksum`
- `duration`
- `dimensions`
- `audioCharacteristics`
- `permissionScope`
- `retentionClass`
- `fileLocation`
- `artifactRelations`

Recommended asset kinds:

- `videoTake`
- `audioTake`
- `scriptDocument`
- `transcript`
- `stillImage`
- `noteDocument`
- `reviewProxy`
- `thumbnail`
- `waveform`
- `exportRender`
- `smartFillRecipe`
- `pipRecipe`
- `voiceOverComp`

Recommended origin types:

- `capturedOnOwnerDevice`
- `sharedReviewArtifact`
- `localImport`
- `generatedByDirector`
- `generatedBySmartFill`
- future `teamShared`

## 12. Source vs Derived Rules

The system must clearly distinguish:

- source assets
- working derivatives
- share artifacts
- final exports
- archive packages

Recommended behavior:

- source assets appear in source views
- proxies and thumbnails appear in derived views
- exports appear in delivery views
- archives appear in preservation views

Do not mix these into one ambiguous grid.

## 13. Import and Ingest Flows

The first serious product should support four main ingest paths.

## 13.1 Import from owner capture ecosystem

Use when:

- the same owner opens `STSDirector`
- capture-side projects or takes are explicitly made available

Behavior:

- import metadata first
- pull allowed assets or proxies intentionally
- preserve owner origin metadata
- never browse private iCloud backup folders directly

## 13.2 Promote shared review artifact into project

Use when:

- a coach or owner wants to turn a reviewed take into a real Mac project input

Behavior:

- explicit import action
- inherited review metadata preserved
- permission boundary recorded
- project notes link back to session context where appropriate

## 13.3 Local disk import

Use when:

- the user imports clips, audio, images, or docs from Mac storage

Behavior:

- import into managed library by default
- fingerprint and classify
- create thumbnails and waveforms as needed
- preserve original filename as metadata, not as authority

## 13.4 Generated-from-project ingest

Use when:

- the editor, SmartFill utility, or voice-over mode creates new derivatives

Behavior:

- store as artifacts with lineage back to project and source assets

## 14. Project Creation Flows

Recommended creation entry points:

- new audition project
- new reel project
- new voice-over project
- new project from selected review artifact
- new project from imported media set
- new project from template

Templates should be favored over blank generic starts whenever possible.

## 15. Project Workspace Behavior

Once inside a project, the system should present:

- project overview header
- asset browser
- timeline or content workspace
- notes and review panel
- inspector
- export and share actions

Project context should make it obvious:

- what kind of project this is
- which assets are source versus derived
- which items are shared-review artifacts versus local managed media
- which exports already exist

## 16. Search, Filter, and Organization

The project and asset system should support:

- project type filters
- tag filters
- participant filters
- recency filters
- status filters
- source-origin filters
- transcript and note search
- script and character search where relevant

Future AI indexing may enrich search, but the core metadata system must stand on its own first.

## 17. Notes, Ratings, and Annotations

Project records should be able to reference:

- owner notes
- coach notes
- live markers
- advisory ratings
- selection decisions
- export rationale

These should not be flattened into one untyped comment stream.

Use explicit annotation kinds with authorship and timestamps.

## 18. Permissions and Visibility

The project system must honor the already-locked library boundary model.

Key rules:

- owner-private source assets stay private unless explicitly shared
- shared review artifacts stay scoped
- importing a shared artifact into a local project does not automatically grant broader library access
- local Mac projects may contain references to shared materials without collapsing permission boundaries

Recommended visibility classes:

- `ownerPrivate`
- `sharedReview`
- `localManaged`
- `teamSharedFuture`
- `exportedExternal`

## 19. Versioning and Lineage

The project system needs lineage from day one.

Track at minimum:

- which project created an artifact
- which source assets feed an edit
- which export preset produced an output
- which review artifact came from which take attempt or session
- which notes and ratings informed later selection

This is mandatory if the product is going to become trustworthy and enterprise-worthy.

## 20. Export, Delivery, and Archive

Exports should be treated as delivery artifacts, not as source assets.

Recommended export concepts:

- audition delivery export
- reel export
- review proxy export
- voice-over delivery export
- archive package export

Recommended archive behavior:

- archive captures project metadata snapshot
- archive includes selected source references and required derivatives
- archive manifest is explicit
- restore path is planned, not implied

## 21. Deletion, Retention, and Cleanup

The product should separate:

- project deletion
- asset detachment from project
- artifact cleanup
- review-share revocation
- export cleanup
- archive retention

Do not implement one destructive "delete everything" action as the primary model.

Retention classes should eventually distinguish:

- temporary cache
- active working derivative
- retained review artifact
- long-term archive candidate

## 22. Diagnostics and Auditability

For a serious Mac product, project and asset operations need diagnostics.

Track events for:

- import start and completion
- failed ingest
- missing-file detection
- artifact generation
- export completion
- permission-restricted access attempt
- archive creation
- restore failure

These signals matter for support, trust, and enterprise posture.

## 23. Future Seams for Industry-Network Expansion

If the ecosystem later grows toward a product that mixes parts of IMDbPro, LinkedIn, Zoom, or WhatsApp-style network behavior, the project model should already be ready for:

- participant and company references
- opportunity or audition references
- conversation thread references
- shared review rooms
- role-based access on a project
- delivery-package history

Do not build the social network now.
Do build the asset and project model so it does not have to be reinvented later.

## 24. Phased Delivery Recommendation

## Phase PAM0. Schema and browser shell

Deliver:

- project model
- asset model
- Home and Project Browser shell
- basic project creation
- managed-library assumptions

## Phase PAM1. Reliable ingest and lineage

Deliver:

- local import
- owner-project import path
- shared review promotion
- artifact classification
- notes and annotation model

## Phase PAM2. Delivery and archive posture

Deliver:

- export center
- archive center
- retention controls
- missing-file and restore diagnostics

## Phase PAM3. Richer collaboration and organization

Deliver:

- smarter collections
- stronger participant and metadata filters
- future team-shared seams

## 25. Decisions To Lock Now

1. `STSDirector` should be project-first, not Finder-first.
2. V1 Mac media handling should default to a managed library.
3. Source assets stay immutable.
4. Shared review bins and owner-private libraries remain separate.
5. Importing into a project is explicit and lineage-aware.
6. Exports and archives are separate concepts from active media.
7. Every asset and artifact needs provenance and permission metadata.
8. The project model should reserve seams for future collaboration and industry-network expansion without trying to ship that social layer now.

## 26. Recommended Next Documents

After this spec, the highest-value adjacent documents are:

1. `09_STS_Capture_iOS_iPadOS/STS_Capture_Overlay_and_Remote_Approval_Spec.md`
2. `11_Test_Strategy/STS_Device_Validation_Runbook_and_Evidence_Pack.md`
3. `08_STS_Director_macOS/STS_Project_Template_and_Derived_Artifact_Spec.md`

