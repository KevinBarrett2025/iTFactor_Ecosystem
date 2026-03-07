# STS Owner Library Browser and Inbox Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the owner-facing library browser and inbox model for `STSDirector` on macOS.

It answers:

1. How the owner should browse capture-side library metadata on the Mac
2. How the Mac should present newly available pulls, transfer jobs, and intake exceptions
3. How the browser differs from the inbox
4. How owner media discovery stays separate from coach review surfaces and private backups
5. How selected takes become Mac-managed project assets
6. How this model should scale into a more pro-capable system without turning into a Finder clone

This is a product and systems-boundary spec.
It is not a UI mockup or implementation ticket list.

## 2. Core Decision

Recommendation:

- Build two distinct owner-only surfaces in `STSDirector`:
  - an `Owner Library Browser` for metadata-first discovery
  - an `Inbox` for arrivals, transfer state, project-intake decisions, and exceptions
- Keep the browser searchable, stable, and non-destructive.
- Keep the inbox finite, actionable, and state-driven.
- Never treat iCloud backup folders, scoped coach review artifacts, or raw filesystem browsing as the primary owner library experience.
- Require explicit owner action before items become serious Mac editing assets.

This is the correct Apple-grade posture:

- discover clearly
- import deliberately
- separate state from storage
- keep source, review, and backup boundaries legible

## 3. Why This Matters

If the owner’s Mac has only one vague “library” surface, the product will quickly become confusing:

- the user will not know what is merely discoverable versus what is already local
- transfer failures will be buried inside ordinary browsing
- review artifacts may look like source masters
- backup locations may be mistaken for active source truth
- newly pulled media may enter projects without deliberate organization

The right model is:

- browser for broad discovery
- inbox for action and exceptions
- project library for fully adopted Mac work

