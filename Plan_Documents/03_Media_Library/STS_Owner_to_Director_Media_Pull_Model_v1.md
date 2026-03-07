# STS Owner to Director Media Pull Model

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how an owner should move media from `STSCapture` on iPhone or iPad into `STSDirector` on macOS for real editing, project work, and long-term Mac-side management.

It answers:

1. How the owner's Mac should discover capture-side media
2. What "pull" means versus review sharing or backup restore
3. Which artifacts may be attached, promoted, or fully imported
4. How selected takes move into Mac projects
5. How security, lineage, and storage boundaries should hold during transfer
6. How the system can later scale into faster and more pro-capable transfer paths without changing the core contract

This is a product and systems-boundary spec.
It is not a repo implementation ticket list.

## 2. Core Decision

Recommendation:

- Treat owner-to-director transfer as an explicit app-mediated pull workflow, not as direct browsing of iCloud Drive backup folders.
- Sync metadata first, then let the owner request selected asset pulls into `STSDirector`.
- Keep pulled media under `STSDirector` managed storage and project lineage once it enters real Mac editing workflows.
- Keep review sharing, backup restore, and owner asset pull as three distinct lanes.
- Support future faster local peer or staged cloud transfer under the same product contract, without changing the permission model.

This is the correct Apple-grade foundation:

- private backup remains private
- shared review remains scoped
- owner editing uses explicit managed import

## 3. Why This Matters

If the Mac simply "sees whatever is in the iPhone backup folder," the product will become fragile fast.

That failure mode looks like:

- backup folders mistaken for active library truth
- unclear ownership between source and proxy
- stale or partial iCloud placeholders treated as real source
- no trustworthy transfer status
- no clean revocation boundary between owner workflows and coach workflows
- poor lineage once editing begins

The right model is:

- owner library truth on capture side
- metadata visibility on the owner's Mac
- explicit pull into managed Mac storage
- clear distinction between review attach and real source import

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Media_Library_Review_and_Permissions_Spec_v1.md`
- `STS_Project_and_Asset_Management_Spec_v1.md`
- `STS_Import_and_Reference_Media_Mode_Spec_v1.md`
- `STS_Project_Template_and_Derived_Artifact_Spec_v1.md`
- `STS_Capture_Functional_Spec_v1.md`

It expands one specific boundary already implied elsewhere:

- owner Mac access should be real and useful
- coach access should remain scoped and revocable
- backup infrastructure should remain outside the product browsing model

## 5. Foundational Vocabulary

These terms should be locked now.

## 5.1 Owner capture library

The authoritative owner library on `STSCapture`.

It contains:

- source takes
- canonical take metadata
- owner ratings and selects
- session relationships
- backup and upload state

## 5.2 Director library index

The metadata view that allows the owner's Mac to discover capture-side items without downloading all source media.

## 5.3 Pull request

An explicit owner action requesting that one or more assets become available to `STSDirector`.

## 5.4 Pull job

A tracked transfer workflow that prepares, moves, validates, and materializes requested assets for Mac use.

## 5.5 Transfer package

The bounded package of media plus metadata used to satisfy a pull request.

It may contain:

- source asset
- edit proxy
- thumbnails
- waveform or analysis sidecars
- metadata manifest

## 5.6 Materialization mode

The way a pulled item appears on the Mac.

Recommended modes:

- `metadataOnly`
- `sharedReviewAttached`
- `managedCopy`

## 5.7 Source grade

The quality class of the pulled media payload.

Recommended grades:

- `reviewProxy`
- `editProxy`
- `sourceOriginal`
- future `mezzanine`

## 5.8 Promotion

The explicit action that converts a lightweight attached or indexed item into a managed Mac asset with project lineage.

## 6. Product Laws

## Law 1: Backup is never the active pull API

The owner's iCloud Drive backup repository must not be the mechanism by which `STSDirector` discovers or browses active source media.

## Law 2: Metadata first, payload second

The Mac should discover candidate assets through indexed metadata first, then pull only what the owner chooses.

## Law 3: Pull is explicit

The owner should choose which take, session, selection set, or project payload enters the Mac.

## Law 4: Real editing requires managed materialization

Once an asset is brought into Mac editing workflows, it should become a `managedCopy` inside `STSDirector`.

## Law 5: Coach review is not owner pull

An external coach or reader never gets owner-pull semantics just because they can see shared review artifacts.

## Law 6: Transfer must preserve provenance

Every pulled asset must retain enough lineage to answer:

- which capture device created it
- which session and take it came from
- what its original identity and checksum were
- whether the Mac copy is source, proxy, or review-derived

## Law 7: Partial transfer must be honest

The Mac should never present a half-transferred or placeholder source as fully available for serious editing.

## Law 8: Future acceleration cannot change the trust model

Whether the transfer uses cloud staging, direct peer assist, or a later local-network accelerator, the product contract should remain the same.

## 7. Role Boundaries

This model only grants pull authority to the correct role classes.

## 7.1 Owner on their own Mac

May:

- browse owner library metadata
- request selected pulls
- import selected captures into Mac projects
- promote chosen items into managed Mac assets

May not by default:

- browse raw backup folders inside the app
- rely on backup storage as live project truth

## 7.2 External coach or reader

May:

- see scoped shared review artifacts
- attach notes, advisory ratings, and other allowed review metadata

May not:

- browse owner library metadata outside share scope
- request owner source pulls
- convert live review access into hidden library access

## 7.3 Delegated editor later

Future elevated workflows may allow a trusted collaborator to receive explicit project-shared pulls.

That should be a separate collaboration policy.
It should not be the default owner-to-director path.

## 8. Three Different Lanes

The product should separate these lanes clearly.

## 8.1 Lane A: Review attach

Use when:

- a coach or owner is only inspecting post-take review artifacts

Behavior:

- artifact appears as `sharedReviewAttached`
- no assumption of source-master authority
- limited retention and visibility scope

## 8.2 Lane B: Owner metadata browse

Use when:

- the owner opens `STSDirector` and wants to see what exists in capture history

Behavior:

- Mac receives metadata and thumbnails or lightweight index artifacts
- no full source payload is pulled yet
- user can search, filter, inspect, and decide what to bring in

## 8.3 Lane C: Owner project pull

Use when:

- the owner chooses specific assets, selections, sessions, or collections to edit on Mac

Behavior:

- `STSDirector` creates a pull job
- requested assets are transferred under app control
- successful results become `managedCopy`
- project lineage starts immediately

These lanes must not be blended into one ambiguous library mode.

## 9. Recommended V1 Model

V1 should support:

1. owner library metadata index on Mac
2. selective pull of chosen takes or selected sets
3. managed copy creation on successful import into `STSDirector`
4. shared review attach for non-owner coaching surfaces

V1 should not support:

- automatic mirror of every owner take onto the Mac
- direct browsing of backup directories
- broad background full-resolution replication of the entire iPhone library
- external coach pull of owner source media

This keeps the first serious Mac foundation reliable and understandable.

## 10. Discovery Model

The owner's Mac should not begin by downloading every file.
It should begin with an index.

## 10.1 Director library index contents

Recommended index fields:

- `assetID`
- `sessionID`
- `takeID`
- `captureDate`
- `deviceID`
- `duration`
- `orientation`
- `resolution`
- `codec summary`
- `ownerSelectionState`
- `rating summary`
- `script or role references`
- `upload or availability state`
- `thumbnail reference`
- `pullEligibility`

## 10.2 Index behavior

The index should allow:

- search
- filtering by project, role, date, tag, selection state, or session
- inspection without full transfer
- explicit batch selection for pull

## 10.3 Index truth

The index is discovery truth for the Mac.
It is not the editable source asset itself.

## 11. Pull Intents

The owner should be able to start different pull intents.

Recommended intents:

- `inspectOnMac`
- `prepareForEdit`
- `promoteSessionToProject`
- `pullSelectedTakes`
- future `archiveToMac`

The intent should shape:

- which payload grade is needed
- whether a project is created or reused
- what retention class is applied

## 12. Materialization Rules

## 12.1 `metadataOnly`

Use when:

- the asset has only been indexed
- no payload is local yet

Allowed actions:

- inspect metadata
- view thumbnail
- queue pull

## 12.2 `sharedReviewAttached`

Use when:

- a scoped review artifact is available
- the asset is not yet a Mac source master

Allowed actions:

- review
- annotate
- optionally promote later if policy allows

## 12.3 `managedCopy`

Use when:

- the owner intentionally pulled the asset for editing or durable Mac-side project use

Required behavior:

- local validation completed
- provenance stored
- asset becomes usable for timeline and render workflows
- generated proxies and derivatives stay under `STSDirector` lineage

## 13. Source Grade Rules

The pull system should separate why an asset is present from what grade of payload was delivered.

## 13.1 `reviewProxy`

Use when:

- lightweight review is enough

Typical consumers:

- coach session review
- owner quick inspection

## 13.2 `editProxy`

Use when:

- Mac needs faster inspection or early assembly before full source is ready

Typical consumers:

- preflight editing
- early timeline assembly

## 13.3 `sourceOriginal`

Use when:

- serious editing, finishing, or archival-grade managed import is required

This is the important grade for the real owner-to-director path.

## 13.4 Future `mezzanine`

Reserve for later:

- normalized high-quality intermediate source suitable for pro workflows or difficult original codecs

Do not require mezzanine in V1 if it slows down the foundation.

## 14. Transfer Architecture Contract

The product contract should stay stable even if transfer implementation evolves.

## 14.1 Stable contract

The stable contract is:

1. owner sees metadata
2. owner requests pull
3. system prepares transfer package
4. Mac validates payload and manifest
5. `STSDirector` materializes managed assets or attached artifacts
6. lineage and status are recorded

## 14.2 Acceptable transfer backends later

Potential implementations may include:

- app-managed cloud staging
- direct device-to-cloud upload then Mac fetch
- future same-network peer assist
- future nearby device acceleration

The UI and permission model should not depend on which backend fulfilled the job.

## 14.3 Forbidden shortcut

The product must not tell users to browse the private backup root as if it were the source library.

## 15. Pull Job Lifecycle

Recommended pull job states:

- `queued`
- `preparing`
- `awaitingSourceAvailability`
- `transferring`
- `validating`
- `materializing`
- `completed`
- `failed`
- `canceled`

## 15.1 Preparing

The system determines:

- asset eligibility
- requested grade
- available transfer path
- required metadata and sidecars

## 15.2 Awaiting source availability

Use when:

- the source device is offline
- the asset is not yet staged
- upload or hydration prerequisites are not satisfied

The Mac should show honest status, not fake completion.

## 15.3 Validating

Required checks:

- manifest present
- asset identity matches request
- checksum or digest where required
- payload completeness
- storage availability on Mac

## 15.4 Materializing

`STSDirector` writes the asset into managed storage, creates asset records, and places it into the target project or staging area.

## 16. Pull Scope Options

The owner should be able to request pull at several scopes.

Recommended scopes:

- single take
- selected takes in one session
- session package
- project promotion package
- future saved selection set

V1 should likely start with:

- single take
- selected takes
- session package

## 17. Project Integration

Owner pull should feel project-native, not like file wrangling.

## 17.1 Pull into existing project

Use when:

- the user already has an audition, reel, or voice-over project open

Behavior:

- pulled assets land in the target project's managed asset space
- provenance links back to capture origin

## 17.2 Promote session to project

Use when:

- a capture session becomes substantial enough to edit on Mac

Behavior:

- create new project from template
- pull selected or all session-relevant assets
- bring over notes, script references, owner selects, and lightweight review context where appropriate

## 17.3 Pull for later triage

Use when:

- owner wants assets available locally first, then to sort later

Behavior:

- assets enter a staging collection or inbox
- not every pull must immediately create a full timeline

## 18. Review Context During Pull

The pull should not lose surrounding creative context.

Recommended carry-forward metadata:

- take rating and owner select state
- session and slate data
- script role or section references
- live markers
- coach advisory notes where visible to owner
- timestamps and lineage references

This preserves value while keeping coach authority separate from owner authority.

## 19. Storage and Retention Rules on Mac

Once pulled, the Mac copy becomes part of `STSDirector` managed storage.

That means:

- source and derived items are tracked separately
- cache purge is different from managed-asset deletion
- removing an asset from a project is different from deleting the managed copy
- archive later is a separate workflow

The system should not treat pulled owner media as disposable temporary downloads unless the user explicitly chooses a lightweight review mode instead.

## 20. Security and Trust Rules

Owner pull is a privileged workflow and should require:

- authenticated owner account
- appropriate device trust posture
- scoped pull grants or tokens
- lineage and audit event generation

Future elevated cases may also require:

- local authentication for especially sensitive pulls
- policy checks for managed work or team-owned projects

## 21. Failure and Recovery Rules

Common failure classes should be first-class:

- asset not yet available
- source device offline
- insufficient Mac storage
- manifest mismatch
- checksum failure
- permission revoked or account mismatch
- pull canceled by owner

Required product posture:

- honest status
- resumable where safe
- no silent downgrade from `sourceOriginal` to proxy
- no phantom completed imports

## 22. Offline and Sync Considerations

The Mac should retain value when offline, but offline does not mean magical source access.

Rules:

- previously pulled managed assets remain usable offline
- metadata index may be stale but should be labeled accordingly
- new source pulls require whatever availability the chosen transfer path needs
- shared review access respects its own cache and revocation policy

## 23. Future Acceleration Paths

The foundation should leave room for better performance later without changing user mental models.

Later options may include:

- same-Wi-Fi peer acceleration
- nearby device negotiation
- smarter staged uploads
- selective proxy-first then source-later workflows

Those should improve speed, not redefine authority.

## 24. Non-Goals for This Phase

Do not build these into the first serious owner-pull system:

- full automatic mirror of every iPhone asset to every Mac
- Finder-style raw library browsing of backup storage
- implicit coach access to owner source media
- ambiguous mix of review proxies and source masters in one untyped grid
- advanced linked-reference import as the default owner path

## 25. Required Follow-On Specs

This document creates hard dependencies for follow-on planning:

1. `04_Realtime/STS_Command_Ack_and_Stale_Command_Policy.md`
2. `10_Security_and_Trust/STS_Admin_and_Audit_Event_Taxonomy.md`
3. future `03_Media_Library/STS_Capture_Library_Metadata_Index_Model.md`

Without those, the pull path will still lack some important behavioral precision.

## 26. Phased Delivery Guidance

## Phase P1: Discovery and selective owner pull

Must include:

- owner metadata index on Mac
- explicit selected-asset pull
- managed-copy materialization
- honest pull-job states
- carry-forward of key capture metadata and selection context

## Phase P2: Project-native pull and session promotion

Add:

- pull into existing project
- session-to-project promotion
- better batch selection and queue control
- source-availability diagnostics

## Phase P3: Accelerated and pro-capable transfer

Add:

- proxy-first then source-later strategies where useful
- peer-assisted acceleration
- richer delegated editor pull models
- stronger audit and team-policy controls

## 27. Final Recommendation

The right Mac foundation is not "sync the iPhone backup and let the Mac browse it."

It is:

- owner library truth on capture side
- metadata discovery on Mac
- explicit selected pull
- managed import into `STSDirector`
- review sharing kept separate
- provenance preserved end to end

If STS holds that line, the owner Mac workflow will feel powerful without breaking privacy, authority, or long-term reliability.
