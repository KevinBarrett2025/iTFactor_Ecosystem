# STS Voice-Over Session Package and Delivery Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `STSDirector` Voice Over mode should package session
state, script context, selected takes, comp outputs, and delivery artifacts
without confusing local working truth, exported deliverables, or archive state.

It answers:

1. What a voice-over session package is versus a delivery package or archive
   snapshot
2. How `voiceOverPackage` from the script packaging policy should behave inside
   `STSDirector`
3. Which script, cue, take, comp, and output references must travel together
4. When a package is current, stale, superseded, or archive-only
5. How package import, reopen, delivery history, and restore flows should stay
   explicit
6. How future remote-directed or team workflows can grow without corrupting
   local Mac authority

This is a packaging and workflow-boundary spec.
It is not an implementation ticket list.

## 2. Core Decision

Recommendation:

- Treat Voice Over packaging as an immutable snapshot around one project or
  session state, never as the live editable source of record.
- Separate local working-session packaging, external delivery packaging, and
  preservation-oriented archive packaging into different typed intents.
- Require each package to declare its script version, cue context, selected take
  or comp lineage, delivery-profile context where applicable, and package
  validity state.
- Keep source takes immutable, keep comps as explicit working truth, keep
  delivery artifacts as historical outputs, and keep archive packages as
  deliberate preservation objects.
- Make reopen, continue, deliver, and restore four different user intents with
  different consequences.

This is the correct Apple-grade foundation:

- local Mac authority stays honest
- script and audio lineage stay aligned
- exported deliverables stay reproducible
- archive and restore remain trustworthy

## 3. Why This Matters

Without an explicit package and delivery policy, Voice Over mode will drift into
familiar failure modes:

- a delivered file becomes mistaken for the current comp truth
- a reopened session package silently overwrites later local edits
- script notes travel without clear version lineage
- archive exports and delivery exports blur together
- managers or collaborators receive packages that look editable when they are
  really snapshots
- future directed-session features inherit a broken foundation

The right model is:

- immutable source takes
- explicit comp and session truth
- typed package snapshots
- explicit delivery history
- explicit archive and restore intent

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Voice_Over_Mode_Functional_Spec_v1.md`
- `05_Script_and_Teleprompter/STS_Script_Packaging_and_Distribution_Policy_v1.md`
- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Template_and_Derived_Artifact_Spec_v1.md`
- `03_Media_Library/STS_Mac_Materialization_and_Storage_Tiering_Policy_v1.md`

It turns those planning laws into Voice Over package truth:

- what the package means
- what it may contain
- which workflow intent it carries
- how it becomes stale or historical
- how it re-enters project workflows safely

## 5. Product Laws

## Law 1: A voice-over package is not the editable source of record

The canonical editable truth remains the local project, session, cue, take, and
comp state inside `STSDirector`.

## Law 2: Every serious package points to one explicit script version

If script context travels with a voice-over package, it must reference one
explicit `scriptVersionID`.

## Law 3: Source takes remain immutable across every package intent

Packages may reference source takes or include bounded copies where policy later
allows, but they must not redefine or overwrite take identity.

## Law 4: Delivery packages are historical outputs, not live sessions

A delivery package captures what was sent, under which profile, from which comp
or take selection. It does not become a reopened working session automatically.

## Law 5: Archive packages are preservation objects, not casual exports

Archive packaging exists for trustworthy recall and restore, not for ordinary
share flows.

## Law 6: Reopen, continue, deliver, and restore are different intents

The product must not silently treat one intent as another.

## Law 7: Package validity must be explicit

The user should be able to tell whether a package still reflects current comp,
script, notes, and delivery truth.

## Law 8: Future collaboration cannot weaken local authority

If Voice Over later adds remote direction or broader collaboration, packages
must still preserve local Mac authority and explicit lineage.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Voice-over session package

An immutable snapshot of one Voice Over session or project state intended for
local continuation, bounded handoff, or explicit later reopen.

## 6.2 Voice-over delivery package

An immutable snapshot of selected output artifacts, profile context, and related
script or note references intended for review, submission, or client delivery.

## 6.3 Voice-over archive package

A preservation-oriented package that captures enough project, session, source,
and artifact truth to support later inspection or restore workflows.

## 6.4 Working session truth

The current local `STSDirector` state for a Voice Over project, including active
session metadata, cue state, take references, comp state, and pending exports.

## 6.5 Delivery profile snapshot

The profile settings and naming context used when producing one specific
delivery output or package.

## 6.6 Comp snapshot

The selection state describing which take regions or chosen reads define the
current preferred performance at package time.

## 6.7 Output selection set

The bounded set of export artifacts or references intentionally included in a
delivery or archive package.

## 6.8 Restore intent

The explicit act of rebuilding usable local project state from an archive or
historical package under controlled rules.

## 7. Package Families

The first serious Voice Over foundation should use a small set of stable package
families.

Recommended package families:

- `voiceOverSessionPackage`
- `voiceOverDeliveryPackage`
- `voiceOverArchivePackage`

Important relation to the script packaging policy:

- `voiceOverSessionPackage` is the Voice Over product realization of
  `voiceOverPackage`
- `voiceOverDeliveryPackage` is the first concrete realization of future
  `deliveryPackage`
- `voiceOverArchivePackage` is the preservation-oriented package that must obey
  project and archive law, not ordinary delivery law

## 7.1 `voiceOverSessionPackage`

Use for:

- bounded local handoff or later reopen
- session freeze before risky edits
- internal review of one known working state

May include:

- one explicit script version reference
- cue and note references
- selected take and comp references
- session metadata snapshot
- chosen delivery-profile context if already selected

Important rules:

- does not become the new working truth automatically
- must not overwrite newer local state silently
- should be treated as reopenable history, not live synchronization

## 7.2 `voiceOverDeliveryPackage`

Use for:

- audition submission
- review share
- manager or client delivery
- bounded export history inside the project

May include:

- one or more explicit output artifact refs
- delivery profile snapshot
- selected script or cue references
- take or comp lineage references
- optional cover notes or delivery memo

Important rules:

- historical by default once created
- should expose what was delivered, not pretend to stay current
- may be re-exported later, but only through a new package creation event

## 7.3 `voiceOverArchivePackage`

Use for:

- project preservation
- long-term retention
- explicit restore preparation

May include:

- project metadata snapshot
- session and cue references
- source take references
- comp lineage
- selected delivery history
- archive manifest and checksums

Important rules:

- restore remains explicit
- archives are not normal share packages
- archive creation should obey project retention and storage policy

## 8. Required Package Identity Fields

Every serious Voice Over package should answer what it is and what truth it
captures.

Recommended required fields:

- `packageID`
- `packageFamily`
- `packageIntent`
- `projectID`
- `packageVersion`
- `createdAt`
- `createdBy`
- `policyVersion`
- `validityState`
- `lineageRef`

Recommended conditional fields:

- `sessionID` when session-specific
- `scriptID`
- `scriptVersionID`
- `deliveryProfileSnapshotRef`
- `compSnapshotRef`
- `outputArtifactRefs`
- `sourceTakeRefs`
- `archiveManifestRef`

Important rule:

- a package must be able to answer which project, script truth, performance
  truth, and output truth it represents

## 9. Script, Cue, and Note Inclusion Rules

Voice Over packaging should treat script and cue context as first-class, but not
as editable override payloads.

Recommended rules:

- include one explicit `scriptVersionID` whenever script text or cue linkage is
  material to the package
- package cue references and cue-level notes as companions to that script
  version
- pronunciation, emphasis, and read notes may travel as typed note records
- later packages may include a presentation snapshot, but not as hidden script
  mutation

Do not:

- carry ambiguous "latest script" assumptions
- allow imported package notes to overwrite current project notes silently
- treat delivery notes as working-session edit commands

## 10. Take, Comp, and Output Rules

Voice Over packaging must preserve the boundary between source, working
selection, and exported outcome.

Recommended rules:

- source takes remain immutable references
- a session package may point to selected takes and one comp snapshot
- a delivery package should point to the exact comp or take selection that
  produced the output artifacts
- an archive package may preserve source-take lineage, comp lineage, and chosen
  delivery history together

Important distinction:

- `sourceTakeRefs` explain what raw performance material exists
- `compSnapshotRef` explains which performance state was preferred
- `outputArtifactRefs` explain what was actually exported or packaged

## 11. Package Intents and Allowed Consequences

The product should use explicit intents so the same bytes are not interpreted
four different ways.

Recommended `packageIntent` values:

- `reopenSession`
- `handoffForReview`
- `deliverExternally`
- `preserveForArchive`

## 11.1 `reopenSession`

Meaning:

- capture a known working state for later continuation

Allowed consequences:

- create a reopen candidate in local history
- let the user compare or resume from that state explicitly

Not allowed to imply:

- overwriting newer local state automatically
- turning historical notes into current truth silently

## 11.2 `handoffForReview`

Meaning:

- send bounded Voice Over context for listening, review, or advisory feedback

Allowed consequences:

- attach package history to the project
- expose selected outputs and notes for review

Not allowed to imply:

- editable project adoption on another system by default
- source-take authority transfer

## 11.3 `deliverExternally`

Meaning:

- produce the package that represents what was actually sent out

Allowed consequences:

- create delivery history
- support resend or duplicate-send workflows through explicit new package events

Not allowed to imply:

- mutable synchronization with the recipient
- replacement of the current working comp or project truth

## 11.4 `preserveForArchive`

Meaning:

- create preservation history intended for later restore or compliance-style
  retention

Allowed consequences:

- archive catalog entry
- explicit restore path later

Not allowed to imply:

- casual share flow
- silent purge of required local lineage once archive succeeds

## 12. Validity and Staleness Model

