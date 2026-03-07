# STS Mac Materialization and Storage Tiering Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `STSDirector` should materialize pulled or imported media on macOS and how that media should be separated into explicit storage tiers with different durability, cleanup, portability, and user-visibility rules.

It answers:

1. What "materialization" means on the Mac
2. Which storage tiers must exist for source, derivatives, review outputs, exports, and archives
3. How tiers relate to owner pull, managed import, shared review attach, and project adoption
4. Which tiers are durable versus regenerable
5. How cleanup, migration, repair, and archive should behave without corrupting project truth
6. How future pro features can scale without collapsing the storage model into Finder chaos

This is a product and systems-boundary spec.
It is not a filesystem implementation ticket.

## 2. Core Decision

Recommendation:

- Treat Mac-side materialization as an explicit conversion from transfer or import state into typed `STSDirector` storage tiers.
- Separate staged intake, managed source, working derivatives, retained review artifacts, delivery exports, archives, and transient cache into different product classes.
- Make the managed-source tier the authoritative Mac-side media basis for editing, while keeping other tiers clearly subordinate or derived.
- Require every materialized object to carry lineage, retention class, storage tier, and cleanup rules.
- Prefer explicit promotion between tiers over silent file movement.

This is the correct Apple-grade foundation:

- users can trust what is durable
- cleanup stays safe
- archive stays deliberate
- future advanced workflows stay explainable

## 3. Why This Matters

Without explicit storage tiers, `STSDirector` will drift into the usual creative-app failure modes:

- caches mistaken for deliverables
- review proxies mistaken for source masters
- exports mixed with working files
- cleanup deleting meaningful project state
- imported assets copied repeatedly without purpose
- archive and restore behavior becoming inconsistent

The right model is:

