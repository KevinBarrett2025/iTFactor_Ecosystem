# STS Shared Review Browser and Attachment Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how the `Shared Review` destination in `STSDirector`
`Library` mode should browse, inspect, retain, and attach review-scoped
artifacts.

It answers:

1. What `Shared Review` is for inside the Mac app
2. Which review artifacts belong there first
3. How review rows, filters, groupings, and inspectors should behave
4. How review artifacts differ from owner source, project source, and project
   attachments
5. How review items should hand off into project workflows without blurring
   scope or provenance
6. How expiry, retention, and governance hold should affect browsing behavior

This is the interaction contract for the `Shared Review` destination.
It is not a storage-engine or entitlement implementation ticket.

## 2. Core Decision

Recommendation:

- Treat `Shared Review` as a scoped collaboration browser for review artifacts,
  notes, markers, and advisory context.
- Keep it distinct from `Projects`, `Owner Library`, and `Inbox`.
- Let review browsing center on retained review artifacts and review packages,
  not on source media.
- Make project handoff explicit with `projectReviewAttachment` as the default
  first transition.
- Reserve promotion to editable source for a later, explicit, lineage-preserving
  step.
- Surface scope, expiry, and attachment state clearly so review visibility never
  pretends to be permanent ownership.

This is the correct Apple-grade foundation:

- collaboration stays scoped
- projects stay honest
- review artifacts remain useful
- policy and product meaning stay aligned

## 3. Why This Matters

Without a dedicated `Shared Review` interaction model, the Mac app will drift
into one of two weak shapes:

- review material mixed directly into project browsing as if it were ordinary
  project source
- review material hidden behind session-only UI with no serious retained
  browsing or handoff path

That failure mode creates:

- confusion about what is review-only versus project-owned
- accidental over-retention
- weak project handoff behavior
- poor visibility into review scope and expiry
- notes and markers detached from the artifacts they describe

The right model is:

- one scoped review destination
- typed review artifacts
- explicit attachment and promotion paths
- visible retention and expiry truth

## 4. Product Role in the Ecosystem

This document sits between:

- `03_Media_Library/STS_Media_Library_Review_and_Permissions_Spec_v1.md`
- `03_Media_Library/STS_Review_Artifact_Retention_and_Project_Handoff_Policy_v1.md`
- `03_Media_Library/STS_Project_Ingest_Defaults_and_Promotion_Rules_v1.md`
- `08_STS_Director_macOS/STS_Library_Mode_Information_Architecture_v1.md`
- `08_STS_Director_macOS/STS_Project_Detail_Inspector_Grammar_v1.md`
- `08_STS_Director_macOS/STS_Home_and_Project_Browser_Interaction_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`

It turns review policy into product behavior:

- what the `Shared Review` destination lists
- how scoped artifacts are grouped and filtered
- how review context stays attached to the artifact
- how project handoff stays explicit

## 5. Foundational Vocabulary

## 5.1 Shared Review

The `Library` destination for browsing retained review artifacts, review notes,
markers, and project-visible review attachments.

## 5.2 Review artifact

A non-source output or package used for live or post-take review.

Examples:

- `reviewProxy`
- `reviewThumbnail`
- `reviewStill`
- `markerBundle`
- `coachNotePackage`

## 5.3 Review package

A grouped review object that may combine one or more review artifacts plus
linked notes, markers, and session context.

## 5.4 Project review attachment

A project-visible relationship that keeps review material available inside
project workflows without promoting it to editable source.

## 5.5 Review scope

The active policy context that explains why a review artifact remains visible
and who may access it.

## 5.6 Promotion handoff

The explicit transition from project review attachment into project-managed
source.

## 6. Product Laws

## Law 1: Shared Review is not source browsing

The destination must never masquerade as owner library or project source.

## Law 2: Review scope must remain visible

Users should be able to tell whether an item is live-session retained,
project-attached, governance-held, or expired-eligible.

## Law 3: Attachment comes before promotion

The first serious handoff into projects should be `projectReviewAttachment`, not
silent source adoption.

## Law 4: Feedback context stays linked

Notes, markers, and advisory ratings should remain discoverable with the review
artifact instead of being flattened into generic comments elsewhere.

## Law 5: Shared Review remains scoped and revocable

A review item being visible now does not imply indefinite access or ownership.

## Law 6: Review browsing should explain consequence, not just existence

Rows and inspectors should help users see what is attached, what is expiring,
and what still matters.

## Law 7: Expiry and hold are product-visible states

Governance hold, session retention, and attachment state should shape browsing
behavior without turning the destination into an admin console.

## Law 8: Shared Review hands off into projects; it does not absorb them

Users may start from review, but deeper editing and project execution still
belong in project workspaces.

## 7. Primary Job of the Shared Review Destination

`Shared Review` should help the user answer:

- what review material is available
- what context it belongs to
- what notes and markers matter
- what is attached to a project
- what is about to expire or be cleaned up
- what can be handed off next

It should not become:

- a project browser
- an owner media browser
- a general export history surface

## 8. Review Artifact Families

The first serious browsing model should recognize a small typed set of review
families.

Recommended families:

- `reviewProxy`
- `reviewStill`
- `reviewThumbnail`
- `markerBundle`
- `coachNotePackage`
- future `commentPackage`

Important rule:

- family labels should stay visible in rows or inspectors so users never confuse
  a note package with a proxy clip or a still set

## 9. Information Architecture

The first serious `Shared Review` destination should have:

- search
- filter bar
- grouped review list
- optional right-side inspector

Recommended first grouping options:

- `Recent Review`
- `Attached to Projects`
- `Expiring Soon`
- `Retained Session Review`
- `Governance Held` later, only when policy allows that to be user-visible

