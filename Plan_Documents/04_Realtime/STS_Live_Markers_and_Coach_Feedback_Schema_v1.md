# STS Live Markers and Coach Feedback Schema

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the schema and behavioral contract for live markers, coach notes, advisory ratings, and post-take coach feedback in the STS realtime ecosystem.

It answers:

1. What kinds of coach feedback exist
2. How live in-recording markers differ from post-take review feedback
3. How coach feedback relates to existing owner take ratings
4. What fields each feedback record must contain
5. How feedback enters realtime commands, snapshots, and shared review records
6. How revocation, auditability, and retention should work

This is the schema and lifecycle spec for coach collaboration data.
It is not a storage-engine implementation plan.

## 2. Core Decision

Recommendation:

- Preserve the current owner take-rating domain as canonical owner selection truth.
- Add a separate coach-feedback domain for live markers, advisory ratings, notes, and retake recommendations.
- Treat live markers as timeline-anchored annotations created during recording.
- Treat post-take coach feedback as review artifacts attached only after take finalization.
- Make all coach feedback attributable, auditable, role-scoped, and revocable.

This is the right boundary for a coached capture product.

## 3. Why This Matters

Without a clean schema, the system will quickly drift into ambiguity:

- Was that a coach suggestion or an owner decision?
- Was that note created during recording or after replay?
- Did the rating change canonical export selection?
- Is this feedback still visible after access revocation?

Those questions need deterministic answers.

## 4. Relationship to Existing STS Models

Current STS already has:

- canonical owner take ratings
- video markers
- rating guardrails

Current owner take-rating semantics include:

- `unrated`
- `option`
- `finalSelect`
- `rejected`

That model should remain the owner-selection domain.

Current marker semantics already include:

- `good`
- `note`
- `problem`
- `favorite`

Those existing ideas are useful, but the realtime coach system needs richer attribution, phase awareness, session scoping, and permission handling.

## 5. Product Laws

## Law 1: Coach feedback is not owner truth

Coach feedback may influence decisions, but it does not silently mutate canonical owner selection state.

## Law 2: Live and post-take feedback are separate domains

Live markers exist during performance.
Post-take review feedback exists only after take finalization.

## Law 3: Every feedback record is attributable

The system must always know:

- who created it
- when
- in what role
- in what session context

## Law 4: Feedback scope is revocable

When coach access is revoked, access to coach-created shared review records must follow the revocation policy.

## Law 5: Snapshot truth beats local guesswork

Remote clients should render feedback state from authority-approved snapshots or scoped review records, not from unaudited local-only memory.

## 6. Feedback Domains

The system should have four primary coach-feedback domains.

## 6.1 Live markers

Created during recording or active performance.

Purpose:

- mark moments
- capture coaching breadcrumbs
- support retake reasoning

## 6.2 Live notes

Created during active performance.

Purpose:

- short contextual coaching notes
- follow-up reminders
- nuance beyond simple marker tags

## 6.3 Advisory take ratings

Created after take finalization.

Purpose:

- quick coach evaluation
- prioritization of replay or retake
- later retained review insight

## 6.4 Retake recommendations

Created after review or at end of take.

Purpose:

- tell the actor whether to move on or go again
- capture the reason for next action

## 7. Primary Schema Families

Recommended primary schema families:

- `LiveMarkerRecord`
- `CoachNoteRecord`
- `CoachAdvisoryRatingRecord`
- `CoachRecommendationRecord`
- `TakeFeedbackBundle`

## 8. `LiveMarkerRecord`

This is the primary in-recording annotation object.

Required fields:

- `markerID`
- `sessionID`
- `projectID`
- `takeAttemptID`
- `participantID`
- `participantRole`
- `createdAt`
- `timestampSeconds`
- `timebaseKind`
- `markerKind`
- `title`
- `note`
- `anchorContext`
- `recordingPhase`
- `visibilityScope`

## 8.1 Field notes

### `takeAttemptID`

This identifies the in-progress recording attempt, even before a finalized take record exists.

### `timestampSeconds`

This should be relative to the authority recording timebase for the active attempt, not the remote local clock.

### `timebaseKind`

Recommended values:

- `recordingRelative`
- `timelineRelative`

V1 should default to `recordingRelative`.

### `markerKind`

Recommended v1 values:

- `goodMoment`
- `flub`
- `adjustPacing`
- `adjustEmotion`
- `retakeCandidate`
- `generalNote`

### `recordingPhase`

Recommended values:

- `countIn`
- `recording`
- `paused`
- `stopping`

### `visibilityScope`

Recommended values:

