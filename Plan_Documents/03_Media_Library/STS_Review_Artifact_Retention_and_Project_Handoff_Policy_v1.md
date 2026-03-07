# STS Review Artifact Retention and Project Handoff Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how shared review artifacts should be retained, when they
should expire, and how they may enter `STSDirector` project workflows without
being confused with owner source media.

It answers:

1. What counts as a review artifact versus source or export
2. Which retention scopes should exist for review artifacts
3. When a review artifact may attach to a project versus become project source
4. How handoff from session review into Mac project work should preserve
   lineage, privacy, and scope truth
5. How holds, audits, and support workflows should affect artifact retention
6. What cleanup and expiry behavior should exist once sharing or project use
   ends

This is a media-governance and project-boundary spec.
It is not a storage implementation ticket list.

## 2. Core Decision

Recommendation:

- Treat review artifacts as explicit retained outputs or scoped attachments, not
  as hidden source masters.
- Separate session review retention from project handoff; an artifact being
  visible after a session does not automatically make it a project asset.
- Allow project handoff first as `projectReviewAttachment`, with explicit
  promotion required before an artifact becomes editable project source.
- Preserve review notes, markers, and advisory feedback as linked context when
  handoff occurs instead of rewriting them into owner source truth.
- Keep governance hold and evidence retention as separate policy paths that can
  preserve review artifacts longer without collapsing them into normal product
  retention.

This is the correct Apple-grade foundation:

- collaboration stays scoped
- project truth stays honest
- privacy and revocation stay real
- retained review material remains useful without pretending to be source

## 3. Why This Matters

Without a dedicated retention and handoff policy, the media model will blur
quickly:

- session review clips will be mistaken for owned source takes
- coaches will assume lingering access to artifacts that should have expired
- projects will silently absorb review material as editable source
- support or trust holds will override product cleanup in ad hoc ways
- notes and ratings will lose lineage when artifacts move across surfaces

The right model is:

- review artifact classes are explicit
- retention scope is explicit
- project handoff is explicit
- promotion is explicit
- expiry and hold behavior stay auditable

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Media_Library_Review_and_Permissions_Spec_v1.md`
- `STS_Project_Ingest_Defaults_and_Promotion_Rules_v1.md`
- `STS_Mac_Materialization_and_Storage_Tiering_Policy_v1.md`
- `STS_Project_Template_and_Derived_Artifact_Spec_v1.md`
- `STS_Project_and_Asset_Management_Spec_v1.md`
- `STS_Audit_Retention_and_Privacy_Policy_v1.md`

It turns those storage, review, and ingest laws into one practical rule set:

- what survives after session review
- what can become a project attachment
- what can become project source
- when cleanup, expiry, or governance hold wins

## 5. Product Laws

## Law 1: A review artifact is not source media

Review proxies, thumbnails, shared note packages, and retained session review
outputs must never masquerade as owner source takes.

## Law 2: Retention scope and project handoff are different decisions

An artifact may remain retained for review without being project-attached, and
it may be project-attached without becoming editable source.

## Law 3: Project handoff defaults to attachment before adoption

The first honest handoff into `STSDirector` project workflows for shared review
material should be `projectReviewAttachment`, not silent source adoption.

## Law 4: Promotion changes meaning and must stay explicit

If a review artifact becomes editable project source, that transition must be
lineage-preserving, policy-allowed, and clearly visible to the user.

## Law 5: Scope expiry must be real

When review scope ends, review visibility and artifact access should contract
unless a distinct project, owner, or governance policy preserves them.

## Law 6: Feedback lineage survives handoff

Coach notes, markers, advisory ratings, and session context should remain linked
to a handed-off artifact or promoted source item without overwriting owner truth
or pretending the feedback came from source ingest.

## Law 7: Governance hold is not product retention

Security, support, audit, or legal preservation may retain artifacts beyond
ordinary product scope, but that preservation must remain a separate governed
state.

## Law 8: Cleanup must respect all active claims

No retained review artifact should be purged while it still has active review
scope, project attachment, promotion dependency, or governance hold.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Review artifact

A non-source output or package created to support live or post-take review,
feedback, or scoped collaboration.

Examples:

- review proxy clip
- review thumbnail set
- annotated preview
- marker bundle
- coach note package

## 6.2 Session review artifact

A review artifact created for one live or recently completed session.

## 6.3 Retained review artifact

A review artifact preserved beyond transient session display because it has
ongoing review, project, or policy meaning.

## 6.4 Project review attachment

A project-visible reference or attachment tied to review context but not yet
counted as editable project source.

## 6.5 Project handoff

The transition that makes a review artifact visible inside a project workflow.

## 6.6 Promotion handoff

The explicit transition from review attachment into `projectManagedSource`.

## 6.7 Retention scope

The bounded policy context that explains why a review artifact still exists and
who may still use it.

## 6.8 Governance hold

A support, trust, audit, or legal preservation state that delays normal purge
or expiry under explicit policy authority.

## 7. Review Artifact Families

STS should recognize a small set of first serious review-artifact families.

Recommended families:

- `reviewProxy`
- `reviewThumbnail`
- `reviewStill`
- `markerBundle`
- `coachNotePackage`
- future `commentPackage`

Important rule:

- these families may support review and decision-making, but none of them imply
  editable source by themselves

## 8. Retention Scope Model

Review artifacts should move through explicit scope states.

Recommended scopes:

- `liveSession`
- `sessionRetained`
- `projectReview`
- `governanceHeld`
- `expired`

### 8.1 `liveSession`

Use for:

- active session review bin
- immediate post-take review surface

Characteristics:

- tightly time-bounded
- role-scoped
- may end as soon as the live collaboration window closes

### 8.2 `sessionRetained`

Use for:

- limited post-session follow-up review
- note cleanup
- owner or coach follow-up within retained session scope

Characteristics:

- still collaboration-scoped
- retained longer than live session
- still revocable and not equivalent to project adoption

### 8.3 `projectReview`

Use for:

- curated project-visible review material
- comparison context inside a project
- retained review outputs linked to project work

Characteristics:

- attached to a specific project
- review-oriented first
- may outlive session scope without becoming source

### 8.4 `governanceHeld`

Use for:

- support investigation
- trust and safety review
- incident analysis
- audit or legal preservation

Characteristics:

- policy-governed
- not user-facing product retention by default
- may preserve artifacts after ordinary scope expiry

### 8.5 `expired`

Use when:

- no active review scope remains
- no project attachment remains
- no governance hold remains

Artifacts in this scope become eligible for cleanup or purge according to their
retention class.

## 9. Review Artifact Lifecycle

Recommended lifecycle:

1. artifact generated for session review
2. artifact appears in `liveSession` scope
3. artifact either expires, moves to `sessionRetained`, or attaches to a
   project as `projectReview`
4. artifact may later promote to source or become governed by hold
5. artifact eventually expires and purges when all active claims are gone

Important rule:

- moving into `projectReview` does not erase prior session scope history

## 10. Project Handoff Modes

The first serious product foundation should support two honest handoff modes for
review material.

## 10.1 Attach to project for review

Use when:

- the project needs review context
- the item supports decision-making or comparison
- source adoption is not yet warranted

Result:

- create a `projectReviewAttachment`
- keep storage in retained review tiers
- preserve note and marker linkage

## 10.2 Promote to editable source

Use when:

- the owner explicitly wants the artifact or its backing asset inside the edit
  graph as real source
- policy allows this artifact family to become project source
- lineage and backing material are sufficient for trusted adoption

Result:

- materialize or bind a new `projectManagedSource`
- preserve linkage to the prior review attachment
- keep review notes as linked advisory context

Important rule:

- promotion must point to trustworthy backing media or a policy-approved
  retained creative output, not merely a convenience proxy

## 11. Handoff Prerequisites

Before a review artifact enters a project, the system should confirm:

- the artifact has stable identity
- the scope that exposed the artifact is still valid
- the artifact family is allowed for the intended handoff
- project type accepts the handoff mode
- storage and lineage requirements are met

Before promotion to source, also confirm:

- promotable backing media or artifact lineage exists
- project and policy permit source adoption
- resulting managed-source materialization can be completed honestly

## 12. Feedback and Lineage Rules

Every retained review artifact should preserve enough metadata to answer:

- which source take or asset family it came from
- which session created it
- which share grant or scope exposed it
- which project, if any, attached it
- whether it later promoted to source
- which note or marker bundles reference it
- whether a governance hold changed its normal retention path

Recommended fields:

- `artifactID`
- `artifactFamily`
- `sessionID`
- `sourceAssetRef`
- `shareGrantID`
- `retentionScope`
- `projectAttachmentID`
- `promotedSourceRef`
- `noteBundleRefs`
- `expiresAt`
- `governanceHoldRef`

## 13. Access and Visibility Rules

Visibility should narrow as soon as scope narrows.

Recommended posture:

- coach or reader roles may see `liveSession` and permitted `sessionRetained`
  artifacts only within their granted scope
- owner may see broader retained review history where product rules allow
- project collaborators may see only artifacts attached into `projectReview`
  scope for that project
- governance-held artifacts should follow operator and audit policy, not normal
  collaborator visibility

Important rule:

- project attachment must not reopen expired session scope for unrelated
  collaborators

## 14. Cleanup and Purge Rules

Cleanup should evaluate all active claims before purging review material.

Do not purge when any of the following are true:

- `sessionRetained` scope still active
- `projectReviewAttachment` still active
- artifact has a live promotion dependency
- governance hold active
- policy-required audit linkage not yet released

Eligible cleanup cases:

- session retention expired with no project attachment
- project review attachment removed and no other claim remains
- artifact superseded and no retention policy preserves the old version

Important rule:

- stale review material may be hidden from ordinary browse before it is fully
  purged if policy needs a grace or restore window

## 15. Support, Trust, and Audit Interaction

Review artifacts may become governed evidence, but that must stay explicit.

Recommended rules:

- support or incident workflows may reference retained review artifacts through
  governed evidence links
- trust or abuse review may place a governance hold on relevant artifacts
- audit systems should record hold placement, release, export, and purge
  eligibility changes

Do not:

- let operator evidence handling silently promote review artifacts into product
  project source
- let governance hold become a hidden product-sharing extension

## 16. Project-Type Guidance

Project type may influence how attached review material is used, but not the
core laws.

### 16.1 `AuditionProject`

Preferred posture:

- attach shared review material for comparison and note context
- promote only when the owner explicitly wants it inside the source set

### 16.2 `CoachingSessionProject`

Preferred posture:

- strongest bias toward `projectReviewAttachment`
- session review material remains review-first unless the project evolves into
  a real editorial workflow

### 16.3 `ReelProject`

Preferred posture:

- review artifacts help selection and reference
- real edit work should bias toward trustworthy managed source after explicit
  promotion

## 17. Phased Delivery

## Phase 1

- freeze review-artifact families
- freeze retention scopes
- freeze attachment-versus-promotion handoff law
- preserve note and marker linkage through handoff

## Phase 2

- add richer collaborator-facing retained review management
- add project attachment utilities and stale-artifact cleanup views
- add stronger governance hold integration where needed

## Phase 3

- add richer review-package families later
- add automation proposals for handoff while keeping explicit confirmation for
  meaning-changing promotion

## 18. Final Recommendation

Lock this now:

- review artifacts should remain typed, scope-bound, and distinct from source
- retained session review does not equal project adoption
- project handoff should start as review attachment, not silent source
- promotion into source must be explicit, policy-safe, and lineage-preserving
- cleanup must respect project attachment, review scope, and governance hold

If STS gets this boundary right now, shared review will stay useful and
trustworthy without corrupting project truth or privacy boundaries.

## 19. Recommended Next Planning Document

Create next:

- `05_Script_and_Teleprompter/STS_Script_Packaging_and_Distribution_Policy_v1.md`

Reason:

- review retention and project handoff are now governed, so the next unresolved
  seam in the chain is how script packages move between owner, coach, session,
  and project contexts without breaking version truth

End of document.
