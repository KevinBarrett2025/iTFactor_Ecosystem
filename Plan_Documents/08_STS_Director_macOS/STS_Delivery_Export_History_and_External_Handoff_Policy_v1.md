# STS Delivery Export History and External Handoff Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `STSDirector` should model delivery exports, delivery
history, resend behavior, and external handoff across audition, reel, SmartFill,
PiP, and Voice Over workflows.

It answers:

1. What counts as a delivery export versus a review copy or archive artifact
2. How delivery history should preserve package provenance across project types
3. How external handoff should differ from local export or internal review
4. How resend, supersession, and failure should be represented honestly
5. Which metadata must survive even if files move, expire, or are cleaned up
6. How future recipient-aware or network-aware workflows can grow without
   breaking current export truth

This is a delivery and handoff-boundary spec.
It is not a transport-backend implementation plan.

## 2. Core Decision

Recommendation:

- Treat every serious delivery action as creation of immutable delivery history,
  not as an overwrite of the current project state.
- Separate review copies, external deliverables, and archive artifacts into
  different artifact and handoff intents.
- Require every handoff record to preserve provenance to project, source or
  comp lineage, output profile, package identity where present, and recipient or
  intent context.
- Model resend as a new handoff event referencing the same or successor package,
  never as mutation of prior history.
- Keep delivery history visible even when externalized files later move, expire,
  or are intentionally cleaned from local export storage.

This is the correct Apple-grade foundation:

- users know what was actually sent
- exports stay auditable
- review and delivery do not blur together
- future collaboration can layer on top of durable history

## 3. Why This Matters

Without a dedicated export-history and handoff policy, `STSDirector` will drift
into predictable confusion:

- users cannot tell which export was the real submission
- a resend quietly erases the first delivery record
- review copies are mistaken for final deliverables
- a moved file makes history disappear
- reel, audition, and Voice Over modes invent incompatible export behavior
- future manager or recipient features inherit untrustworthy provenance

The right model is:

- explicit artifact family
- explicit handoff intent
- immutable package or export snapshot
- durable delivery ledger
- explicit supersession instead of silent replacement

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Template_and_Derived_Artifact_Spec_v1.md`
- `08_STS_Director_macOS/STS_Editor_Timeline_and_Tooling_Spec_v1.md`
- `08_STS_Director_macOS/STS_Voice_Over_Mode_Functional_Spec_v1.md`
- `08_STS_Director_macOS/STS_Voice_Over_Session_Package_and_Delivery_Policy_v1.md`
- `03_Media_Library/STS_Review_Artifact_Retention_and_Project_Handoff_Policy_v1.md`

It turns those laws into a product delivery ledger:

- what got exported
- what got handed off
- to whom or for what intent
- which package or artifacts represented the handoff
- what later superseded or failed

## 5. Product Laws

## Law 1: Delivery exports are historical outputs, not working state

A delivery export records what was produced from a project at a moment in time.
It does not become the new editable source of truth.

## Law 2: Review copy and external delivery are different intents

A review copy exists for bounded review. An external delivery exists to
represent what was actually sent or prepared for sending.

## Law 3: Resend creates new history

If the user sends the same deliverable again, the product records a new handoff
event instead of mutating the original one.

## Law 4: Provenance must survive file movement

Even if a delivery file is moved, copied, deleted locally, or externalized, the
project should retain durable history of what existed and how it was produced.

## Law 5: Package identity outranks filename guesswork

When a delivery package exists, history should point to that explicit package or
artifact identity, not depend on user-renamed files alone.

## Law 6: Handoff does not imply broader project access

Sending a deliverable externally must not silently widen access to underlying
project assets, review bins, or source media.

## Law 7: Supersession must be visible

When a later delivery replaces an earlier practical choice, both history items
remain visible with an explicit relation.

## Law 8: Future recipient-aware workflows must preserve the same ledger truth

If `STSDirector` later grows into richer manager, client, or network-aware
handoff flows, the delivery ledger should not need reinvention.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Delivery export

A user-facing output artifact intentionally produced for delivery, submission,
or outbound sharing.

## 6.2 Review copy

A bounded preview or lower-stakes output intended for review, not as the
canonical final deliverable.

## 6.3 Delivery package

An immutable bundle or typed package that groups one or more output artifacts
with explicit provenance and handoff meaning.

## 6.4 Handoff record

The durable project-history record that a package or output was prepared,
shared, sent, or failed under a specific intent.

## 6.5 Handoff intent

The user-facing meaning of why the output is leaving current working state.

## 6.6 Recipient class

The coarse-grained category of who the handoff is for, without forcing v1 to
ship a full contact or social system.

## 6.7 Supersession

The explicit relation that a newer handoff became the preferred practical output
relative to an earlier one.

## 6.8 Delivery ledger

The project-local history of delivery exports, handoff records, failures,
resends, and supersession links.

## 7. Artifact and Handoff Families

The first serious `STSDirector` delivery foundation should distinguish a small
set of stable families.

Recommended artifact families:

- `reviewCopy`
- `deliveryExport`
- `deliveryPackage`
- `archiveArtifact`

Recommended handoff families:

- `localExportOnly`
- `internalReviewHandoff`
- `externalDeliveryHandoff`
- `archivePreservationHandoff`

Important rule:

- review and archive families may appear in the same project history, but they
  must never masquerade as the same meaning

## 7.1 `reviewCopy`

Use for:

- cut review
- internal comparison
- coach or owner review
- bounded advisory sharing

Important rules:

- lower-trust delivery intent than a formal final export
- may later lead to a delivery export, but is not one by default

## 7.2 `deliveryExport`

Use for:

- audition submission output
- reel delivery output
- Voice Over deliverable
- final SmartFill or PiP outbound asset where applicable

Important rules:

- produced from explicit output profile truth
- preserved in delivery history

## 7.3 `deliveryPackage`

Use for:

- grouping related delivery exports plus provenance
- carrying memo or notes context later
- representing the handoff unit when one output alone is insufficient

Important rules:

- package identity should be explicit
- resend may point to the same package or a successor package, but history must
  record which happened

## 7.4 `archiveArtifact`

Use for:

- preservation
- restore planning
- long-term package history

Important rules:

- not part of ordinary outbound delivery UX
- should follow archive policy, not casual review-share rules

## 8. Handoff Intents

The product should make outbound meaning explicit.

Recommended `handoffIntent` values:

- `saveForMe`
- `sendForReview`
- `submitOrDeliver`
- `preserveAsArchive`

## 8.1 `saveForMe`

Meaning:

- user wants a local or user-directed export without claiming an external
  submission occurred

Examples:

- export to desktop
- export to a chosen folder for personal upload later

## 8.2 `sendForReview`

Meaning:

- bounded review or advisory handoff, not the official final delivery

Examples:

- owner review copy
- coach review copy
- internal team review later

## 8.3 `submitOrDeliver`

Meaning:

- output was created for real submission, client delivery, or manager handoff

Examples:

- audition self-tape submission
- reel export sent to manager
- Voice Over spot delivery

## 8.4 `preserveAsArchive`

Meaning:

- package creation is preservation-oriented, not a normal outbound handoff

## 9. Recipient Classes

V1 should preserve coarse recipient meaning without requiring a full identity
graph.

Recommended recipient classes:

- `self`
- `owner`
- `coach`
- `manager`
- `clientOrCasting`
- `internalOpsFuture`
- `unknownExternal`

Important rules:

- recipient class is descriptive, not an access-control system by itself
- `unknownExternal` is allowed when the user exports out of band, but the
  product should still preserve the handoff intent honestly

## 10. Required Ledger Fields

Every serious delivery history item should answer what was created and what
happened to it.

Recommended `DeliveryLedgerRecord` fields:

- `deliveryRecordID`
- `projectID`
- `artifactFamily`
- `handoffFamily`
- `handoffIntent`
- `recipientClass`
- `createdAt`
- `initiatedBy`
- `status`
- `outputArtifactRefs`
- `outputProfileID`
- `packageRef`
- `sourceLineageRef`
- `noteRef`
- `supersedesRecordID`

Recommended optional fields:

- `sentAt`
- `deliveryLabel`
- `externalLocationHint`
- `failureReason`
- `restoredFromRecordID`

Important rule:

- the ledger must survive even when the exported bytes no longer live in the
  original local export location

## 11. Status Model

Export and handoff history should use explicit states.

Recommended statuses:

- `prepared`
- `sent`
- `failed`
- `superseded`
- `archivedHistory`

## 11.1 `prepared`

The export or package was created and retained in history, but the product does
not claim an outbound send completed.

## 11.2 `sent`

The user or trusted product flow completed the declared handoff action.

## 11.3 `failed`

The product attempted the export or handoff and the attempt did not complete
successfully.

Important rule:

- failure should preserve enough provenance to explain what was attempted

## 11.4 `superseded`

A later record became the preferred practical output, but the earlier record is
still historical truth.

## 11.5 `archivedHistory`

The record is retained historically and may point to package or artifact
material now preserved mainly for history or archive reasons.

## 12. Export Family Guidance by Project Type

The delivery ledger should be one model across project types while allowing
different default profiles.

## 12.1 Audition projects

Common exports:

- audition master
- review copy
- submission package

Important rule:

- review copies should not quietly become the official submission record

## 12.2 Reel projects

Common exports:

- reel export
- review copy
- client or manager delivery package

Important rule:

- the ledger should preserve which sequence or cut version fed the export

## 12.3 Voice Over projects

Common exports:

- WAV master
- compressed review copy
- Voice Over delivery package

Important rule:

- Voice Over delivery history should align with the Voice Over package policy
  instead of inventing a private ledger

## 12.4 SmartFill or PiP workflows

Common exports:

- review render
- final outbound deliverable

Important rule:

- preview outputs and final outbound deliverables need distinct history meaning

## 13. Resend and Supersession Rules

Resend must be explicit and honest.

Recommended rules:

- resending the same file or package creates a new handoff record
- the new record may reference the same `packageRef` when bytes and provenance
  are unchanged
- if anything material changes, create a successor package or export artifact
  first, then create the new handoff record
- the UI should show when a newer record superseded an older practical choice

Examples:

- resend same audition package to a manager after a previous email bounced
- create a new delivery package because the slate changed, then mark the older
  submission superseded

Do not:

- erase the first send attempt
- overwrite timestamps on the earlier record

## 14. File Movement, Cleanup, and Externalization

Delivery history must survive ordinary filesystem reality.

Recommended rules:

- if the exported file moves, retain history with a best-effort location hint
- if a local export is cleaned up intentionally, keep the ledger and provenance
- if outputs are externalized outside managed storage, mark the record as
  externalized rather than pretending it vanished
- cleanup of delivery bytes should never silently destroy the fact that a
  delivery record existed

Important distinction:

- losing local bytes is a storage event
- losing delivery history is a product-truth failure

## 15. Review Share and External Delivery Separation

Review and delivery should feel related but not interchangeable.

Recommended rules:

- `sendForReview` records should default to `reviewCopy` or bounded
  `deliveryPackage` meaning
- `submitOrDeliver` records should point to the actual outbound deliverable
  family
- review-share revocation or expiry later should not rewrite formal delivery
  history
- a project may show both review and delivery records in one timeline, but with
  explicit visual distinction

## 16. Project and Package Provenance

The delivery ledger must stay grounded in project truth.

Each serious record should answer:

- which project produced the export
- which template or mode family it came from
- which output profile or delivery profile was used
- which source or comp lineage it depended on
- whether a package grouped the outputs
- whether a later record superseded it

This is mandatory if the Mac product is going to earn user trust.

## 17. UI and Product Surfaces

`STSDirector` should expose delivery history intentionally.

Recommended surfaces:

- export center for pending and completed outputs
- project delivery history panel
- package-inspector sheet showing provenance
- visible markers for `review`, `delivered`, `failed`, or `superseded`

The UI should help the user answer:

- what did I send
- what profile did I use
- which output is the real one
- did I resend or replace it

## 18. Diagnostics and Audit Signals

Every serious delivery workflow should emit enough signals to debug or audit:

- export created
- export failed
- handoff prepared
- handoff sent
- resend created
- record superseded
- local bytes missing
- archive-preservation handoff created

If later operator or support tooling needs richer access, it should stand on
this event truth rather than inventing a second history model.

## 19. Future Seams

This policy should leave room for later growth such as:

- recipient records with richer identity
- delivery conversation threads
- delivery acknowledgements
- expiry or revocation for selected external handoffs
- stronger delivery analytics later

Do not build those now.
Do build the ledger so they fit later.

## 20. Phased Delivery

## Phase 1

- freeze delivery ledger fields
- freeze handoff intents and families
- freeze resend and supersession rules
- freeze review-versus-delivery distinction

## Phase 2

- add richer package inspector views
- add stronger missing-file and externalization diagnostics
- add cross-project delivery filters

## Phase 3

- add richer recipient-aware delivery history later
- add acknowledgements or revocation where product value justifies it
- add future network-aware handoff layers without changing the ledger law

## 21. Final Recommendation

Lock this now:

- every serious outbound export in `STSDirector` becomes immutable delivery
  history
- resend creates new history instead of mutating the old record
- review copies, formal deliveries, and archives are different families
- provenance must survive file movement and cleanup
- future recipient-aware workflows must stand on the same ledger truth

If STS gets this boundary right now, audition, reel, SmartFill, PiP, and Voice
Over workflows can all share one trustworthy delivery model instead of drifting
into per-feature export chaos.

## 22. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Project_Archive_and_Restore_Policy_v1.md`

Reason:

- delivery history and archive artifacts are now clearly separated, so the next
  unresolved seam is the restore contract: what a project archive must contain,
  how restore validates and materializes it, and how missing externalized assets
  should behave

End of document.
