# STS Project Archive and Restore Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `STSDirector` should create project archives, what an
archive must contain, and how restore should validate and materialize archived
project state.

It answers:

1. What a project archive is versus an export, backup, or delivery package
2. Which project state, assets, and artifacts must be captured for a trustworthy
   archive
3. How archive inclusion should differ for managed sources, review attachments,
   delivery artifacts, and external references
4. How restore should validate manifests, checksums, and asset presence
5. How missing, omitted, or externalized assets should behave during restore
6. How archive creation, archive retention, and archive-then-remove flows should
   stay explicit and safe

This is an archive and restore-boundary spec.
It is not a filesystem implementation doc.

## 2. Core Decision

Recommendation:

- Treat a project archive as a deliberate preserved package of project metadata,
  graph state, typed lineage, and selected assets, not as an ordinary export.
- Make the first serious archive mode a portable managed archive that preserves
  enough local truth to restore the project without depending on hidden active
  storage.
- Require explicit manifests, checksums, and inclusion policy for every archive.
- Treat restore as a staged validation and materialization flow that creates a
  new local restored project identity linked back to the archive origin.
- Keep missing, omitted, or externally referenced assets visible as explicit
  restore states rather than silent failure or fake success.

This is the correct Apple-grade foundation:

- archives are trustworthy
- restore is explainable
- active project truth stays separate from preservation truth
- future advanced archive modes can grow without breaking the core contract

## 3. Why This Matters

Without a dedicated archive and restore policy, `STSDirector` will drift into
dangerous ambiguity:

- a project export gets mistaken for a real archive
- restore depends on whatever active files happen to still exist nearby
- linked or externalized assets vanish without warning
- archive success is used as cover for destructive cleanup
- delivery history and review attachments lose lineage after restore
- users cannot tell whether a restored project is complete or degraded

The right model is:

- explicit archive package
- explicit inclusion profile
- manifest and checksum validation
- restore-as-new local materialization
- visible degraded or incomplete states when truth is missing

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`
- `08_STS_Director_macOS/STS_Delivery_Export_History_and_External_Handoff_Policy_v1.md`
- `08_STS_Director_macOS/STS_Project_Template_and_Derived_Artifact_Spec_v1.md`
- `08_STS_Director_macOS/STS_Import_and_Reference_Media_Mode_Spec_v1.md`
- `03_Media_Library/STS_Mac_Materialization_and_Storage_Tiering_Policy_v1.md`
- `03_Media_Library/STS_Project_Ingest_Defaults_and_Promotion_Rules_v1.md`

It turns those laws into archive truth:

- what is preserved
- what is optional
- what restore requires
- how archive history differs from delivery history
- how repaired or degraded restore should be surfaced

## 5. Product Laws

## Law 1: Archive is not export

A project archive is a preservation object meant for later restore or historical
retention. It is not a normal delivery export.

## Law 2: Restore is not open-in-place

Restoring an archive must materialize controlled local project state instead of
pretending the archive bundle is itself an active project.

## Law 3: Archive manifests are mandatory

Every archive must declare what project state, assets, artifacts, and optional
omissions it contains.

## Law 4: Managed portability is the v1 default

The first serious archive mode should preserve enough managed local truth that a
restore does not depend on live external roots by accident.

## Law 5: Omission must be explicit

If any meaningful source, derivative, or artifact is not included, the archive
must say so clearly and preserve the reason.

## Law 6: Archive success does not authorize destructive cleanup automatically

Archiving and removing are separate user intents with separate confirmations and
policy checks.

## Law 7: Restore completeness must be visible

The product must distinguish complete restore, degraded restore, and failed
restore.

## Law 8: Archive and delivery history remain typed through restore

A restored project should preserve archive lineage, delivery ledger truth, and
review-attachment meaning instead of flattening everything into generic files.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Project archive

A deliberate preserved package of project state and selected assets intended for
later restore or long-term retention.

## 6.2 Archive manifest

The explicit inventory and policy record describing what the archive contains,
omits, references, and requires for restore.

## 6.3 Inclusion profile

The archive policy choice that explains which classes of assets and artifacts
were included.

## 6.4 Restore session

The bounded flow that validates an archive and materializes a local restored
project from it.

## 6.5 Restore completeness

The truthful classification of whether restored project state is complete,
degraded, or failed.

## 6.6 Omitted asset reference

A manifest entry describing an expected asset or artifact that was intentionally
not packaged into the archive.

## 6.7 Externalized asset

An asset or artifact that once existed in project lineage but no longer resides
inside the archive package payload.

## 6.8 Archive origin lineage

The metadata linking a restored project back to the archive package and original
project identity from which it came.

## 7. Archive Profiles

The first serious product foundation should use one strong default archive
profile and reserve lighter or more advanced profiles for later.

Recommended profiles:

- `portableManagedArchive`
- future `referenceAwareArchive`

## 7.1 `portableManagedArchive`

Use for:

- normal archive creation
- archive-before-remove safety
- trustworthy long-term restore

Should include:

- project metadata snapshot
- graph, timeline, or session state needed for reopen
- required managed source assets
- archive-critical retained outputs
- delivery ledger snapshot
- archive manifest and checksums

Important rules:

- this is the v1 archive default
- restore should not depend on active managed storage outside the archive

## 7.2 Future `referenceAwareArchive`

Reserve for:

- advanced linked-source workflows later
- large-project preservation cases where explicit omission or inclusion choices
  are product-worthy

Important rules:

- not for the first serious version
- must still preserve explicit omission truth and restore diagnostics

## 8. Required Archive Contents

Every serious archive should preserve enough information to restore project
meaning, not just a directory of media files.

Required contents:

- archive package identity
- original project identity and title snapshot
- project type or template family
- project metadata and settings snapshot
- graph, timeline, or session-state manifest
- asset and artifact inventory
- delivery ledger snapshot
- archive manifest
- checksums for package members
- creation timestamp and creator

Required conditional contents:

- script and document references where project meaning depends on them
- comp or cue state for Voice Over projects
- selected retained review or creative outputs when archive policy marks them
  archive-critical

Important rule:

- an archive that preserves bytes but loses project meaning is not a trustworthy
  archive

## 9. Inclusion Rules by Asset and Artifact Class

Archives must preserve type meaning, not flatten everything into generic file
copies.

## 9.1 Managed source

Recommended rule:

- include required managed source assets by default in
  `portableManagedArchive`

Reason:

- managed source is project-trustworthy edit truth

## 9.2 Working derivatives

Recommended rule:

- include only when needed for practical restore, diagnostic value, or
  archive-critical behavior
- otherwise allow lazy regeneration after restore

## 9.3 Retained review artifacts

Recommended rule:

- include only if they remain meaningful to project history, approval context,
  or governance need
- preserve typed lineage whether included or omitted

## 9.4 Delivery exports

Recommended rule:

- preserve the delivery ledger always
- include the delivery bytes only when archive policy or user intent marks them
  meaningful for recall

## 9.5 Archive-critical artifacts

Recommended rule:

- include by law when the archive profile declares them archive-critical

## 9.6 Shared review attachments

Recommended rule:

- preserve attachment lineage and typed meaning
- do not silently upgrade them into managed source
- include bytes only when policy and product meaning justify it

## 10. Linked, Omitted, and Externalized Material

Archive truth must stay honest when the project is not fully self-contained.

Recommended rules:

- linked or externally referenced material must be called out in the manifest
- omitted assets need a typed omission reason
- externalized delivery outputs may remain absent from the payload while still
  preserved in the archive ledger
- restore must surface which parts are restorable immediately versus which parts
  need follow-up material

Recommended omission reasons:

- `notArchiveCritical`
- `externalizedByUser`
- `linkedReferenceFuture`
- `policyRestricted`
- `missingAtArchiveTime`

Important rule:

- omission truth is better than fake completeness

## 11. Archive Creation Preconditions

Archive should be deliberate and diagnosable.

Recommended preconditions:

- project metadata is readable
- manifest can enumerate required contents
- checksums can be produced for included payloads
- archive-eligible source classes are project-ready
- active critical writes are quiesced or safely snapshotted

Archive should block or warn when:

- required managed source is missing
- project state is unreadable or inconsistent
- linked-source policy makes portability impossible
- archive destination cannot preserve integrity

## 12. Restore Model

Restore should be a staged product flow, not a magical file open.

Recommended restore phases:

1. validate package structure
2. validate manifest and checksums
3. classify restore completeness
4. choose local destination and restored-project identity
5. materialize included managed content
6. rehydrate project metadata and lineage
7. lazily rebuild regenerable derivatives where needed

Important rule:

- restore creates a new local project identity with archive-origin linkage,
  rather than overwriting an existing active project by default

## 12.1 Restored project identity

Recommended fields:

- `restoredProjectID`
- `archivePackageID`
- `originalProjectID`
- `restoredAt`
- `restoreCompleteness`
- `restoreNotes`

Reason:

- restored work must be traceable without colliding with the original project
  history

## 13. Restore Completeness States

The product must tell the truth about restore quality.

Recommended states:

- `complete`
- `degraded`
- `failed`

## 13.1 `complete`

All required archive members validated and were materialized successfully.

## 13.2 `degraded`

The core project reopened, but one or more non-fatal omissions or missing items
remain.

Examples:

- delivery bytes intentionally omitted
- non-critical review attachments absent
- regenerable derivatives deferred

## 13.3 `failed`

The archive did not contain enough valid truth to construct a safe restored
project.

Examples:

- manifest corruption
- missing required managed source
- checksum failure on required payload

## 14. Missing and Repair Behavior

Restore must stay explicit when assets are absent or damaged.

Recommended rules:

- checksum failure on required payload blocks complete restore
- omitted or externalized optional items surface as unresolved references
- the product may allow restore into degraded state when required project
  meaning survives
- repair workflows later may fetch or relink missing optional material, but they
  should not pretend the restore was complete

Do not:

- silently drop unresolved references
- silently mark incomplete restore as successful

## 15. Archive-Then-Remove and Retention Rules

Archiving and removing local project state are separate decisions.

Recommended rules:

- archive completion alone must not delete the active project automatically
- archive-then-remove requires a distinct follow-up action
- the user should understand what remains locally, what moved into archive, and
  what can be restored later
- archive retention policy should stay separate from export cleanup policy

Important rule:

- "I archived it" must never mean "the only good copy is gone and the product
  failed to warn me"

## 16. Delivery, Review, and Script Lineage Through Archive

Archives must preserve more than media bytes.

Recommended rules:

- carry delivery ledger snapshot
- preserve typed review-attachment lineage
- preserve project-document and script-package references where material
- preserve Voice Over cue or comp lineage when relevant
- keep archive restore from reclassifying review, delivery, or script artifacts
  into generic project source

## 17. History and Audit Signals

Every serious archive flow should preserve enough history to answer:

- when the archive was created
- which inclusion profile was used
- which assets or artifacts were omitted and why
- whether restore later completed, degraded, or failed
- which restored project resulted from the archive

Recommended history events:

- archive created
- archive validation failed
- archive restored complete
- archive restored degraded
- archive restore failed
- archive superseded by newer archive later

## 18. Future Seams

This policy should leave room for later growth such as:

- richer cold-storage backends
- selective restore choices
- team-governed archives
- cryptographic signing or attestation of archives later
- repair or reacquisition workflows for omitted optional material

Do not build those now.
Do build the archive contract so they fit later.

## 19. Phased Delivery

## Phase 1

- freeze archive profile law
- freeze manifest and checksum requirements
- freeze restore-as-new-project rule
- freeze complete versus degraded versus failed restore truth

## Phase 2

- add stronger archive inspector views
- add better degraded-restore diagnostics
- add archive-then-remove safety UX

## Phase 3

- add selective restore and advanced reference-aware archive flows later
- add stronger archive attestation or signing later
- add richer repair tooling for omitted or externalized material

## 20. Final Recommendation

Lock this now:

- `STSDirector` archives are deliberate portable preservation packages, not
  ordinary exports
- manifests, checksums, and typed inclusion rules are mandatory
- restore validates first and materializes into a new linked local project
- missing or omitted material must surface as degraded or failed restore truth
- archive creation and post-archive removal are separate actions

If STS gets this boundary right now, project preservation and recovery can grow
into a serious pro-grade workflow without turning archives into mystery bundles
or restore into dangerous guesswork.

## 21. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Project_Missing_Media_and_Repair_Policy_v1.md`

Reason:

- archive and restore now have a clear contract, so the next unresolved seam is
  how active and restored projects should surface missing source, omitted
  artifacts, relink opportunities, and repair actions without corrupting
  project truth

End of document.