- one managed source truth on Mac
- clear derivative classes
- explicit retention and purge boundaries
- visible promotion rules
- no hidden filesystem folklore

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Owner_to_Director_Media_Pull_Model_v1.md`
- `STS_Pull_Eligibility_and_Backpressure_Policy_v1.md`
- `STS_Project_and_Asset_Management_Spec_v1.md`
- `STS_Project_Template_and_Derived_Artifact_Spec_v1.md`
- `STS_Import_and_Reference_Media_Mode_Spec_v1.md`

It turns those product rules into a concrete Mac storage policy:

- where new bytes land first
- when they become trustworthy
- where derivatives belong
- which things may be purged, retained, exported, or archived

## 5. Product Laws

## Law 1: Materialization is an explicit state change

An item becomes real Mac editing media only after controlled materialization into an allowed tier.

## Law 2: Managed source is the Mac-side truth for editing

Once owner media is adopted for real editing, the Mac should rely on a managed-source tier, not on staging bytes, review attachments, or backup roots.

## Law 3: Regenerable and retained outputs are different classes

Waveforms, thumbnails, render caches, review artifacts, delivery exports, and archives must not share one vague storage bucket.

## Law 4: Cleanup must respect tier meaning

A cleanup job may purge transient cache aggressively, but it must not silently remove managed source, retained review outputs, delivery outputs, or archive-critical data.

## Law 5: Promotion between tiers must be intentional

Moving an item from attached review artifact to managed source, or from working derivative to retained artifact, must be a policy-driven transition.

## Law 6: User-visible output should be narrower than internal storage

The user should see meaningful project assets and outputs, not every transient file the system creates internally.

## Law 7: Archive is a distinct durability decision

Archive is not just an older folder.
It is a deliberate packaging and retention state.

## Law 8: External backup roots are never product tiers

iCloud Drive backup repositories and other non-product storage roots must not become internal `STSDirector` storage tiers.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Materialization

The controlled act of committing transferred or imported media plus required metadata into `STSDirector` managed storage.

## 6.2 Storage tier

A bounded class of Mac-side storage with defined durability, lineage, visibility, and cleanup behavior.

## 6.3 Managed source

A materialized, trusted, app-managed Mac copy of owned media used as the basis for editing and retained project lineage.

## 6.4 Working derivative

A generated output that supports editing or preview workflows but is not itself the authoritative source nor necessarily a user-retained deliverable.

## 6.5 Retained artifact

A non-source output that should survive normal cleanup because it has project or review meaning.

## 6.6 Delivery output

A user-intended deliverable exported for external use.

## 6.7 Archive package

A preserved package of project state and selected assets intended for later restore or long-term retention.

## 6.8 Transient cache

A regenerable helper output whose loss should not destroy meaningful project state.

## 7. Required Storage Tiers

`STSDirector` should start with seven canonical storage tiers.

Recommended tiers:

- `intakeStaging`
- `managedSource`
- `workingDerivative`
- `retainedReviewArtifact`
- `deliveryOutput`
- `archivePackage`
- `transientCache`

## 7.1 `intakeStaging`

Purpose:

- receive transfer packages or imported bytes before full validation and adoption

Characteristics:

- temporary
- integrity-sensitive
- not project-ready by itself
- may be retried, resumed, or discarded safely if not yet adopted

Examples:

- partially received owner-pull payload
- package awaiting checksum validation
- staged original before materialization commit

## 7.2 `managedSource`

Purpose:

- hold the Mac-side source of truth for adopted editable media

Characteristics:

- durable
- immutable or source-preserving
- project-trustworthy
- portable within app-managed storage

Examples:

- pulled source take adopted into a project
- imported local media copied into managed storage
- promoted shared artifact when policy allows full adoption

## 7.3 `workingDerivative`

Purpose:

- support active editing, preview, and render preparation

Characteristics:

- regenerable in many cases
- tied to source and graph state
- may be cleaned under policy
- not the final deliverable by default

Examples:

- conformed edit proxy
- preview render
- SmartFill working output
- waveform and analysis sidecars where treated as derivable work product

## 7.4 `retainedReviewArtifact`

Purpose:

- preserve outputs or attachments that matter for review, approval, or collaboration

Characteristics:

- meaningful beyond a single editing session
- retained longer than cache
- not treated as source master

Examples:

- take review proxy retained for session history
- annotated coach review package
- approved internal preview retained for handoff

## 7.5 `deliveryOutput`

Purpose:

- hold user-intended exported deliverables

Characteristics:

- explicitly user-meaningful
- protected from routine cleanup
- versioned or named by export intent

Examples:

- audition export
- reel export
- voice-over delivery file
- client review package intended for sending

## 7.6 `archivePackage`

Purpose:

- hold archived project bundles and selected retained assets for restore or long-term preservation

Characteristics:

- deliberate creation only
- strongest durability expectations
- separated from active-edit working tiers

Examples:

- project archive snapshot
- packaged archive with manifests and retained outputs

## 7.7 `transientCache`

Purpose:

- hold aggressively regenerable helper data

Characteristics:

- disposable
- invisible by default
- first candidate for cleanup under pressure

Examples:

- render scratch data
- temporary thumbnails
- short-lived decode caches
- recovery-safe intermediate files

## 8. Tier Semantics

Each tier should answer four questions:

1. Is it durable
2. Is it project-meaningful
3. Is it user-visible by default
4. May cleanup purge it automatically

Recommended posture:

- `intakeStaging`: semi-durable until resolved, not user-meaningful by itself, limited visibility, purgeable after failure or adoption
- `managedSource`: durable, project-meaningful, visible through asset records, not auto-purgeable
- `workingDerivative`: mixed durability, usually not directly user-facing, conditionally purgeable
- `retainedReviewArtifact`: durable for retained window, project-meaningful, visible when relevant, not routine-purgeable
- `deliveryOutput`: durable, user-visible, not routine-purgeable
- `archivePackage`: durable, user-visible in archive surfaces, not routine-purgeable
- `transientCache`: non-durable, not project-meaningful, not directly visible, aggressively purgeable

## 9. Materialization Pipeline

Mac-side adoption should follow a clear tier transition.

Recommended order:

1. discovery or attach state outside project storage
2. `intakeStaging`
3. validation and integrity checks
4. `managedSource`
5. derivative generation into `workingDerivative`
6. optional promotion into `retainedReviewArtifact`, `deliveryOutput`, or `archivePackage`

Important rule:

- `intakeStaging` is not a long-term resting place

## 10. Relationship to Import Modes

Tiering must stay aligned with import mode.

## 10.1 `managedCopy`

Typical flow:

- ingest or pull
- `intakeStaging`
- `managedSource`
- derivative tiers as needed

## 10.2 `sharedReviewAttached`

Typical flow:

- attachment metadata and artifact access without immediate `managedSource` adoption
- if promoted for real editing, flow enters `intakeStaging` and then `managedSource`

## 10.3 Future `linkedExternal`

If added later:

- source reference stays external
- derivatives, retained review outputs, delivery outputs, and archives still live in app-managed tiers
- the external file itself does not become an internal tier

## 11. Relationship to Projects

Projects should not point directly to tier-internal paths as user truth.

Projects should reference:

- asset records
- artifact records
- manifests
- retention class
- current storage tier

That allows the app to:

- repair locations
- move internal files
- restore from archive
- purge caches safely

without corrupting project identity.

## 12. Cleanup and Pressure Rules

Cleanup must be tier-aware.

Recommended cleanup priority:

1. `transientCache`
2. safe-to-regenerate `workingDerivative`
3. resolved `intakeStaging`
4. stale non-retained review helpers
5. never auto-purge `managedSource`, `deliveryOutput`, or `archivePackage`

Important rule:

- pressure cleanup should never demote `managedSource` into "download later" ambiguity without explicit archive or offload policy

## 12.1 Storage pressure on Mac

Behavior:

- warn before adoption if hard thresholds are near
- clean transient and regenerable tiers first
- defer new materialization before risking partial adoption

## 12.2 Validation failure

Behavior:

- keep failed payload in bounded `intakeStaging` for diagnosis if policy permits
- do not promote into `managedSource`

## 12.3 Project closure

Behavior:

- working derivatives may be reduced
- retained review outputs, delivery outputs, and managed source remain according to policy

## 13. Visibility Rules

The product should expose storage meaning, not raw tier internals.

User-facing surfaces should emphasize:

- source asset
- review artifact
- export
- archive

The app may internally use more detailed tiers, but the user should not have to understand scratch-file internals to trust the system.

## 14. Promotion Rules

Promotion between tiers should be explicit.

Important promotions:

- `sharedReviewAttached` to `managedSource`
- `workingDerivative` to `retainedReviewArtifact`
- project deliverable to `deliveryOutput`
- active project snapshot to `archivePackage`

Important non-promotions:

- `transientCache` should not silently become retained output
- `intakeStaging` should not masquerade as imported media

## 15. Mobility and Portability Rules

Tiering should support app-managed movement without identity loss.

Recommended rules:

- internal storage locations may move without changing asset identity
- export location may differ from internal retained delivery record
- archive package may be copied elsewhere after creation, but the archive record should still know what was created and when

## 16. Backup and Restore Relationship

Mac storage tiers are not the same as capture-side backup tiers.

Recommended posture:

- internal `STSDirector` tiers may later participate in their own backup and restore strategy
- capture-side iCloud Drive backup remains separate
- restoring from archive is different from browsing active managed source

## 17. Diagnostics and Repair

The storage policy should enable honest repair workflows.

Examples:

- staging package failed validation
- working derivative missing and scheduled for regeneration
- retained review artifact missing and must be re-derived or restored
- archive manifest present but archive payload unavailable

The system should always know which tier an object belongs to and whether loss is fatal, recoverable, or expected.

## 18. Phased Delivery

## Phase 1

- canonical tiers
- `intakeStaging`, `managedSource`, `workingDerivative`, `transientCache`
- basic retained review and delivery output distinction
- tier-aware cleanup rules

## Phase 2

- stronger retained review artifact handling
- archive-package workflows
- richer diagnostics and storage summaries

## Phase 3

- future external-reference coexistence
- advanced offload or relocation strategies under the same tier contract
- enterprise archival and restore policy extensions

## 19. Final Recommendation

Lock this now:

- `STSDirector` should materialize media into explicit storage tiers, not an ambiguous project folder soup
- `managedSource` is the Mac-side truth for editable owned media
- staging, working derivatives, retained review artifacts, delivery outputs, archives, and transient cache must remain distinct
- cleanup must be tier-aware and conservative around durable meaning
- promotion between tiers should be deliberate and auditable

If STS gets this boundary right now, Mac ingest, editing, cleanup, and archive can scale into a serious pro workflow without losing trust or turning storage into a permanent source of bugs.
