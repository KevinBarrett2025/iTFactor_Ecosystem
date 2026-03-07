# STS Script Packaging and Distribution Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how scripts and script-adjacent documents should be
packaged and distributed across the STS ecosystem without breaking script
version truth, owner authority, or live-session determinism.

It answers:

1. What a script package is versus a script family or script version
2. Which package types should exist for prep, live session, retained review,
   and project contexts
3. How package distribution should differ for owner, coach, reader, and editor
   roles
4. How supporting documents should travel with or beside script packages
5. How package retention, revocation, and rebinding should work
6. How project and voice-over workflows may receive script material without
   bypassing live binding rules

This is a packaging and distribution-boundary spec.
It is not a file-format implementation or editor feature ticket.

## 2. Core Decision

Recommendation:

- Treat script packaging as an immutable scoped snapshot around one script
  version, not as a second source of script truth.
- Keep the live session bound to one explicit `scriptVersionID`, and require any
  distributed session package to reference that same bound version and binding
  epoch.
- Package supporting docs, notes, and presentation presets as scoped companion
  records around the script version instead of letting them mutate live script
  content implicitly.
- Separate package distribution scopes for prep, live session, retained review,
  project handoff, and export.
- Make project and voice-over handoff explicit and typed so received script
  material lands as project documents or editable drafts intentionally, not as a
  hidden carryover of live-session state.

This is the correct Apple-grade foundation:

- one script truth
- multiple safe package views
- explicit distribution scope
- no spooky text drift across devices or modes

## 3. Why This Matters

Without a packaging and distribution policy, script flows will collapse into
ambiguous behavior:

- coach and actor think they are looking at the same script but actually hold
  different revisions
- notes and supporting docs travel with unclear authority
- session packages continue to circulate after revocation or rebind
- project and voice-over flows receive stale script state that looks current
- distribution convenience becomes a back door around review and bind rules

The right model is:

- script family
- immutable version
- scoped package snapshot
- explicit distribution grant
- explicit rebind or handoff when meaning changes

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Script_and_Teleprompter_Domain_Spec_v1.md`
- `STS_Script_Versioning_and_Remote_Request_Policy_v1.md`
- `STS_Script_Suggestion_and_PreSession_Edit_Workflow_v1.md`
- `STS_Script_and_Doc_Presentation_Spec_v1.md`
- `STS_Remote_Coach_Console_Interaction_Spec_v1.md`
- `STS_Project_Ingest_Defaults_and_Promotion_Rules_v1.md`

It turns script identity and live binding into a transport and handoff model:

- what gets packaged
- who may receive it
- what scope it carries
- how it expires or evolves

## 5. Product Laws

## Law 1: A package is not script truth

The package distributes a view of one script version and its scoped companions.
It does not become the canonical source of future edits.

## Law 2: Every package points to one explicit script version

No serious script package should be ambiguous about which `scriptVersionID` it
represents.

## Law 3: Live distribution must respect live binding

A live-session package must reference the authority-owned current binding epoch
and becomes stale when that binding changes.

## Law 4: Supporting docs travel as companions, not silent script edits

Sides, notes, prep docs, cue sheets, and reference docs may be packaged beside
the script, but they must not masquerade as live script mutation.

## Law 5: Distribution scope must be explicit and revocable

A package sent for prep, live coaching, session-retained review, or project
handoff must carry its scope and expiry truth with it.

## Law 6: Project handoff and live distribution are different intents

A package suitable for live coaching is not automatically a project document
package, and a project package must not silently alter live session truth.

## Law 7: Recording freezes live-significant package mutation

During active recording, live-significant text, structure, anchor, and package
membership changes are forbidden.

## Law 8: Rebind or redistribution must be visible

When the bound script version changes, downstream clients must reconcile to the
new binding or lose active request power rather than quietly guessing.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Script family

The durable document identity represented by `scriptID`.

## 6.2 Script version

An immutable revision represented by `scriptVersionID`.

## 6.3 Script package

A scoped immutable manifest that references one script version and zero or more
companion records needed for a specific workflow.

## 6.4 Companion record

A non-script item that may travel with a package.

Examples:

- presentation preset
- cue sheet
- role note bundle
- supporting reference doc
- prep checklist

## 6.5 Distribution scope

The policy context that explains who may receive a package, for what purpose,
and until when.

## 6.6 Session package

A script package used for active or recently completed live session work.

## 6.7 Project handoff package

A package meant to place script material into `STSDirector` project workflows.

## 6.8 Voice-over package

A package meant for local studio or delivery workflows where script, notes, and
selected outputs need to stay aligned.

## 7. Package Components

Every serious script package should separate required and optional components.

### Required core fields

- `packageID`
- `packageKind`
- `scriptID`
- `scriptVersionID`
- `packageVersion`
- `distributionScope`
- `createdAt`
- `createdBy`
- `policyVersion`

### Recommended workflow fields

- `bindingEpochSeen` where live scope applies
- `anchorMapHashSeen`
- `presentationPresetRef`
- `supportingDocRefs`
- `noteBundleRefs`
- `expiresAt`
- `revocationRef`
- `lineageRef`

Important rule:

- the package must answer what script version it represents and whether that
  representation is still current for its intended use

## 8. Package Kinds

The first serious foundation should use a small set of stable package kinds.

Recommended kinds:

- `prepPackage`
- `sessionPackage`
- `retainedSessionPackage`
- `projectHandoffPackage`
- `voiceOverPackage`
- future `deliveryPackage`

## 8.1 `prepPackage`

Use for:

- pre-session review
- prep collaboration
- owner and coach suggestion review

Contents may include:

- one candidate or ready script version
- supporting prep docs
- bounded presentation presets
- suggestion summaries later

Important rules:

- may reference a `ready` or `candidate` version
- does not create live binding by itself

## 8.2 `sessionPackage`

Use for:

- active live coaching
- actor/coach alignment during the bound session

Contents may include:

- current bound script version
- binding epoch reference
- allowed presentation preset
- session-scoped supporting docs

Important rules:

- becomes stale when binding epoch changes
- does not permit unauthorized text mutation

## 8.3 `retainedSessionPackage`

Use for:

- limited post-session review
- session-retained coaching follow-up

Contents may include:

- the last bound script version
- session note bundles
- retained review references

Important rules:

- remains review-scoped
- does not imply project adoption

## 8.4 `projectHandoffPackage`

Use for:

- bringing script material into `STSDirector`
- attaching a session script, notes, and companions to a project

Contents may include:

- one explicit script version
- supporting docs
- role notes
- session note bundles
- reference linkage to related media or review artifacts

Important rules:

- should land first as project documents or review attachments
- editable draft creation remains explicit

## 8.5 `voiceOverPackage`

Use for:

- local VO prep or session handoff
- package-aligned script, notes, and selected output context

Contents may include:

- selected script version
- cue or performance notes
- selected output references
- delivery or take notes

Important rules:

- local workflow convenience must not rewrite live capture binding history

## 9. Distribution Scope Model

Package distribution should use explicit scopes, not vague sharing.

Recommended scopes:

- `ownerLocal`
- `prepCollab`
- `liveSession`
- `sessionRetained`
- `projectAttached`
- `exportedSnapshot`

## 9.1 `ownerLocal`

Use for:

- owner-only prep and review
- device-to-device owner workflow later

## 9.2 `prepCollab`

Use for:

- coach or collaborator prep review before binding
- suggestion review with bounded companions

Important rule:

- prep collaboration does not allow collaborators to bind versions on behalf of
  the owner

## 9.3 `liveSession`

Use for:

- actively bound coaching and reading contexts

Important rule:

- clients must reconcile to the current binding epoch or lose live script power

## 9.4 `sessionRetained`

Use for:

- limited post-session review and cleanup

Important rule:

- expiry and revocation must be real

## 9.5 `projectAttached`

Use for:

- project-visible script materials inside `STSDirector`

Important rule:

- attached visibility is not the same as editable script authority

## 9.6 `exportedSnapshot`

Use for:

- explicit package export for archive, delivery, or external workflow later

Important rule:

- exported packages are snapshots, not live synchronization channels

## 10. Distribution by Role

Different roles should receive different package kinds and scopes.

### Owner

May receive:

- every package kind within owned scope

### Coach or reader

May receive:

- `prepPackage`
- `sessionPackage`
- `retainedSessionPackage` where granted

May not receive by default:

- unrestricted project-handoff packages
- hidden owner drafts

### Editor or manager

May receive:

- curated `projectHandoffPackage`
- selected retained session packages where policy allows

### Support or operator roles

Should not receive normal collaboration packages by default.
They should use governed evidence or operator tooling paths instead.

## 11. Live Binding and Rebind Interaction

Packages do not replace the live binding model.

Recommended rules:

- live session truth remains the authority-owned binding record
- a `sessionPackage` must carry `scriptVersionID`, `bindingEpochSeen`, and
  `anchorMapHashSeen`
- when the live binding changes, old session packages become stale
- reconnect should republish current binding before remote script power returns

Do not:

- let a stale package drive new anchor requests
- guess rebind compatibility from `scriptID` alone

## 12. Supporting Documents and Companion Rules

Supporting docs should travel beside the script as typed companions.

Recommended companion classes:

- `prepDoc`
- `sessionDoc`
- `cueSheet`
- `coachNoteBundle`
- `presentationPreset`
- future `commentPackage`

Important rules:

- companion records do not silently change script text
- companions may be filtered by role and scope
- removing a companion from a package does not imply a new script version unless
  live-significant meaning changes

## 13. Package Validity and Staleness

Packages should answer whether they are current for their intended use.

Recommended validity states:

- `current`
- `stale`
- `revoked`
- `expired`
- `archived`

### `current`

The package matches current policy and, where relevant, current binding truth.

### `stale`

The package still exists but no longer reflects the latest live or prep truth.

Examples:

- bound version changed
- companion set changed materially
- project handoff package superseded by a newer explicit export

### `revoked`

Access was withdrawn explicitly before ordinary expiry.

### `expired`

The package's scope window ended.

### `archived`

The package is retained historically but is not an active collaboration object.

## 14. Project Handoff Rules

Project handoff should preserve script truth while changing workflow intent.

Recommended rules:

- a `projectHandoffPackage` should land as project documents or project review
  attachments first
- if the owner wants editable script work inside a project, that should create
  an explicit new draft or working context tied back to the packaged version
- project attachment should preserve script version lineage, session references,
  and note linkage
- project handoff must not silently rebind any active session

Important rule:

- bringing script material into a project changes surface and workflow, not the
  historical fact of what version was live during a session

## 15. Voice-Over and Export Guidance

Script packages should support future studio and delivery flows without becoming
ambiguous.

Recommended rules:

- `voiceOverPackage` may pair one script version with cue notes, recording notes,
  and selected output references
- explicit export packages may snapshot script plus references for delivery or
  archive later
- exported packages should be labeled as snapshots and never as live bindable
  by default

## 16. Retention and Revocation

Retention should follow scope and policy, not convenience.

Recommended rules:

- `liveSession` packages expire or stale quickly
- `sessionRetained` packages persist only as long as the retained review window
- `projectAttached` packages persist while project attachment remains valid
- operator or governance hold may preserve package records longer, but as a
  distinct governed state

When revoked:

- package access should fail cleanly
- downstream clients should lose active use rights
- historical lineage may remain where policy requires

## 17. Audit and Lineage Requirements

Every package workflow should preserve enough metadata to answer:

- which script version was distributed
- to whom and under what scope
- whether it reflected live binding or prep state
- when it became stale, revoked, or expired
- whether it later entered a project or export flow

Recommended events:

- package created
- package distributed
- package opened
- package stale
- package revoked
- project handoff attached
- editable draft created from package

## 18. Phased Delivery

## Phase 1

- freeze package kinds
- freeze distribution scopes
- freeze package validity model
- freeze project handoff and live-session separation

## Phase 2

- add richer companion bundles
- add stronger exported snapshot workflows
- add package utilities for voice-over and delivery lanes

## Phase 3

- add advanced external collaboration packaging later
- add richer comment packages and revision digests later
- add more automated redistribution helpers without weakening explicit scope

## 19. Final Recommendation

Lock this now:

- script packages should be immutable scoped snapshots around one explicit
  script version
- live packages must respect binding epoch truth
- supporting docs travel as companions, not hidden live edits
- project handoff and live distribution are different package intents
- revocation, expiry, and staleness must be explicit and auditable

If STS gets this boundary right now, script material can move across prep, live,
project, and delivery workflows without losing version truth or owner authority.

End of document.
