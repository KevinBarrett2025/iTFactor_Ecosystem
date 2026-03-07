# STS Capture Library Metadata Index Model

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the metadata index model that allows capture-side library truth to be discovered safely outside the authority device.

It answers:

1. What the capture library metadata index is
2. How it differs from the owner capture library, shared review layer, and private backup layer
3. Which entities and fields the index must expose
4. How the index should support search, selection, and owner-to-director pull flows
5. How freshness, privacy, scope, and eligibility should be represented
6. How the system can evolve without turning the index into a second hidden database of source truth

This is a product and systems-boundary spec.
It is not a repo implementation ticket list.

## 2. Core Decision

Recommendation:

- Treat the capture library metadata index as a thin, structured discovery layer over the owner capture library.
- Keep it metadata-first and non-authoritative for source payloads, while still rich enough to power browsing, filtering, selection, and pull planning on the owner’s Mac.
- Separate owner index visibility from shared review visibility.
- Make index entries stable, lineage-aware, privacy-bounded, and explicit about availability and pull eligibility.
- Never let the index become a disguised backup browser, automatic full-library mirror, or shadow editing database.

This is the correct Apple-grade foundation for discovery across devices.

## 3. Why This Matters

Without a clear metadata index model, STS will drift toward one of two bad outcomes:

- the Mac sees too little and owner-to-director workflows become clumsy
- the Mac sees too much and the system quietly becomes a second unbounded library with blurry truth boundaries

The right model is:

- authority truth remains on capture side
- backup remains separate
- shared review remains scoped
- the owner’s Mac gets a clean, searchable discovery index
- real editing still requires explicit pull and managed materialization

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Media_Library_Review_and_Permissions_Spec_v1.md`
- `STS_Owner_to_Director_Media_Pull_Model_v1.md`
- `STS_Project_and_Asset_Management_Spec_v1.md`
- `STS_Import_and_Reference_Media_Mode_Spec_v1.md`
- `STS_Capture_Functional_Spec_v1.md`

It defines the exact shape of the discovery layer implied by those specs.

## 5. Product Laws

## Law 1: The index is discovery truth, not media truth

The index may describe what exists, but it is not itself the source media library.

## Law 2: The index does not replace authority

Owner selection state, take truth, and live capture mutation remain authoritative on `STSCapture`.

## Law 3: The index must support the owner’s Mac without exposing private backup internals

The owner’s Mac should browse structured metadata, not filesystem backup roots or raw iCloud repository details.

## Law 4: Shared review scope stays separate

External coach or reader visibility must never be implemented by leaking owner-index entries outside their approved scope.

## Law 5: Index freshness must be explicit

If metadata may be stale, incomplete, or awaiting sync, the model should say so directly.

## Law 6: Pull eligibility must be modeled, not guessed

The Mac should know whether an item is eligible for owner pull and under what constraints.

## Law 7: The index should be rich enough for intent, but lean enough for trust

Store what is required for search, filter, sort, preview planning, and transfer planning.
Do not store unnecessary sensitive content or raw source payload details inline.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Capture library metadata index

A structured view of owner-capture entities and metadata that can be queried outside the authority device without moving full source media.

## 6.2 Index entry

A typed record in the index describing one discoverable entity.

## 6.3 Availability state

A bounded description of whether the underlying asset or session data is currently available for use or pull.

## 6.4 Pull eligibility

A bounded description of whether the owner may request a pull of the item into `STSDirector`.

## 6.5 Freshness state

A bounded description of how current the index entry is relative to authority truth.

## 6.6 Derived preview

A lightweight visual or metadata artifact used to support browsing without requiring source transfer.

## 6.7 Collection projection

A view-level grouping or rollup derived from entries, not a new source-of-truth entity.

## 7. Scope Boundaries

The index must clearly sit between four layers:

## 7.1 Owner capture library

Contains:

- authoritative take and session truth
- source payloads
- owner selection and rating truth
- local capture-side mutations

## 7.2 Capture library metadata index

Contains:

- typed discoverability records
- lightweight preview references
- search and pull-planning metadata
- sync and availability signals

## 7.3 Shared review layer

Contains:

- scoped review artifacts
- session review metadata
- coach-visible collaboration records

## 7.4 Private backup layer

Contains:

- backup sets
- manifests
- restore metadata

The index must not collapse these into one conceptual bucket.

## 8. Who Can See the Index

## 8.1 Owner on their own Mac

May:

- query owner library index entries
- search and filter owned takes and sessions
- inspect transfer eligibility
- plan selective pulls

## 8.2 Owner on their own iPhone or iPad

May:

- use the same core index model locally where helpful
- benefit from consistent filtering and grouping logic

## 8.3 External coach or reader

May not:

- receive the owner index by default

They may only receive:

- shared review records within approved scope

## 8.4 Delegated editor later

Future elevated collaboration may expose a project-scoped projection of some index fields.

That should be a separate sharing policy, not the default index model.

## 9. Recommended Index Entity Types

The index should be typed from day one.

Recommended entry families:

1. asset entry
2. take entry
3. session entry
4. selection-set projection
5. project-link projection

Not all must be first-class sync objects in V1, but they must exist conceptually.

## 9.1 Asset entry

Represents a captured media asset or related source-bearing object.

Use when:

- the system needs a stable media-centric view

## 9.2 Take entry

Represents the actor-meaningful take object tied to session context and selection state.

Use when:

- the user browses by performance and outcome, not raw files

## 9.3 Session entry

Represents a capture session or grouped recording event.

Use when:

- the user browses by audition session, coaching session, date, or scene context

## 9.4 Selection-set projection

Represents a derived grouping such as:

- selects
- favorites
- best-of-session
- final candidate takes

This should usually be a projection, not a brand new source-of-truth record type.

## 9.5 Project-link projection

Represents whether and how a capture-side item has already been linked or pulled into `STSDirector`.

This is important to avoid duplicate or confusing Mac ingest behavior later.

## 10. Canonical Entry Shape

All entry types should share a common envelope.

Recommended common fields:

- `entryID`
- `entryType`
- `ownerUserID`
- `captureDeviceID`
- `createdAt`
- `updatedAt`
- `freshnessState`
- `availabilityState`
- `pullEligibility`
- `privacyScope`
- `sourceTruthVersion`
- `lineageRef`
- `thumbnailRef` optional
- `previewRef` optional

This lets view models stay consistent without flattening everything into one giant payload.

## 11. Asset Entry Model

Recommended asset-entry fields:

- `assetID`
- `assetKind`
- `primaryTakeID` optional
- `sessionID`
- `captureDate`
- `duration`
- `resolution`
- `frameRate`
- `orientation`
- `codecSummary`
- `audioChannelSummary`
- `fileSizeEstimate`
- `hasSourceOriginal`
- `hasEditProxy`
- `hasReviewProxy`
- `smartFillState`
- `pipState` optional

Use asset entries for transfer planning and technical inspection.

## 12. Take Entry Model

Recommended take-entry fields:

- `takeID`
- `sessionID`
- `sceneOrRoleLabel` optional
- `slateState` optional
- `takeNumber`
- `captureDate`
- `duration`
- `ownerSelectionState`
- `ownerRating`
- `reviewSummary`
- `scriptAnchorRef` optional
- `markerSummary`
- `noteSummary`
- `qualitySummary` later
- `linkedAssetIDs`

Use take entries as the primary actor-meaningful browse surface.

## 13. Session Entry Model

Recommended session-entry fields:

- `sessionID`
- `sessionKind`
- `sessionTitle`
- `createdAt`
- `updatedAt`
- `takeCount`
- `selectedTakeCount`
- `scriptOrProjectRef` optional
- `remoteCoachingUsed`
- `sessionOutcomeSummary` optional
- `latestTakeRef`
- `participantSummary` owner-visible only where appropriate

Use session entries to support higher-level browsing and promotion into Mac projects.

## 14. Freshness Model

The index must state how current an entry is.

Recommended freshness states:

- `authoritativeLocal`
- `syncedCurrent`
- `syncedPossiblyStale`
- `pendingSync`
- `staleNeedsRefresh`

Guidance:

- `authoritativeLocal`: local to the authority device and current
- `syncedCurrent`: recently synchronized and believed current
- `syncedPossiblyStale`: usable for browse, but may lag latest truth
- `pendingSync`: local changes not yet reflected externally
- `staleNeedsRefresh`: do not trust for important decisions until refreshed

The owner Mac should render these honestly.

## 15. Availability Model

The Mac must understand whether the underlying item can actually be acted on.

Recommended availability states:

- `metadataOnly`
- `reviewAvailable`
- `editProxyAvailable`
- `sourceAvailable`
- `temporarilyUnavailable`
- `requiresOwnerDevice`
- `unavailable`

These are not the same as materialization modes.
They describe what the ecosystem can currently supply.

## 16. Pull Eligibility Model

Recommended pull-eligibility states:

- `eligible`
- `eligibleProxyOnly`
- `eligibleWithPreparation`
- `ineligibleSharedReviewOnly`
- `ineligiblePolicy`
- `ineligibleMissingSource`

These states should be explicit because they control how the owner Mac can plan work without surprise.

## 17. Privacy Scope Model

Recommended privacy scopes:

- `ownerOnly`
- `ownerSharedProjection`
- `sharedReviewOnly`
- `restrictedInternal`

The index should default to `ownerOnly` unless a specific projection is intentionally shared.

## 18. Lightweight Preview Strategy

The index should support lightweight browse experiences without becoming a media store.

Recommended preview surfaces:

- thumbnail
- poster frame
- duration
- technical summary
- selection badge
- review summary

Do not rely on full proxy fetch just to populate a browse grid.

## 19. Search and Filter Responsibilities

The index must support owner-relevant browsing behaviors.

Required query capabilities:

- search by session title, role label, scene label, tag, or note summary where allowed
- filter by date
- filter by selection state
- filter by session kind
- filter by availability
- filter by whether an item was already pulled to Mac
- sort by recency, duration, rating, or selection priority

This is why the index exists.

## 20. Relationship to Pull Workflows

The index should support owner pull, not replace it.

Required pull-planning fields:

- `pullEligibility`
- `availabilityState`
- `linkedProjectRefs`
- `lastPulledAt` optional
- `lastPullOutcome` optional
- `preferredPullIntent` optional

The index should help the owner answer:

- what is worth pulling
- what is already on the Mac
- what still needs source preparation

## 21. Relationship to Shared Review

Shared review should not reuse the owner index carelessly.

Recommended rule:

- owner index entries may generate or reference review projections
- coach-facing shared review objects must remain separately scoped
- a coach may see a review artifact derived from a take without gaining the owner’s full take index record

This protects the library boundary.

## 22. Relationship to Project and Asset Management on Mac

Once items are pulled into `STSDirector`, the Mac project system should retain a stable link back to the capture index.

Recommended link fields:

- `captureOriginTakeID`
- `captureOriginAssetID`
- `captureOriginSessionID`
- `captureIndexVersionAtPull`

This helps avoid duplicate imports and preserves provenance.

## 23. Sync and Refresh Model

The index should support intentional refresh, not silent chaos.

Recommended refresh triggers:

- owner opens `STSDirector`
- explicit manual refresh
- post-capture sync completion
- pull-job status change
- selection or rating change relevant to Mac browse flows

The system should prefer incremental refresh over full re-download where possible.

## 24. Mutation Rules

The index is mostly descriptive, not a general mutation surface.

Allowed mutation classes later may include:

- owner tags
- owner organizational metadata
- Mac-side "already reviewed" annotations if explicitly scoped

Not allowed:

- bypassing capture authority for take truth
- changing selection truth through index-only writes unless the authority contract explicitly supports it

## 25. Failure and Degraded-State Rules

The index must stay honest under failure.

Common failure classes:

- capture device offline
- sync incomplete
- metadata version mismatch
- thumbnail missing
- source prepared state unknown
- owner account mismatch

Required posture:

- stale or partial states are labeled
- search may continue on cached metadata where safe
- important actions such as pull respect eligibility and freshness
- the UI never pretends missing data is current truth

## 26. Audit and Event Expectations

The index model should generate audit-relevant events when:

- owner index refresh begins or completes where operationally important
- pull eligibility changes because of policy or availability
- metadata scope exposure changes
- delegated visibility is granted later

The index itself should remain lightweight, but not invisible.

## 27. Non-Goals for This Phase

Do not build these into the first serious index model:

- full-text search over every script body
- automatic whole-library source replication to the Mac
- coach-visible owner library index
- rich collaborative mutation through the index
- raw backup manifest browsing as a product feature

Those can come later if justified.

## 28. Required Follow-On Specs

This document creates hard dependencies for follow-on planning:

1. `04_Realtime/STS_Command_Capability_and_State_Matrix.md`
2. `10_Security_and_Trust/STS_Audit_Retention_and_Privacy_Policy.md`
3. future `08_STS_Director_macOS/STS_Owner_Library_Browser_and_Inbox_Spec.md`

The first two remain higher queue priority because the broader planning set already depends on them.

## 29. Phased Delivery Guidance

## Phase I1: Baseline owner discovery index

Must include:

- typed take, session, and asset entries
- freshness, availability, and pull-eligibility fields
- owner-only browse and filter support
- lightweight preview references

## Phase I2: Pull-aware Mac discovery

Add:

- linked-project projections
- richer batch selection support
- incremental refresh
- stronger stale-state diagnostics

## Phase I3: Enterprise-grade discovery and collaboration seams

Add:

- delegated project-scoped projections
- smarter quality and lineage summaries
- stronger policy-driven visibility controls

## 30. Final Recommendation

The capture library metadata index should be the disciplined discovery seam between `STSCapture` authority and `STSDirector` editing ambition.

That means:

- metadata-first
- typed and lineage-aware
- explicit freshness
- explicit availability
- explicit pull eligibility
- owner-scoped by default
- never a disguised backup browser

If STS holds that line, the Mac side will feel powerful and organized without undermining authority, privacy, or future reliability.
