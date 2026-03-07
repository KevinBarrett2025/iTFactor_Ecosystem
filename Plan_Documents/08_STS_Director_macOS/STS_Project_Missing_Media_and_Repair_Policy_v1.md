# STS Project Missing Media and Repair Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `STSDirector` should surface missing media, damaged
artifacts, omitted archive members, and repair opportunities across active and
restored projects.

It answers:

1. Which missing or damaged states the product must recognize
2. How source, derivative, retained artifact, delivery, and archive failures
   should differ
3. Which repairs may happen automatically versus which require explicit user
   choice
4. How restored projects should surface degraded or incomplete material
5. How relink, re-derive, reacquire, and restore differ
6. How diagnostics and project truth should stay honest while repair is in
   progress

This is a product and systems-boundary spec.
It is not an implementation ticket list.

## 2. Core Decision

Recommendation:

- Treat missing media and repair as first-class project state, not as edge-case
  alerts.
- Classify every missing or damaged item by its product role: managed source,
  working derivative, retained review artifact, delivery output, archive
  payload, or future linked reference.
- Allow automatic regeneration only for clearly regenerable artifacts.
- Require explicit user confirmation for meaning-changing repairs such as relink,
  reacquire, promote, or restore from archive.
- Keep active project truth visible while repair is pending: the system should
  say what is missing, what is recoverable, what is blocked, and what action is
  required.

This is the correct Apple-grade foundation:

- missing state becomes understandable
- repair actions stay safe
- archive and restore truth remain honest
- future advanced source modes can grow without chaos

## 3. Why This Matters

Without a dedicated missing-media and repair policy, `STSDirector` will drift
into destructive ambiguity:

- a waveform missing error is treated like a lost master take
- a relink candidate silently replaces the wrong asset
- restored projects look healthy even though key outputs were omitted
- delivery history disappears because local export bytes moved
- linked-reference edge cases leak into managed-first workflows
- users stop trusting what the project can still do

The right model is:

- typed health state
- typed consequence
- typed repair path
- visible project impact
- explicit user confirmation when meaning changes

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Import_and_Reference_Media_Mode_Spec_v1.md`
- `03_Media_Library/STS_Mac_Materialization_and_Storage_Tiering_Policy_v1.md`
- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Archive_and_Restore_Policy_v1.md`
- `08_STS_Director_macOS/STS_Delivery_Export_History_and_External_Handoff_Policy_v1.md`

It turns those storage, import, archive, and delivery laws into one repair
contract:

- what is broken
- how serious it is
- which project features it blocks
- which repair actions are allowed
- what must stay user-confirmed

## 5. Product Laws

## Law 1: Missing state is project truth

If material project state is unavailable, the product must surface that truth
instead of hiding it behind stale thumbnails or optimistic assumptions.

## Law 2: Severity depends on asset class

Missing managed source is not the same as a missing waveform, review proxy, or
externalized delivery byte.

## Law 3: Regenerable artifacts may auto-repair

Only clearly regenerable, lineage-safe artifacts may be rebuilt automatically.

## Law 4: Identity-changing repair is explicit

Relink, reacquire, restore, or substitute actions that could change project
meaning require explicit confirmation.

## Law 5: Repair must preserve lineage

A repaired item should retain or extend its provenance rather than pretending
the old problem never existed.

## Law 6: Archive degradation stays visible after restore

If a restored project is incomplete, later repair may improve it, but the
product must not retroactively pretend the original restore was complete.

## Law 7: Delivery history survives byte loss

Missing local delivery files are a storage problem, not a reason to erase the
delivery ledger.

## Law 8: Managed-first truth remains primary

Future linked-reference repair flows must not weaken the simpler managed-first
truth of the first serious product release.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Missing item

Any asset or artifact expected by project lineage that is unavailable for its
intended use.

## 6.2 Damaged item

An item whose bytes, manifest, checksum, permissions, or structure no longer
match trusted expectations.

## 6.3 Repair action

A bounded operation intended to move an item from unavailable or degraded state
to a truthful usable state.

## 6.4 Relink

An explicit reassociation of project lineage to a candidate external or managed
asset believed to represent the original expected item.

## 6.5 Re-derive

A regeneration of an artifact from trusted source and graph lineage.

## 6.6 Reacquire

An explicit workflow that obtains missing project material again from a lawful
source or archive path.

## 6.7 Repair candidate