- `sessionParticipants`
- `ownerOnly`
- `coachAndOwner`

Default for v1 should usually be `coachAndOwner`.

## 9. `CoachNoteRecord`

This is a richer note object that may be created either during or after a take.

Required fields:

- `noteID`
- `sessionID`
- `projectID`
- `takeRef`
- `participantID`
- `participantRole`
- `createdAt`
- `updatedAt`
- `notePhase`
- `body`
- `anchorContext`
- `linkedMarkerIDs`
- `visibilityScope`

## 9.1 `notePhase`

Recommended values:

- `live`
- `postTake`
- `retainedReview`

## 10. `CoachAdvisoryRatingRecord`

This is the post-take evaluation record created after a take is finalized.

Required fields:

- `advisoryRatingID`
- `sessionID`
- `projectID`
- `takeID`
- `participantID`
- `participantRole`
- `createdAt`
- `ratingValue`
- `confidence`
- `note`
- `visibilityScope`
- `supersedesRatingID`

## 10.1 `ratingValue`

Recommended coach-advisory values:

- `favorite`
- `strong`
- `maybe`
- `redo`
- `needsDiscussion`

These must remain separate from owner values like:

- `unrated`
- `option`
- `finalSelect`
- `rejected`

## 10.2 `confidence`

Optional but useful field.

Recommended values:

- `low`
- `medium`
- `high`

This is not machine confidence.
It is operator confidence.

## 11. `CoachRecommendationRecord`

This is the next-step coaching decision object.

Required fields:

- `recommendationID`
- `sessionID`
- `projectID`
- `takeID`
- `participantID`
- `createdAt`
- `recommendationKind`
- `reasonCode`
- `note`

## 11.1 `recommendationKind`

Recommended values:

- `moveOn`
- `oneMoreForSafety`
- `redoNow`
- `changePacing`
- `changeEnergy`
- `changeTechnicalSetup`

## 12. `TakeFeedbackBundle`

This is the aggregate object the shared review layer may expose for one finalized take.

Required fields:

- `bundleID`
- `takeID`
- `sessionID`
- `projectID`
- `liveMarkers`
- `coachNotes`
- `advisoryRatings`
- `recommendations`
- `ownerSelectionSummary`
- `retentionPolicy`
- `accessState`

This bundle is especially useful for the session review bin and later retained review surfaces.

## 13. Attribution and Identity Fields

Every coach feedback object should include:

- `participantID`
- `participantRole`
- `displayNameSnapshot`
- `clientInstanceID` where useful

Why:

- attribution
- audit history
- abuse investigation
- UI labeling

## 14. Session and Take Reference Rules

The schema must distinguish:

- in-progress recording attempts
- finalized takes

Recommended reference model:

- live markers attach to `takeAttemptID`
- post-take ratings and recommendations attach to `takeID`
- migration from attempt to take is handled by authority finalization

This keeps live feedback possible even before a persistent take record exists.

## 15. Timebase Rules

Time handling is critical.

Required rule:

- authority device recording clock is source of truth for marker timestamps

Remote clients may submit local interaction time, but the stored canonical marker timestamp should be normalized by authority.

Recommended fields when useful:

- `submittedAtClient`
- `receivedAtAuthority`
- `normalizedAtAuthority`

This helps debugging latency without corrupting marker placement.

## 16. Realtime Command Integration

These records should be created through explicit intent requests.

Recommended command intents:

- `submitLiveMarker`
- `submitCoachNote`
- `submitAdvisoryRating`
- `submitRecommendation`
- `removeOwnFeedback` where policy allows

These commands should be:

- role-scoped
- acknowledged
- idempotent by request ID where possible
- authority validated

## 16.1 Why not mutate locally first

Because coach feedback must be:

- attributable
- normalized to session timebase
- permission-checked
- reflected in snapshot truth

## 17. Snapshot Integration

The snapshot model should expose enough coach-feedback state to render live UX correctly.

Recommended snapshot fields:

- `currentTakeAttemptID`
- `recentLiveMarkers`
- `markerPermissions`
- `feedbackPermissions`
- `lastFinalizedTakeID`
- `latestReviewArtifactState`
- `latestCoachFeedbackSummary`

The snapshot does not need to carry every retained historical note in all cases.
It needs to carry enough active-session truth for current UX.

## 18. Shared Review Integration

After take finalization:

- relevant live markers should be migrated or linked into the take feedback bundle
- coach notes should become attached to the finalized take where appropriate
- advisory ratings and recommendations become review-layer records

This is how the session review bin stays coherent.