Important rules:

- groups should reflect review meaning, not storage tier
- group labels should help triage consequence and next step
- review rows should remain compact and type-aware

## 10. Row Model

Rows should remain scannable while still telling the user what kind of review
truth they are looking at.

Recommended row fields:

- review title or artifact label
- artifact family or package type
- primary review-scope chip
- optional supporting chip
- session or project relationship summary
- recency metadata

Recommended primary chips:

- `Session Retained`
- `Project Review`
- `Needs Attention`
- `Expiring`
- `Held` where policy allows surfacing that state

Recommended supporting chips later:

- `Attached`
- `Markers`
- `Notes`
- `Promotion Eligible`

Do not:

- show more than two chips by default
- paste long note excerpts into list rows
- make review rows look identical to project rows

## 11. Filters

Recommended first filters:

- scope
- family
- attached versus unattached
- expiring soon

Reserved later:

- participant or reviewer
- project relationship
- governance state
- artifact freshness

Important rule:

- filters should preserve review identity, not collapse review rows into
  project-like categories

## 12. Inspector Behavior

The inspector should reuse the shared inspector grammar while remaining
review-specific.

Recommended inspector emphasis:

- identity
- scope and retention state
- session or project relationship
- notes and marker summary
- project attachment state
- next action

Recommended action region:

- `Open Review Detail`
- `Attach to Project`
- `Reveal Project Attachment`
- `View Notes`
- `View Markers`
- `Review Promotion Path` later

Important rules:

- destructive cleanup actions should be separated clearly
- governance hold should explain why ordinary cleanup or expiry is paused
- the inspector should explain why a review item matters, not just repeat
  metadata

## 13. Relationship to Projects

Project relationship needs to be clear and honest.

Recommended rules:

- unattached review artifacts remain review-only
- attached artifacts become `projectReviewAttachment`
- attached artifacts should show which project they support
- project review attachments stay visibly review-scoped
- projects may expose linked review attachments without implying those items are
  editable project source

Important rule:

- entering a project from `Shared Review` should preserve the distinction
  between review attachment and project source

## 14. Attachment Workflow

The default handoff from review into project work should be structured and calm.

Recommended first workflow:

1. user selects a review artifact or package
2. user chooses `Attach to Project`
3. app chooses existing project or creates a new one later
4. result becomes `projectReviewAttachment`
5. notes, markers, and session context remain linked

Recommended outcomes:

- `Attached for Review`
- `Already Attached`
- `Blocked by Policy`
- `Needs Better Backing Material` later where promotion would be unsafe

Important rule:

- attachment should not silently materialize editable source

## 15. Promotion Boundary

Some review artifacts may later justify promotion, but `Shared Review` should
stay honest about that boundary.

Recommended rules:

- promotion is a separate explicit action
- promotion should preserve lineage to review origin
- promotion should reveal what backing material is available
- promotion eligibility should be visible but not over-prominent

Do not:

- auto-promote because a user opened a review item repeatedly
- imply that all review proxies are safe editing source

## 16. Expiry, Retention, and Hold

The browser should help users understand what will persist and why.

Recommended retention states:

- `liveSession`
- `sessionRetained`
- `projectReview`
- `governanceHeld`
- `expired`

Recommended browsing behavior:

- `Expiring Soon` appears as a triage grouping or filter
- `projectReview` items remain available while the project claim exists
- `governanceHeld` should suspend normal expiry language
- expired items should disappear from ordinary browsing after cleanup, not
  linger as ghost rows

Important rule:

- user-facing review browsing should explain state simply without exposing
  internal retention implementation

## 17. Relationship to Notes and Markers

Review context is part of the value of the artifact.

Recommended rules:

- rows may summarize presence of notes or markers with compact chips
- inspector should summarize note and marker counts plus most recent activity
- opening a review item should reveal linked feedback context without forcing a
  separate search
- note authorship and advisory role should remain explicit

Important rule:

- feedback should stay advisory and scoped unless a later explicit workflow
  converts it into project-local annotations

## 18. Empty and Sparse States

`Shared Review` should still feel intentional when nothing is retained.

Recommended empty states:

- `No shared review items right now`
- `Retained review clips, notes, and marker bundles will appear here`
- `Project-attached review items remain visible here while their review scope is
  active`

Recommended sparse-state guidance:

- link to recent live sessions when appropriate
- link to project attachments when review exists only through projects

## 19. Phase Delivery

## Phase 1

- freeze `Shared Review` as a distinct Library destination
- freeze row grammar, filter posture, and inspector emphasis
- freeze attachment-before-promotion behavior

## Phase 2

- add richer grouped review packages
- add stronger project cross-links
- add better expiry and attachment triage

## Phase 3

- add deeper reviewer context and governance visibility where justified
- add more advanced comparison or curation flows later
- add stronger promotion guidance later

## 20. Final Recommendation

Lock this now:

- `Shared Review` is a scoped collaboration browser
- review artifacts remain typed and visibly scoped
- project handoff defaults to `projectReviewAttachment`
- promotion stays explicit
- expiry, retention, and hold meaning remain visible
- notes and markers stay linked to review artifacts instead of becoming detached
  residue

If `STSDirector` gets this right now, the review surface can become genuinely
useful without weakening source authority, project truth, or retention policy.

## 21. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Owner_Library_to_Project_Intake_Transitions_Spec_v1.md`

Reason:

- the review destination is now defined, so the next unresolved seam in the
  Library shell is the intake side: how owner-library candidates, inbox states,
  and project creation/adoption transitions should feel end-to-end inside the
  Mac app

End of document.
