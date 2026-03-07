# STS Import and Reference Media Mode Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `STSDirector` on macOS should handle:

- media import
- managed-copy workflows
- future linked-reference workflows
- source location trust
- relink and missing-media behavior
- the boundary between source assets, shared review artifacts, and private backups

It answers:

1. What the default import behavior should be
2. When media should be copied versus referenced
3. How a future external-reference mode should behave
4. What sources are allowed or forbidden
5. How linked media should interact with projects, artifacts, and exports
6. How the system can support pro workflows without undermining reliability

This is a product and systems-boundary spec.
It is not a file-by-file implementation plan.

## 2. Core Decision

Recommendation:

- Make managed import the default and only recommended V1 media mode for `STSDirector`.
- Defer advanced linked-reference workflows until the managed path is proven trustworthy.
- When linked-reference mode is added later, make it explicit, advanced, and tightly bounded.
- Never treat iCloud Drive backup roots or scoped review artifacts as general-purpose reference libraries.
- Keep all derived artifacts and exports under app-managed lineage, even when a future source asset is externally referenced.

This is the correct Apple-grade posture:

- safe by default
- explicit when risky
- pro-capable later
- never filesystem-chaotic

## 3. Why This Matters

Mac creative users often expect some form of referenced-media workflow.

But referenced media introduces failure modes immediately:

- broken links
- removable-drive surprises
- iCloud placeholder confusion
- stale edits against moved or renamed files
- unclear ownership between source, proxy, and export

If STS starts with that complexity too early, the Mac product will become fragile.

The correct foundation is:

- managed import first
- explicit provenance
- explicit source mode
- future linked mode only after the system can explain and recover from failure cleanly

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Project_and_Asset_Management_Spec_v1.md`
- `STS_Project_Template_and_Derived_Artifact_Spec_v1.md`
- `STS_Media_Graph_and_Render_Contract_v1.md`
- `STS_Media_Library_Review_and_Permissions_Spec_v1.md`

It defines how source material enters `STSDirector` and what relationship the app maintains with the original file location after ingest.

## 5. Foundational Vocabulary

These terms should be locked now.

## 5.1 Managed import

A managed import copies source media into STS-controlled storage and creates a canonical app-owned asset record.

## 5.2 Linked reference

A linked reference points to a source media file that remains in its current filesystem location outside STS-managed storage.

## 5.3 Source root

A source root is the top-level location from which externally linked media is allowed to originate.

## 5.4 Hydrated file

A hydrated file is a file that is fully local and available for immediate read, not only represented by a cloud placeholder.

## 5.5 Missing media

Missing media is a referenced source that can no longer be accessed at the expected location with the expected identity.

## 5.6 Relink

Relink is the process of restoring a broken external source reference to the correct underlying asset without corrupting project lineage.

## 5.7 Promotion to managed

Promotion to managed is the explicit operation that copies a referenced source or scoped artifact into STS-managed storage and makes it a managed asset.

## 6. Product Laws

## Law 1: Managed import is the safe default

Users should land in a reliable mode first, not a fragile power-user mode.

## Law 2: Backup storage is never a reference root

Private backup locations, including iCloud Drive backup repositories, must never be treated as general import-reference roots.

## Law 3: Shared review artifacts are not source masters

Review proxies and scoped review media cannot be treated as equivalent to owned full-resolution source unless explicitly promoted into a project under product rules.

## Law 4: Linked reference must be explicit and inspectable

If a project uses referenced media, the product must make that fact visible and diagnosable.

## Law 5: Derived artifacts stay app-managed

Even when source media is externally referenced, generated proxies, waveforms, previews, exports, and archives remain managed and lineage-aware inside STS.

## Law 6: Missing-media state is first-class

The system must be able to mark, explain, and recover broken references rather than failing silently.

## Law 7: Import mode should never change invisibly

Users should always know whether a source was copied or linked.

## 7. Recommended Mode Model

The system should define explicit source modes.

Recommended source modes:

- `managedCopy`
- `sharedReviewAttached`
- future `linkedExternal`

Do not begin with a vague blend of all three.

## 7.1 `managedCopy`

Use when:

- local files are intentionally imported into an STS project
- owner-capture assets are pulled into `STSDirector`
- a referenced or shared artifact needs to become project-trustworthy

Characteristics:

- safest
- most portable
- strongest lineage
- best restore behavior

## 7.2 `sharedReviewAttached`

Use when:

- the Mac is viewing or lightly using a scoped review artifact
- the source remains owner-controlled or share-scoped

Characteristics:

- not a full source master
- limited permission scope
- may later be promoted explicitly into managed storage

## 7.3 Future `linkedExternal`

Use when:

- advanced users intentionally keep source files in place on local or attached storage

Characteristics:

- higher risk
- more diagnostics required
- not the default

## 8. V1 Recommendation

V1 should support:

- `managedCopy`
- `sharedReviewAttached`

V1 should not support broad user-facing `linkedExternal` mode yet.

Why:

- it preserves reliability
- it simplifies archive and restore behavior
- it keeps missing-media complexity out of the first serious release

This does not mean the future linked mode is rejected.
It means it should be earned, not assumed.

## 9. Allowed Import Sources

The first serious Mac system should support several source lanes.

## 9.1 Owner capture ecosystem import

Use when:

- the owner signs into `STSDirector`
- capture-side media or metadata is made available

Recommended behavior:

- import metadata first
- allow explicit selected-asset pull
- default to managed copy when real source media enters Mac editing workflows

## 9.2 Shared review artifact attach

Use when:

- a coach or owner receives scoped review material

Recommended behavior:

- attach as `sharedReviewAttached`
- preserve share scope
- do not treat as a normal owned source master
- allow explicit promotion to managed if product rules permit

## 9.3 Local disk import

Use when:

- the user imports media from the Mac filesystem

Recommended behavior:

- default to managed copy
- fingerprint immediately
- create lineage record immediately

## 9.4 External attached-volume import

Use when:

- the user imports from an attached SSD or other mounted local volume

Recommended behavior in V1:

- still default to managed copy

## 10. Forbidden or Restricted Source Roots

The system must explicitly reject or heavily restrict certain source roots.

Forbidden or non-recommended roots:

- private iCloud Drive STS backup repository
- backup restore folders
- hidden app-support internals from other apps
- ephemeral system temp folders presented as permanent source

Restricted roots for future linked mode:

- cloud-placeholder-only locations
- unstable removable storage without clear user acknowledgment
- network shares until explicitly supported

## 11. Future Linked-Reference Mode Principles

When linked-reference mode is eventually added, it should follow strict rules.

## 11.1 Explicit opt-in

Linked-reference mode should be:

- project-scoped or import-scoped
- clearly labeled advanced
- never the silent default

## 11.2 Source eligibility checks

Before accepting a linked file, the app should verify:

- file is reachable
- file is hydrated locally
- file fingerprint can be recorded
- location is not forbidden by policy

## 11.3 Health monitoring

The app should monitor linked sources for:

- missing file
- permission loss
- volume unmounted
- fingerprint mismatch
- placeholder-only state

## 11.4 Managed derivatives only

All derivatives remain STS-managed regardless of source mode.

## 12. Import UX Recommendation

Recommended user-facing choices:

- `Copy into STS Library (Recommended)`
- future `Keep Files in Current Location (Advanced)`

For V1, the second option may be absent or disabled with explanation.

The UI should explain tradeoffs in plain language:

- portability
- reliability
- external-drive dependency
- relink risk

## 13. Promotion and Conversion Rules

The system should support explicit conversions.

## 13.1 Shared review to managed

Allowed when:

- the user has product permission to retain the asset
- the app can create a managed project asset lawfully

Effect:

- source remains tracked as originating from shared review
- new managed asset becomes project-usable source

## 13.2 Future linked to managed

Allowed when:

- user wants a safer project copy
- project is being archived or handed off

Effect:

- managed copy created
- project may stop depending on external source

## 13.3 Managed to linked

Do not support broad reverse-conversion in early phases.

This creates too much ambiguity.

## 14. Missing Media and Relink Model

When linked-reference mode exists later, the product should treat missing media as a visible project state.

Recommended health states:

- `ready`
- `offlineVolume`
- `missingFile`
- `permissionDenied`
- `placeholderOnly`
- `fingerprintMismatch`
- `relinkRequired`

Relink flow should:

- show what is missing
- show which projects are affected
- offer candidate matches by fingerprint or metadata where safe
- require explicit confirmation

## 15. Fingerprinting and Provenance

Every imported or linked source should record:

- original filename
- original path or source locator
- checksum or strong fingerprint
- file size
- duration
- dimensions
- import time
- source mode
- import operator or account where relevant

This is required for:

- provenance
- relink
- archive decisions
- trust

## 16. Relationship to Derived Artifacts

Source mode should never blur artifact meaning.

Rules:

- previews are not sources
- proxies are not sources
- exports are not sources
- archives are not sources

Even when a source file is linked externally:

- preview cache remains app-managed
- waveform remains app-managed
- review proxy remains app-managed
- export remains app-managed

## 17. Archive and Handoff Implications

Archive behavior should stay reliable.

If a project contains only managed sources:

- archive is straightforward

If a future project contains linked sources:

- archive flow should require either:
  - source inclusion copy
  - explicit source omission acknowledgement
  - conversion to managed before archive finalization

This is why linked mode should not be rushed.

## 18. Owner/Coach Boundary Implications

This spec must obey the library-permissions model.

Rules:

- external coach cannot browse owner private source roots
- shared review attach does not create owner-library access
- shared review artifacts remain scoped even when visible in `STSDirector`
- promotion to managed must respect sharing and retention policy

## 19. Template Interactions

Templates may recommend source mode behavior.

Examples:

### Audition template

- default to managed copy

### Reel template

- default to managed copy
- future advanced linked mode may appear here first for power users

### Voice-over template

- default to managed copy for takes and imports

### Coaching follow-up template

- attach shared review first
- offer explicit promotion to managed

### SmartFill template

- default to managed copy for dependable comparison and export

## 20. Diagnostics and User Education

The product should surface:

- current source mode per asset
- project-wide mixed-source warning later if linked mode exists
- missing-media summary
- relink actions
- source-root explanations when import is rejected

The goal is not to bury this in hidden inspector metadata.

## 21. Phase Recommendation

## Phase IR0. Managed-first law

Deliver:

- managed-copy default
- shared-review-attached mode
- forbidden source-root policy

## Phase IR1. Import visibility and provenance

Deliver:

- source-mode labeling
- fingerprint capture
- promotion from shared review to managed where allowed

## Phase IR2. Future linked-reference foundation

Deliver:

- eligibility checks
- source health states
- relink model

## Phase IR3. Advanced linked mode release

Deliver:

- explicit advanced import option
- mixed-source project diagnostics
- archive-safe handling for linked sources

## 22. Decisions To Lock Now

1. `STSDirector` should be managed-first, not reference-first.
2. V1 should support managed copy and shared-review attachment, not broad external reference mode.
3. iCloud Drive backup repositories are forbidden as product reference roots.
4. Shared review artifacts are not equivalent to owned source masters.
5. All derived artifacts remain app-managed regardless of source mode.
6. Future linked mode must be explicit, advanced, and heavily diagnosable.
7. Missing media and relink are first-class concepts, not edge cases.
8. Import mode must always be visible in asset provenance and project diagnostics.

## 23. Recommended Next Documents

After this spec, the highest-value adjacent documents are:

1. `04_Realtime/STS_Reconnect_and_Revocation_Recovery_Spec.md`
2. `10_Security_and_Trust/STS_Live_Session_Trust_Abuse_Scenarios.md`
3. `03_Media_Library/STS_Owner_to_Director_Media_Pull_Model.md`

