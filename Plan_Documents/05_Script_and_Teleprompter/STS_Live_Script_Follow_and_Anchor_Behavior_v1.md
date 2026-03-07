# STS Live Script Follow and Anchor Behavior

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how live script-follow behavior, anchor progression, and recovery should work across `STSCapture` and `STSDirector` during rehearsal, coached sessions, and active recording.

It answers:

1. What "follow" means in STS
2. How anchor truth should drive teleprompter movement
3. How automatic tracking, manual control, and remote requests should interact
4. How the actor’s visible reading position should stay stable during live work
5. How low-confidence or degraded tracking should recover without losing place
6. How iPhone, iPad, and macOS should share one follow contract while rendering differently

This is a product and systems-boundary spec.
It is not a speech-model implementation file or a UI mockup.

## 2. Core Decision

Recommendation:

- Treat live script follow as an authority-owned anchor progression system, not as a scroll-offset problem.
- Drive teleprompter movement from one canonical active anchor plus a bounded follow state.
- Keep automatic tracking confidence-aware and reversible, with clean fallback into manual hold instead of jittery guesswork.
- Treat remote coach script jumps and follow requests as intents that the authority device interprets and applies.
- Protect the actor’s reading continuity over raw command responsiveness.

This is the correct Apple-grade foundation:

- one live reading truth
- no dual-write anchor drift
- predictable recovery under uncertainty
- remote collaboration without surprise jumps

## 3. Why This Matters

If follow behavior is not formalized, the system will decay into the worst teleprompter failure modes:

- small confidence swings causing visual jitter
- manual adjustments fighting automatic tracking
- remote requests unexpectedly yanking the actor to a new region
- iPhone and iPad interpreting the same script state differently
- recovery after disconnect or low-confidence drift feeling random

The right model is:

- one active anchor
- one explicit follow state
- one bounded manual offset model
- stable rendering windows
- deliberate recovery paths

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Script_and_Teleprompter_Domain_Spec_v1.md`
- `STS_Script_and_Doc_Presentation_Spec_v1.md`
- `STS_Remote_Coach_Console_Interaction_Spec_v1.md`
- `STS_Realtime_Session_Protocol_Spec_v1.md`
- `STS_Live_Control_Surface_Command_Map_v1.md`

It turns shared script truth into live progression rules:

- where the actor currently is
- how the system advances that position
- what happens when confidence drops
- how remote script guidance enters safely

## 5. Product Laws

## Law 1: Follow truth is anchor-based, not pixel-based

The canonical live position is an anchor and follow state, never a raw scroll offset.

## Law 2: Authority owns the active anchor

During live sessions, only the authority device may commit active-anchor changes.

## Law 3: Automatic follow must earn trust

Auto-follow should advance only when confidence, context, and continuity support it.
When that is not true, the system should hold position instead of guessing aggressively.

## Law 4: Manual control is a real mode, not an interruption

When the actor or authority user takes manual control, the system should enter an explicit manual state and stop pretending auto-follow is still in charge.

## Law 5: Remote script control is advisory

The coach may request anchor jumps, pauses, or follow-mode changes, but the authority device determines the visible result.

## Law 6: Recording prioritizes visual continuity

During active recording, sudden jumps, oscillation, and competing follow sources must be strongly constrained.

## Law 7: Recovery should be bounded and legible

When tracking confidence drops, network degrades, or the actor manually corrects position, the system must recover through explicit state transitions rather than hidden heuristics.

## Law 8: Platform density may differ, meaning may not

iPhone, iPad, and macOS may show different amounts of context, but the same anchor and follow state must represent the same live script truth.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Active anchor

The canonical anchor that currently represents live script position on the authority device.

## 6.2 Follow state

The bounded mode describing how the system is maintaining or not maintaining live progression around the active anchor.

## 6.3 Reading window

The visible slice of script content centered around or biased from the active anchor for actor presentation.

## 6.4 Manual offset

A temporary authority-owned visual displacement from the automatically suggested anchor window.

## 6.5 Follow confidence

A bounded quality signal indicating how trustworthy the current automatic progression signal is.

## 6.6 Anchor jump request

A remote or local request asking the authority device to move active anchor to a different location.

## 6.7 Recenter

The act of returning the visible reading window to a stable position around the committed active anchor.

## 6.8 Recovery anchor

A durable anchor suitable for regaining stable script position after drift, disconnect, or low-confidence fallback.

## 7. Canonical Live Position Model

The live follow model should be driven by one canonical state bundle.

Recommended live position fields:

- `scriptID`
- `scriptVersion`
- `activeAnchorID`
- `anchorOrdinal`
- `followState`
- `followConfidenceClass`
- `manualOffsetState`
- `requestedAnchorID` when applicable
- `lastStableAnchorID`
- `recoveryAnchorID`
- `presentationBias`
- `updatedAtAuthorityTime`

Important rule:

- macOS may render and request against this state
- only the authority device may commit it

## 8. Follow States

The first serious implementation should define a small, stable set of follow states.

Recommended states:

- `autoFollow`
- `assistedFollow`
- `manualHold`
- `manualBrowse`
- `pausedAtAnchor`
- `recenterPending`
- `recoveryPending`

## 8.1 `autoFollow`

Meaning:

- tracking confidence is sufficient
- active anchor may advance automatically
- reading window remains coupled to authority progression rules

Use when:

- rehearsal or live session is stable
- confidence stays within acceptable bounds

## 8.2 `assistedFollow`

Meaning:

- automatic tracking is still active but more conservative
- anchor advancement requires stronger confirmation or slower movement

Use when:

- confidence is mixed
- phrase matching is noisy
- the session is still likely recoverable without manual takeover

## 8.3 `manualHold`

Meaning:

- active anchor is fixed
- the visible reading window may be nudged but no automatic progression occurs

Use when:

- actor or authority user wants stable reading
- confidence is too low to trust movement

## 8.4 `manualBrowse`

Meaning:

- authority user is intentionally browsing away from the current anchor region
- live tracking is suspended

Use when:

- preparing before recording
- reviewing nearby sections
- accepting or rejecting a jump target before committing

## 8.5 `pausedAtAnchor`

Meaning:

- the system is intentionally holding at a committed anchor without browsing away

Use when:

- the actor wants a beat before continuing
- the coach requested a pause and authority accepted

## 8.6 `recenterPending`

Meaning:

- the visible reading window drifted or was manually offset
- the system plans to settle back to active anchor presentation

## 8.7 `recoveryPending`

Meaning:

- confidence or continuity is insufficient
- the system is trying to regain trustworthy position from a stable anchor or explicit user action

## 9. Follow Confidence Classes

Confidence should be product-bounded, not raw-model-only.

Recommended classes:

- `high`
- `usable`
- `uncertain`
- `lost`

## 9.1 `high`

Meaning:

- automatic progression can advance normally

## 9.2 `usable`

Meaning:

- follow may continue, but with tighter jump thresholds

## 9.3 `uncertain`

Meaning:

- follow should degrade into assisted behavior or hold
- the UI should stop behaving like movement is fully trusted

## 9.4 `lost`

Meaning:

- automatic progression should not advance anchor
- recovery is required

## 10. Anchor Families

The script domain already defines anchors.
Live behavior should use anchor families intentionally.

Recommended live anchor families:

- `segmentStart`
- `segmentMidpoint`
- `segmentEnd`
- `cueAnchor`
- `recoveryAnchor`
- `manualBookmark`

## 10.1 `segmentStart`

Primary for:

- stable reading entry
- restart and retake setup

## 10.2 `segmentMidpoint`

Primary for:

- smooth progression in longer segments
- confidence-aware advancement without page-sized jumps

## 10.3 `segmentEnd`

Primary for:

- committing finished line progression
- recenter after a completed phrase run

## 10.4 `cueAnchor`

Primary for:

- important prompt points
- reader timing beats
- coaching transitions

## 10.5 `recoveryAnchor`

Primary for:

- regain trust after drift
- reconnect and resume

## 10.6 `manualBookmark`

Primary for:

- authority-placed rescue points
- rehearsal navigation

## 11. Reading Window Rules

The actor-facing teleprompter should be a window around active anchor, not a free-scroll document.

Recommended window rules:

- one dominant active line region
- bounded leading context above
- bounded trailing context below
- stable visual bias that does not shift on every token
- recenter movement only when thresholds are crossed

Important rule:

- advancing anchor does not require immediate full-window jump

The window should move in measured steps that preserve readability.

## 12. Auto-Follow Advancement Rules

Auto-follow should advance anchor only when multiple signals agree sufficiently.

Recommended advancement inputs:

- speech or cue matching confidence
- current anchor adjacency
- elapsed time from last advance
- recent manual corrections
- session state
- actor pace stability

Recommended rules:

1. Prefer advancing to nearby anchors over larger jumps.
2. Require stronger confirmation during recording than during rehearsal.
3. If confidence swings near threshold, hold instead of oscillating.
4. After manual correction, briefly suppress automatic aggressive advancement.
5. Never leap across multiple major anchor regions without explicit recovery logic or manual confirmation.

## 13. Manual Control Rules

Manual control must be explicit and safe.

## 13.1 Local authority manual nudge

Allowed:

- small window adjustments
- anchor step backward or forward
- pause follow
- recenter

Rules:

- local authority actions win immediately
- auto-follow should enter `manualHold` or `manualBrowse` as appropriate

## 13.2 Actor-first constraint

During recording:

- large manual jumps should be harder to trigger accidentally
- a local manual action should not create visual chaos

## 13.3 Return from manual mode

Return to automatic progression only by:

- explicit resume action
- successful recovery flow
- authority-approved assisted follow restart

## 14. Remote Coach Request Rules

Remote script interaction must be intent-based and bounded.

Allowed remote request families:

- request anchor jump
- request pause follow
- request resume follow
- request step to nearby anchor
- request focus on a cue region

Important rules:

- remote request does not mutate anchor immediately
- authority evaluates session state first
- during recording, disruptive jumps should be strongly constrained
- the actor should never experience hidden remote browsing

## 14.1 Remote jump handling during live recording

Recommended behavior:

- if request is small and safe, authority may accept and apply
- if request is disruptive, authority may defer, deny, or convert it into a bounded suggestion

## 14.2 Remote browse isolation

The coach on macOS may browse script context locally without changing actor view.

That is essential.
Otherwise normal reading guidance would become dangerous.

## 15. Low-Confidence and Recovery Behavior

Recovery should follow a deterministic order.

Recommended order:

1. degrade from `autoFollow` to `assistedFollow`
2. if uncertainty persists, enter `manualHold`
3. expose nearest recovery anchor candidates
4. let authority confirm recenter or jump
5. resume follow only after confidence stabilizes or manual approval occurs

Important rule:

- low confidence should freeze advancement before it causes visible drift

## 15.1 Reconnect recovery

On reconnect:

- authority republishes canonical active anchor and follow state
- remote console reconciles to that truth
- remote pending requests must not replay blindly

## 15.2 Speech-permission loss or tracking unavailable

Behavior:

- follow falls back to manual-centered modes
- the script system remains fully usable

## 16. Session-State Behavior

Follow behavior should vary by session state.

## 16.1 Prep

Allowed:

- full manual browse
- anchor placement
- bookmark creation
- cue-region review

## 16.2 Live ready

Allowed:

- recenter
- cue alignment
- small remote step requests
- pause or resume follow

## 16.3 Recording

Priority:

- actor continuity
- minimal surprise
- low jitter

Rules:

- stricter auto-advance thresholds
- stricter remote jump acceptance
- manual actions must stay deliberate

## 16.4 Post-take review

Allowed:

- free browse
- anchor analysis
- note-linked bookmarks
- rehearsal setup for next take

## 17. Platform Rendering Differences

The meaning must stay shared while density differs.

## 17.1 iPhone

Should emphasize:

- one actor-first reading window
- minimal context
- low-chrome recovery controls

## 17.2 iPad

Should allow:

- denser context strip
- nearby-anchor map
- stronger rehearsal or prep visibility

## 17.3 macOS coach surface

Should allow:

- broader script context
- local browse without actor mutation
- request affordances tied to authority result

## 18. Observability Requirements

This behavior should produce stable signals for tuning later.

Recommended signals:

- follow-state transitions
- confidence-class transitions
- manual correction frequency
- remote jump request accept or deny rates
- recovery entry and exit counts
- average distance of accepted jumps
- drift-related pauses during recording

## 19. Phased Delivery

## Phase 1

- canonical active anchor model
- explicit follow states
- manual hold and recenter
- remote jump requests as intents
- bounded recording-time jump policy

## Phase 2

- confidence classes
- assisted follow behavior
- recovery anchors and bookmark support
- richer iPad context rendering

## Phase 3

- smarter cue-region requests
- more adaptive pacing controls
- deeper analytics-informed tuning without changing the product contract

## 20. Final Recommendation

Lock this now:

- live script follow in STS should be one authority-owned anchor progression model
- the actor view should move from bounded anchor rules, not raw scrolling
- automatic tracking should degrade gracefully into hold or recovery, never into jitter
- remote coach actions must remain requests, not hidden writes
- reading continuity during recording is more important than reacting instantly to every signal

If STS gets this boundary right now, the teleprompter system will scale from simple coached self-tapes to serious multi-device live sessions without losing trust, readability, or determinism.