## 19. Owner Selection Compatibility

Owner selection state must remain a distinct domain.

Recommended owner fields remain:

- `unrated`
- `option`
- `finalSelect`
- `rejected`

Coach fields should never overwrite these by default.

If a future delegated mode exists:

- changes should be explicit
- source role should be recorded
- delegation scope should be time-bounded

## 20. Mapping to Existing STS Marker Semantics

Current STS marker ideas are still useful.

Recommended compatibility mapping:

- existing `good` -> new `goodMoment`
- existing `note` -> new `generalNote`
- existing `problem` -> new `flub` or issue-related variants
- existing `favorite` -> new `retakeCandidate` or post-take `favorite` depending context

Do not force the legacy marker enum to carry the full future coach schema.
Adapt it deliberately.

## 21. Visibility and Access Rules

Every feedback record should declare who can see it.

Recommended scopes:

- `ownerOnly`
- `coachAndOwner`
- `sessionParticipants`
- `retainedReviewParticipants`

The default for coach feedback should not be public or global.

## 22. Revocation and Retention

When a coach loses access:

- active live feedback visibility should cease according to session policy
- retained feedback may remain in owner records with attribution
- remote coach UI access to those records should end

Recommended retention policies:

- `sessionOnly`
- `retainedWithTake`
- `ownerArchiveOnly`

V1 recommendation:

- live markers and advisory ratings default to `retainedWithTake`
- but remote participant access remains revocable

## 23. Auditability

Every feedback mutation should be auditable.

Recommended audit fields:

- actor session ID
- take attempt or take ID
- actor account or owner reference
- participant reference
- feedback type
- created or updated timestamp
- revoke or delete event if applicable

## 24. Deletion and Editing Rules

Recommended v1 rules:

- coach may edit or remove their own newest note within a short window
- authority may hide or remove inappropriate feedback
- owner can always hide retained coach feedback from shared view

Do not allow silent mutation without audit trail.

## 25. Recommended UI Rendering Rules

## 25.1 Live markers

Render as:

- quick chips
- lightweight timeline pips
- optional list feed in command rail

## 25.2 Advisory ratings

Render as:

- compact labeled badges on review cards
- not as owner take-selection icons

## 25.3 Recommendations

Render as:

- explicit next-step labels
- not buried inside note text

## 26. Failure and Degradation Behavior

Required rules:

- if marker submit is delayed, show pending state
- if authority rejects marker, surface reason safely
- if take finalization has not happened, advisory rating creation is blocked
- if review artifact is pending, notes may still exist but replay is not available

Under degraded network conditions:

- marker submission should be prioritized over richer note payloads where possible
- duplicate submits should collapse via request IDs

## 27. Privacy Rules

Coach feedback may be sensitive.

Rules:

- no feedback should leak outside scoped session or retained review context
- no coach feedback should grant asset access by implication
- feedback data should not broaden library visibility

## 28. Testing Requirements

This schema must be validated with:

- serialization round-trip tests
- command idempotency tests
- timestamp normalization tests
- take-attempt to finalized-take mapping tests
- revocation behavior tests
- snapshot rendering tests
- review bundle aggregation tests

The fixture library should eventually include:

- live marker sample bundles
- advisory rating sample bundles
- retained review bundles
- revoked access bundles

## 29. Phased Delivery Recommendation

## Phase CF0: Schema and contract

Deliver:

- schema types
- serialization rules
- command intents
- snapshot fields

## Phase CF1: Live marker flow

Deliver:

- submit live marker
- authority normalization
- snapshot reflection
- command rail rendering

## Phase CF2: Post-take review flow

Deliver:

- advisory rating record
- coach notes
- recommendation record
- review bundle aggregation

## Phase CF3: Retention and revocation

Deliver:

- retained review policy
- revocation behavior
- audit trail
- access-state transitions

## 30. Recommended Decisions To Lock Now

1. Existing owner `TakeRating` remains canonical owner truth.
2. Coach feedback gets its own separate schema family.
3. Live markers attach to recording attempts, not only finalized takes.
4. Advisory ratings are post-take only.
5. Authority device normalizes timebase.
6. All feedback is attributable and auditable.
7. Revocation affects visibility without corrupting owner-retained records.

## 31. Final Recommendation

Build live markers and coach feedback as a distinct, explicit collaboration layer that sits beside owner take truth rather than replacing it.

If this is done right:

- coaching becomes richer without making selection ambiguous
- session review bins become much more useful
- realtime collaboration remains auditable
- future editor and review workflows gain clean structured data

That is the right schema foundation.

End of document.