Those are different jobs and should stay different.

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Owner_to_Director_Media_Pull_Model_v1.md`
- `STS_Capture_Library_Metadata_Index_Model_v1.md`
- `STS_Project_and_Asset_Management_Spec_v1.md`
- `STS_Import_and_Reference_Media_Mode_Spec_v1.md`
- `STS_Project_Template_and_Derived_Artifact_Spec_v1.md`

It turns those storage and transfer rules into a concrete product surface for the owner on macOS.

## 5. Foundational Vocabulary

These terms should be locked now.

## 5.1 Owner Library Browser

The searchable Mac surface that shows owner capture-library metadata and lightweight previews without assuming source media is already local.

## 5.2 Inbox

A bounded owner-action queue for:

- new candidate items
- active transfer jobs
- ready-for-project items
- issues that need operator attention

## 5.3 Intake item

An item in the inbox representing a take, session, collection, or transfer job that requires a next action.

## 5.4 Intake decision

An owner action that determines what happens next to an inbox item.

Examples:

- pull now
- add to project
- create new project
- keep indexed only
- retry
- dismiss from inbox

## 5.5 Indexed item

An owner-library item that is discoverable in the browser but not yet materialized into Mac-managed project storage.

## 5.6 Project-ready item

A pulled or prepared item that is safe to assign into a project.

## 5.7 Intake exception

A state that blocks or complicates the normal intake path.

Examples:

- source unavailable
- device offline
- pull failed
- checksum mismatch
- permission revoked
- local storage insufficient

## 6. Product Laws

## Law 1: Browser and inbox are different product surfaces

The browser is for discovery and decision support.
The inbox is for action and exception resolution.

## Law 2: Owner-only means owner-only

The owner library browser must not become visible to remote coach or reader roles.

## Law 3: Backup is never the browser root

Private backup storage, including iCloud Drive backup repositories, must not appear as the owner library tree inside `STSDirector`.

## Law 4: Shared review is visually and behaviorally distinct

Review artifacts may be attachable or inspectable elsewhere, but they must never masquerade as owner source items in the browser.

## Law 5: Intake must be explicit

No item should silently jump from “indexed on capture side” to “fully adopted Mac project asset” without a clear owner action or explicit automation rule later.

## Law 6: Inbox is not a dumping ground

Items should leave the inbox when resolved, dismissed, or promoted into their next durable state.

## Law 7: Project truth begins at managed materialization

Real editing on Mac should still depend on managed import and lineage, not on browse-only metadata state.

## Law 8: Exceptions must be first-class

Transfer problems, stale metadata, and policy restrictions must be visible and explainable, not hidden behind disabled buttons.

## 7. Information Architecture

`STSDirector` should treat these as separate navigation surfaces:

- Home
- Projects
- Owner Library
- Inbox
- Shared Review or Session Review surfaces

This matters because:

- Owner Library is discovery across owned capture history
- Inbox is operational intake and exception handling
- Projects are active Mac work
- Shared Review is a scoped collaboration surface

Do not collapse these into one giant sidebar bucket.

## 8. Owner Library Browser

## 8.1 Primary job

The owner library browser should let the owner answer:

- what do I have
- what is worth bringing to Mac
- what is already here
- what is selected or favorited
- what still needs action

## 8.2 What the browser should show

The browser should show metadata-first records such as:

- sessions
- takes
- selection sets
- favorites and finals
- recently captured items
- recently rated items
- items already linked to Mac projects

It should show lightweight previews where allowed:

- thumbnails
- durations
- waveform summary later
- capture date
- device origin
- script or role references

## 8.3 Recommended browser sections

Recommended top-level owner browser views:

1. `Recent`
2. `Sessions`
3. `Takes`
4. `Selects`
5. `Already in Director`
6. future `Smart Collections`

These are projections, not different storage systems.

## 8.4 Entry card or row model

Each visible browser entry should be able to show:

- title or take label
- session or project relationship
- thumbnail
- duration
- owner rating or select status
- pull eligibility
- availability state
- freshness state
- whether it is already in `STSDirector`
- whether there is related inbox activity

## 8.5 Detail inspector

Selecting an item in the browser should reveal a detail panel with:

- key metadata
- session context
- related takes
- current Mac adoption status
- pull options
- project suggestions later
- latest coach feedback summary if separately available

The inspector should help decisions.
It should not be the hidden place where critical transfer failures are buried.

## 8.6 Browser actions

Recommended actions from the browser:

- preview metadata and lightweight proxy if available
- request pull
- add to pull queue
- create project from selection
- add to existing project after materialization
- reveal related inbox state
- mark for later

Actions that require source transfer should hand off into inbox state or transfer state explicitly.

## 9. Inbox

## 9.1 Primary job

The inbox should help the owner answer:

- what just arrived
- what is ready to organize
- what is transferring
- what failed
- what needs a decision before work can continue

## 9.2 Inbox is not notifications

The inbox is a workflow surface, not a passive notification feed.

That means:

- each item has a clear state
- each item offers bounded actions
- resolved items leave the default inbox views

## 9.3 Recommended inbox buckets

Recommended initial buckets:

1. `Ready to Pull`
2. `In Transfer`
3. `Ready for Project`
4. `Needs Attention`
5. future `Review Updates`

### `Ready to Pull`

Use for:

- owner-marked candidates from capture side
- recently captured selects the owner may want on Mac
- saved pull sets

### `In Transfer`

Use for:

- preparing transfer packages
- transferring payloads
- validating checksums
- materializing managed copies

### `Ready for Project`

Use for:

- successful pulls not yet assigned into a project
- newly materialized batches
- prepared assets waiting for template or project choice

### `Needs Attention`

Use for:

- transfer failures
- offline dependencies
- stale index entries blocking action
- storage pressure
- integrity mismatch
- policy or permission restrictions

### future `Review Updates`

Reserved for later if the owner wants one place to notice inbound coach-review deltas without mixing them into the owner source browser.

## 9.4 Inbox entry model

Every inbox item should show:

- item type
- current state
- why it is here
- available next actions
- age or timestamp
- related project or session context
- transfer or readiness summary

## 9.5 Inbox actions

Recommended actions:

- pull now
- retry
- pause or cancel transfer
- create new project
- add to existing project
- open in browser
- reveal diagnostics
- dismiss from inbox after resolution

Dismiss should remove it from default attention views.
Dismiss should not delete the underlying source or project asset.

## 10. State Model

The browser and inbox should share a common state vocabulary.

Recommended states:

- `indexed`
- `staleMetadata`
- `eligibleToPull`
- `queued`
- `preparing`
- `transferring`
- `validating`
- `materialized`
- `projectReady`
- `alreadyManaged`
- `attentionRequired`
- `restricted`

Guidance:

- browser uses these states for visibility and filtering
- inbox uses these states for action routing
- project library should only receive items once they reach `materialized` or `alreadyManaged`

## 11. Search, Filter, and Sort

The owner library browser should support serious search from day one.

Recommended filters:

- date captured
- session
- role or script
- owner rating
- selected or final
- pull eligibility
- already in Director
- capture device
- availability
- unresolved inbox state

Recommended sort modes:

- most recent
- oldest
- session grouped
- selected first
- not yet pulled
- recently updated

The inbox should support lighter filtering:

- bucket
- state
- project assignment status
- newest first
- attention severity

## 12. Project Intake Flows

The main project-intake flows should be explicit.

## 12.1 Browser to inbox

Use when:

- the owner finds media in the browser and decides to bring it to Mac

Behavior:

- action creates or updates inbox transfer items
- the user sees honest progress and outcome

## 12.2 Inbox to new project

Use when:

- pulled items are ready but not yet organized

Behavior:

- owner chooses project template or type
- selected items become managed project assets
- lineage begins immediately

## 12.3 Inbox to existing project

Use when:

- owner knows where the new material belongs

Behavior:

- assign selected project-ready items into the destination project
- preserve origin metadata and transfer history

## 12.4 Keep indexed only

Use when:

- the owner wants discovery without Mac adoption yet

Behavior:

- item remains in browser
- it does not pollute project assets
- it leaves the inbox once no action is pending

## 13. Visual and Behavioral Separation Rules

The product should make these distinctions obvious:

- owner indexed item versus local managed asset
- owner source candidate versus shared review artifact
- ready-for-project versus attention-required
- browser context versus inbox context

Recommended cues:

- persistent badges or chips for source mode and readiness
- separate iconography for review-attached versus owner-eligible items
- explicit status text instead of only color

This is important for enterprise-grade clarity.

## 14. Failure and Recovery

The inbox is where recovery should happen.

Recommended recoverable scenarios:

- iPhone or iPad not reachable
- cloud metadata visible but source not currently available
- low local disk space
- interrupted transfer
- checksum or validation failure
- asset already imported elsewhere
- policy conflict or revoked availability

The owner should get:

- a clear reason
- the safe next action
- a way to reopen the source browser context
- a way to inspect diagnostics if needed

## 15. Privacy and Permissions

The owner library browser is a private owner surface.

Rules:

- coach roles cannot query this surface
- inbox items derived from owner pulls remain owner-scoped unless separately shared
- shared review artifacts may be linked to owner items, but not merged into owner source identity
- no backup-root path exposure in ordinary browser or inbox views

## 16. Automation Boundary

Later automation may improve the flow, but should not erase the model.

Possible future automation:

- auto-add owner-selected finals to `Ready for Pull`
- auto-group session pulls
- suggest destination projects
- auto-clear resolved transfer items after a grace window

Even then:

- automation must stay inspectable
- project adoption must remain intelligible
- owner should still be able to see what happened and why

## 17. Phased Delivery

## Phase 1

Ship the owner browser and inbox as simple but strong foundations.

Deliver:

- metadata-first owner browser
- explicit pull actions
- inbox buckets for transfer and attention states
- project-ready handoff

## Phase 2

Add deeper project intake and recovery.

Deliver:

- batch intake decisions
- richer diagnostics
- project suggestions
- more complete transfer history

## Phase 3

Add advanced pro features.

Deliver:

- smart collections
- automation rules
- richer search facets
- deeper integration with future collaboration and AI organization layers

## 18. Final Recommendation

Lock `STSDirector` around two owner-intake surfaces:

- `Owner Library` for metadata-first discovery
- `Inbox` for action, readiness, and exceptions

Do not let the Mac experience drift into:

- backup browsing
- one giant undifferentiated media list
- hidden transfer behavior
- review artifacts masquerading as source masters

Build the owner workflow so it stays legible:

- discover in the browser
- act in the inbox
- work in projects