Voice Over packages should declare whether they still match current local truth
for their intended use.

Recommended validity states:

- `current`
- `stale`
- `superseded`
- `archived`
- `revokedFuture`

## 12.1 `current`

The package still matches the relevant session, comp, script, and profile truth
for its package family.

## 12.2 `stale`

The package still exists, but later working truth means it no longer represents
the latest useful session or delivery state.

Examples:

- script version changed
- cue notes changed materially
- comp selection changed
- selected output set changed before delivery occurred

## 12.3 `superseded`

A newer package of the same intent replaced this one in ordinary workflows, but
the older package remains historical.

Examples:

- a new delivery package replaced an earlier submission
- a new session snapshot replaced an earlier reopen candidate

## 12.4 `archived`

The package is historical and preserved intentionally, not meant for active
working use.

## 12.5 `revokedFuture`

Reserve for future external workflows where a package grant or download window
can be withdrawn after issuance.

Important note:

- this state should not weaken current local-history guarantees

## 13. Delivery Profile and Output Rules

Delivery packages must make profile truth explicit.

Recommended rules:

- every delivery package includes one `deliveryProfileSnapshotRef`
- output artifacts carry the profile family and naming context that produced
  them
- if the user exports again with changed settings, the product creates a new
  delivery package rather than mutating history
- one package may contain multiple output artifacts only when they belong to the
  same delivery intent and profile family

Examples:

- WAV master plus compressed review copy for one submission
- alternate compressed copies from the same approved delivery profile family

Do not:

- rewrite an existing delivery package after the fact
- relabel a review export as a master export silently

## 14. Import, Reopen, and Restore Rules

Package re-entry into `STSDirector` must be explicit and honest.

## 14.1 Reopen from session package

Recommended behavior:

- show the package as a historical reopen candidate
- compare package timestamp and lineage against current local project truth
- let the user resume from it explicitly or inspect it without resuming

If current local truth is newer:

- warn clearly
- do not overwrite without explicit user action

## 14.2 Import delivery package

Recommended behavior:

- attach it to delivery history
- preserve the fact of what was sent
- do not treat it as editable source or session truth

## 14.3 Restore from archive package

Recommended behavior:

- treat restore as a dedicated flow
- validate manifest, checksums, and required asset presence
- rebuild project state explicitly into a controlled local destination

Important rule:

- restore is not "just open the archive"

## 15. Project and Artifact Integration

Voice Over packaging must fit the broader `STSDirector` artifact model.

Recommended rules:

- session packages should appear as historical session artifacts
- delivery packages should appear in delivery history, not source media lists
- archive packages should appear in archive or preservation views
- package lineage should link to source takes, comp snapshots, script version,
  and output artifacts

This keeps package behavior aligned with:

- delivery exports as distinct artifacts
- archives as preservation objects
- source assets as immutable working ingredients

## 16. Audit and History Requirements

Every serious package workflow should preserve enough history to answer:

- which script version the session or delivery used
- which cues, notes, takes, or comp state were represented
- which delivery profile created the exported outputs
- what package family and intent were created
- whether later packages superseded the earlier one
- whether a historical package was reopened, restored, or merely inspected

Recommended history events:

- package created
- package inspected
- package reopened
- package superseded
- delivery package sent
- archive package created
- archive restore started
- archive restore completed

## 17. Future Collaboration and Directed Session Seams

This policy should leave room for later growth without breaking local truth.

Future allowed directions:

- manager-facing delivery packages with clearer external memo support
- directed-session advisory packages for remote producers
- richer script companion bundles
- stronger revocation or expiry rules for externally shared packages

Still forbidden without a later explicit policy:

- live remote mutation of local working session truth through packages
- external package import that silently replaces current comp or script context
- archive exports posing as ordinary review copies

## 18. Phased Delivery

## Phase 1

- freeze package families
- freeze package intents
- freeze validity and staleness rules
- freeze delivery-history versus archive-history separation

## Phase 2

- add stronger reopen comparison tools
- add richer manager or client delivery metadata
- add explicit archive restore diagnostics

## Phase 3

- add remote-directed package utilities later
- add external revocation windows where product value justifies it
- add broader cross-project package history views

## 19. Final Recommendation

Lock this now:

- Voice Over session, delivery, and archive packaging are three different typed
  intents
- every serious package must point to explicit script, take, comp, and profile
  lineage where relevant
- delivery history is immutable historical truth, not mutable working state
- archive restore is explicit and controlled
- future collaboration must not weaken Mac-local authority

If STS gets this boundary right now, Voice Over mode can grow from local
recording into serious delivery and archival workflows without losing trust,
reproducibility, or script alignment.

## 20. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Delivery_Export_History_and_External_Handoff_Policy_v1.md`

Reason:

- Voice Over delivery packaging now has a clean local model, so the next wider
  unresolved seam is how `STSDirector` should present delivery history, resend,
  external handoff, and package provenance across audition, reel, and voice-over
  workflows

End of document.