A proposed asset or workflow that may resolve a missing or damaged state.

## 6.8 Project health state

The user-visible summary describing whether the project is complete, degraded,
or blocked by missing material.

## 7. Typed Health States

The first serious product foundation should use a small set of stable health
states shared across project diagnostics.

Recommended item health states:

- `ready`
- `regenerating`
- `missing`
- `damaged`
- `omittedByPolicy`
- `externalized`
- `repairPending`
- `relinkRequiredFuture`

## 7.1 `ready`

The item is present and usable for its intended role.

## 7.2 `regenerating`

The item is temporarily unavailable but a safe automatic regeneration is in
flight.

Typical examples:

- waveform rebuild
- preview thumbnail rebuild
- proxy regeneration

## 7.3 `missing`

The item should exist for current project truth but is unavailable.

## 7.4 `damaged`

The item exists in some form but failed validation, checksum, structure, or
other trust checks.

## 7.5 `omittedByPolicy`

The item was intentionally not preserved in an archive or transfer context and
its absence is expected but still relevant.

## 7.6 `externalized`

The item was intentionally placed outside normal local managed storage and the
project knows it may not be locally present.

## 7.7 `repairPending`

The product or user has chosen a repair path, but final usable state is not yet
reached.

## 7.8 Future `relinkRequiredFuture`

Reserve for advanced linked-reference workflows later.

## 8. Health Severity by Item Class

The product should assign consequence by item class, not by generic "missing"
labels.

## 8.1 Managed source

Severity:

- high

Typical impact:

- edit blocked
- export may block
- archive completeness may block

Allowed repair paths:

- restore from archive
- reacquire from lawful source
- future relink only where product rules permit

## 8.2 Working derivative

Severity:

- low to medium

Typical impact:

- preview slower or temporarily unavailable
- editing may continue after regeneration

Allowed repair paths:

- auto re-derive
- explicit rebuild command later

## 8.3 Retained review artifact

Severity:

- medium

Typical impact:

- review context degraded
- approval history may be harder to inspect

Allowed repair paths:

- re-derive where lineage supports it
- restore from archive if preserved
- remain absent with visible note if not critical

## 8.4 Delivery output

Severity:

- medium for local convenience
- low for project truth if ledger survives

Typical impact:

- local resend convenience reduced
- historical record remains

Allowed repair paths:

- regenerate new delivery output from source lineage where still possible
- restore preserved delivery bytes from archive where available
- keep ledger-only state if bytes are intentionally absent

## 8.5 Archive payload

Severity:

- high for restore trust

Typical impact:

- archive validation fails
- restore becomes degraded or impossible

Allowed repair paths:

- reacquire archive payload
- re-create archive from healthy active project if still possible

## 8.6 Future linked reference

Severity:

- medium to high depending on role

Allowed repair paths:

- relink with fingerprint confirmation
- convert to managed copy where allowed

## 9. Project-Level Health States

Project diagnostics should summarize the practical consequence of item issues.

Recommended project states:

- `healthy`
- `degraded`
- `blocked`

## 9.1 `healthy`

No current missing or damaged items block intended workflows.

## 9.2 `degraded`

The project can still function, but some history, previews, or optional
artifacts are missing or damaged.

Examples:

- waveform missing and regenerating
- review proxy absent
- delivery bytes externalized but ledger preserved

## 9.3 `blocked`

The project lacks required truth for one or more core workflows.

Examples:

- managed source missing
- required archive payload damaged during restore
- project manifest unreadable

## 10. Allowed Repair Actions

Repair options should be explicit and typed.

Recommended actions:

- `rederiveArtifact`
- `restoreFromArchive`
- `reacquireFromOrigin`
- future `relinkSource`
- `dismissNonBlockingNotice`

## 10.1 `rederiveArtifact`

Use when:

- trusted source lineage exists
- item is regenerable
- no change in project meaning occurs

May be automatic:

- yes

## 10.2 `restoreFromArchive`

Use when:

- missing project material is preserved in a valid archive
- archive-origin lineage is known

Requires explicit confirmation:

- yes

Reason:

- restore changes local project state materially

## 10.3 `reacquireFromOrigin`

Use when:

- source can be lawfully fetched or imported again
- project lineage knows what is expected

Requires explicit confirmation:

- yes

Reason:

- reacquisition may consume time, bandwidth, or user storage and may pull newer
  policy state into the workflow

## 10.4 Future `relinkSource`

Use when:

- advanced linked-reference mode exists
- fingerprinted candidate matches are available

Requires explicit confirmation:

- yes

## 10.5 `dismissNonBlockingNotice`

Use when:

- issue is informative but not harmful to current user intent

Examples:

- delivery bytes absent but ledger preserved
- omitted optional archive item already acknowledged

## 11. Automatic vs Explicit Repair

The product must draw a hard line here.

Automatic repair allowed only for:

- thumbnails
- waveforms
- previews
- derived proxies
- other lineage-safe working derivatives later

Explicit user action required for:

- replacing or reacquiring managed source
- restoring project material from archive
- choosing among candidate matches
- promoting review or restored material into stronger project roles
- any repair that changes archive, delivery, or source meaning

## 12. Restored Project Repair Rules

Restored projects need special truth handling.

Recommended rules:

- keep original restore completeness result visible
- list missing or omitted items with typed reasons
- allow later repair to improve project usability without rewriting history
- if repair completes an earlier degraded restore, preserve the fact that the
  original restore was degraded and later remediated

Important rule:

- repaired restore is an updated project state, not proof that the first restore
  was complete all along

## 13. Candidate Matching and Confirmation

Repair candidates should be explainable.

Recommended candidate evidence:

- checksum or strong fingerprint match
- filename similarity
- duration
- dimensions
- capture or import timestamp proximity
- project or session context

Confirmation UI should show:

- what is missing
- what candidate was found
- why the candidate looks plausible
- what project references will change

Do not:

- auto-accept ambiguous candidates
- hide that a relink or reacquire changed project lineage

## 14. Delivery and Review Repair Rules

Delivery and review problems should not collapse into source panic.

Recommended rules:

- missing delivery bytes keep their delivery ledger record
- resend should create new delivery history rather than pretending the old file
  returned
- missing retained review artifacts may be restored or re-derived if possible
- absence of non-critical review artifacts should degrade review surfaces, not
  corrupt source edit truth

## 15. Diagnostics and User Messaging

`STSDirector` should expose missing-media truth intentionally.

Recommended surfaces:

- project health badge
- missing-items inspector
- restore or repair panel
- archive diagnostics sheet
- item-level health marker in browser or inspector

Each issue should answer:

- what is missing or damaged
- why it matters
- whether the project is degraded or blocked
- what repair actions are available
- what the product already tried automatically

## 16. Event and Audit Signals

Every serious repair workflow should preserve enough history to answer:

- when the item became missing or damaged
- which project workflows were affected
- whether automatic regeneration was attempted
- which repair action was chosen
- whether repair succeeded, failed, or was canceled

Recommended events:

- item missing detected
- item damaged detected
- regeneration started
- regeneration succeeded
- regeneration failed
- restore repair requested
- reacquire requested
- future relink confirmed
- repair completed
- repair failed

## 17. Future Seams

This policy should leave room for:

- advanced linked-source relink later
- bulk repair tools
- stronger repair recommendations from fingerprints or manifests
- support-facing diagnostics layered on the same truth

Do not build those now.
Do build the repair contract so they fit later.

## 18. Phased Delivery

## Phase 1

- freeze typed health states
- freeze project `healthy/degraded/blocked` model
- freeze automatic-versus-explicit repair law
- freeze archive-degraded repair visibility

## Phase 2

- add stronger repair panels and summaries
- add richer archive-repair assistance
- add better delivery-byte externalization diagnostics

## Phase 3

- add linked-source relink flows later
- add bulk repair orchestration later
- add more intelligent candidate matching later

## 19. Final Recommendation

Lock this now:

- missing media and repair are first-class project truth in `STSDirector`
- severity depends on item class, not generic alert wording
- only lineage-safe derivatives auto-repair
- identity-changing fixes require explicit confirmation
- restored projects keep honest degraded-versus-repaired history

If STS gets this boundary right now, active editing, restored projects, and
future advanced source modes can all stay understandable and trustworthy when
media goes missing or repair becomes necessary.

## 20. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Project_Diagnostics_and_Health_Surface_Spec_v1.md`

Reason:

- missing-media and repair states are now governed, so the next unresolved seam
  is how `STSDirector` should present project health, issue summaries, export
  warnings, archive diagnostics, and actionable repair surfaces without turning
  the Mac UI into admin sludge

End of document.
