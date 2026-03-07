# STS Live Control Surface Command Map

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the canonical live control-surface command map for `STSCapture` on iPhone and iPad.

It answers:

1. Which live controls belong on the authority capture surface
2. Where each control family should appear
3. How local control, remote request, and passive status should differ visually
4. How visible controls should change across live session states
5. How iPhone and iPad should stay semantically aligned while differing in density
6. How command acknowledgement and rejection should be reflected on the authority device

This is a product and systems-boundary spec.
It is not a backend transport schema or implementation ticket list.

## 2. Core Decision

Recommendation:

- Build one canonical command map for the `STSCapture` live surface and reuse it across iPhone and iPad.
- Keep the local actor controls primary and always legible.
- Reflect remote commands as explicit requests and outcomes, never as invisible state writes.
- Shrink visible and allowed control affordances aggressively while recording or degraded.
- Make every command family live in a predictable region of the screen so the capture surface stays teachable and trustworthy.

This is the correct Apple-grade posture:

- one authority grammar
- predictable state changes
- remote control without remote ambiguity
- denser iPad layouts without different rules

## 3. Why This Matters

The live capture screen is the highest-stakes screen in the product.

If controls drift or move unpredictably:

- the actor loses confidence
- coach requests feel arbitrary
- iPhone and iPad stop feeling like one product
- remote control becomes scary instead of useful
- testing and training become harder than they need to be

The right model is:

- stable regions
- state-based contraction and expansion
- local authority first
- remote requests shown honestly

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Capture_Functional_Spec_v1.md`
- `STS_Capture_Overlay_and_Remote_Approval_Spec_v1.md`
- `STS_Command_Capability_and_State_Matrix_v1.md`
- `STS_Command_Ack_and_Stale_Command_Policy_v1.md`
- `STS_Remote_Coach_Console_Interaction_Spec_v1.md`

It turns those authority, overlay, and command-policy rules into one concrete on-device control grammar.

## 5. Product Laws

## Law 1: The actor’s control rail stays primary

No remote affordance may visually outrank the actor’s core capture controls.

## Law 2: Visible control semantics are stable across devices

iPhone and iPad may place controls differently, but a command family should mean the same thing everywhere.

## Law 3: Remote requests must be distinguishable from local actions

The authority device should always be able to tell whether a change came from:

- a local direct action
- a remote request that was applied
- a remote request that needs local confirmation
- a remote request that was rejected

## Law 4: Recording shrinks the surface

During recording, the visible command surface must collapse to the minimum safe set.

## Law 5: Join and trust changes are high-priority local events

Approval, denial, revoke, and other trust-significant actions must have clear local affordances and may interrupt normal control density when appropriate.

## Law 6: Denied or stale commands should fail visibly but calmly

The user should see why a request did not apply without drowning the capture surface in alerts.

## Law 7: Control regions should be meaningful

A user should learn:

- top rail for state and trust
- center stage for preview and live presence
- bottom rail for capture actions
- script rail for reading behavior
- review tray for post-take actions

and trust that model every time.

## 6. Surface Regions

`STSCapture` should organize live control into these regions.

## 6.1 Status rail

Placement:

- top edge on iPhone
- top strip plus optional side status on iPad

Primary content:

- session state
- network quality
- remote presence state
- pending approvals
- degraded or reconnect warnings
- short command outcome notices

## 6.2 Preview stage

Placement:

- center of the live surface

Primary content:

- camera preview
- framing guides when enabled
- remote coach presence PiP or chip
- transient visual hint for applied overlay-related requests

## 6.3 Primary capture rail

Placement:

- bottom-centered on iPhone
- bottom-centered or lower-right anchored on iPad

Primary content:

- record start and stop
- arm next take
- retake or ready-state return
- immediate take review entry when safe

## 6.4 Script and teleprompter rail

Placement:

- compact bottom or side affordance on iPhone
- persistent side panel or denser lower control group on iPad

Primary content:

- teleprompter play and pause
- speed control
- anchor jump controls
- prompt position or display mode
- script follow state

## 6.5 Approval sheet or trust sheet

Placement:

- modal sheet or high-priority overlay above ordinary controls

Primary content:

- approve join
- deny join
- block later if policy allows
- revoke participant

This region owns attention when trust must be decided locally.

## 6.6 Review tray

Placement:

- bottom sheet or review panel after recording

Primary content:

- replay entry
- take navigation
- owner rating
- coach feedback badge
- export or edit handoff entry points later

## 6.7 Transient command-feedback lane

Placement:

- lightweight status chips near the top rail or attached to the affected control

Primary content:

- applied
- pending
- confirmation required
- denied
- stale
- reconnecting

This should be brief and non-blocking except when trust or confirmation is required.

## 7. Interaction Types

Every visible command affordance on the authority device should map to one of five interaction types.

## 7.1 Local direct

The actor taps and the action applies immediately on the authority device.

Examples:

- local record start
- local record stop
- local teleprompter pause

## 7.2 Remote request auto-apply

A remote request arrives, passes state and role validation, and applies without further local confirmation.

Examples:

- allowed teleprompter speed change while live-ready
- allowed overlay collapse request

## 7.3 Remote request requiring local confirmation

A remote request arrives but requires local owner confirmation before effect.

Examples:

- join approval
- any future elevated action judged too disruptive to auto-apply

## 7.4 Observe-only status

The surface shows session truth but the actor does not need a new tap target in that moment.

Examples:

- network degraded badge
- coach connected indicator
- transfer of remote authority state

## 7.5 Disabled with reason

The control remains visible enough to teach the system, but unavailable in the current state.

Examples:

- script jump disabled during recording
- remote layout request blocked during reconnect

## 8. Canonical Command Families on the Live Surface

The live surface should express these command families.

## 8.1 Trust and session access

Commands:

- `session.approveJoin`
- `session.denyJoin`
- `session.revokeParticipant`
- `session.leaveRemoteAttached`

Primary surface:

- status rail
- approval sheet

## 8.2 Record lifecycle

Commands:

- `record.armNextTake`
- `record.start`
- `record.stop`
- `record.returnToReady`

Primary surface:

- primary capture rail

## 8.3 Script navigation

Commands:

- `script.previousAnchor`
- `script.nextAnchor`
- `script.jumpToPreparedAnchor`
- `script.followCurrentAnchor`

Primary surface:

- script and teleprompter rail

## 8.4 Teleprompter tuning

Commands:

- `prompt.playPause`
- `prompt.speedDecrease`
- `prompt.speedIncrease`
- `prompt.positionCycle`
- `prompt.displayModeToggle`

Primary surface:

- script and teleprompter rail

## 8.5 Preview and remote presence

Commands:

- `overlay.showCoachPresence`
- `overlay.hideCoachPresence`
- `overlay.repositionCoachPresence`
- `overlay.toggleGuides`
- `overlay.toggleAutoHide`

Primary surface:

- preview stage
- status rail

## 8.6 Review and take progression

Commands:

- `review.openCurrentTake`
- `review.nextTake`
- `review.ownerRateTake`
- `review.showCoachFeedback`

Primary surface:

- review tray

Coach advisory rating remains separate from owner rating and should never overwrite it.

## 8.7 Diagnostics and recovery

Commands:

- `session.refreshState`
- `session.retryReconnect`
- `session.dismissTransientIssue`

Primary surface:

- status rail

## 9. Surface-to-Command Map

| Surface region | Local direct controls | Remote-request manifestation | Notes |
| --- | --- | --- | --- |
| Status rail | session end, revoke entry, reconnect retry when needed | compact badges for applied, denied, stale, pending confirmation | never hide trust state |
| Preview stage | coach PiP show or collapse, guide toggle entry | coach show or hide request, position update hint | must stay visually subordinate to camera preview |
| Primary capture rail | arm, start, stop, return to ready | applied record request animates the same control; denied request shows calm status chip | actor control remains dominant |
| Script and teleprompter rail | play or pause, speed, anchor jump, follow | allowed remote prompt or script requests reflect on the same controls | recording reduces this set |
| Approval sheet | approve, deny, revoke | remote join or high-trust request creates the sheet | should not appear for ordinary low-risk command outcomes |
| Review tray | replay, owner rating, next take, retake | coach feedback badge, advisory note availability | owner rating always remains local authority |

## 10. State-Based Control Contraction and Expansion

## 10.1 Local Only

Visible focus:

- local capture controls
- script controls
- no remote command affordances beyond session setup entry

Remote behavior:

- none

## 10.2 Remote Request Pending

Visible focus:

- compact pending-request indicator in status rail
- approval sheet when safe to present

Rules:

- if not recording, approval sheet may take focus
- if recording, do not hijack the screen with a blocking sheet; show a pending badge and defer decision until safe state unless the user opens it manually

## 10.3 Live Ready

Visible focus:

- full primary capture rail
- script and prompt controls
- remote presence control
- trust state

Remote-requestable families:

- allowed record lifecycle requests
- script navigation
- prompt tuning
- overlay and presence requests

This is the richest state for live control.

## 10.4 Recording

Visible focus:

- stop
- elapsed state
- compact remote presence
- minimal prompt controls only if necessary

Rules:

- collapse nonessential controls
- keep the actor’s eyeline and preview clear
- avoid new modal interruption except genuine safety or trust emergencies

Remote-requestable families should shrink to the limited safe subset only.

## 10.5 Post-Take Review

Visible focus:

- review tray
- replay entry
- owner selection and rating
- coach feedback indicator
- retake or continue actions

Remote-requestable families:

- advisory review navigation
- feedback submission
- selected low-risk prep commands for the next take

## 10.6 Degraded

Visible focus:

- degraded banner or badge
- local record controls remain safe
- reconnect and retry affordance if relevant

Rules:

- remote mutating power shrinks
- local capture never blocks on remote recovery

## 10.7 Reconnecting

Visible focus:

- reconnect status
- observe-only remote state
- local controls remain available according to safe capture rules

Rules:

- no restored remote command power until fresh authority truth is back

## 10.8 Revoked or Ended

Visible focus:

- local-only posture
- explicit remote-ended status if recent

Rules:

- remote control affordances disappear
- stale pending remote requests are cleared

## 11. iPhone and iPad Layout Guidance

The semantic map stays the same.
Density changes.

## 11.1 iPhone

Recommended posture:

- one dominant preview
- compact top rail
- compact bottom capture rail
- script controls collapsed until needed
- coach presence as chip or movable PiP

## 11.2 iPad

Recommended posture:

- one dominant preview plus more persistent support surfaces
- status can be denser
- script and teleprompter controls may remain docked longer
- coach presence may live in a docked side panel when appropriate

Even on iPad, the control grammar must still map to the same command families and state rules.

## 12. Command Outcome Presentation

The authority surface should present outcomes consistently.

Recommended patterns:

- `pending`: subtle progress state on the affected control or top status chip
- `applied`: short confirmation chip or control animation
- `confirmationRequired`: trust sheet or compact approval prompt
- `denied`: short chip with bounded reason, such as `Not allowed while recording`
- `stale`: short chip with bounded reason, such as `State changed, request ignored`

Do not use full-screen alerts for ordinary command rejection.

## 13. Queueing and Deferral Rules

Some requests should not interrupt the actor immediately.

Recommended deferral rules:

- join requests arriving during recording become pending status items first
- noncritical remote requests requiring confirmation during recording are deferred to post-take review
- stale requests never queue for later application

The system should prefer calm deferral over disruptive interruption.

## 14. Accessibility and Learnability

This command map should remain teachable.

Recommended rules:

- key controls use text labels or strong icon-plus-label patterns where space permits
- disabled states include a reason hint
- transient feedback uses consistent wording
- hidden gestures should remain optional shortcuts, not required learning paths

## 15. Phased Delivery

## Phase 1

Lock the command grammar and minimal state map.

Deliver:

- status rail
- primary capture rail
- compact script rail
- approval sheet
- review tray
- consistent command outcome chips

## Phase 2

Add richer iPad density and smarter deferral.

Deliver:

- denser iPad script panel
- richer coach presence options
- better grouped command feedback

## Phase 3

Add advanced polish and automation.

Deliver:

- customizable layout presets
- smarter command batching where safe
- adaptive control suggestions

## 16. Final Recommendation

Lock `STSCapture` around one canonical live command grammar:

- top rail for state and trust
- center stage for preview and presence
- bottom rail for capture
- script rail for reading behavior
- review tray for post-take actions

Do not let the live control surface drift into:

- hidden remote state changes
- dense always-on control clutter
- different semantic rules between iPhone and iPad
- modal chaos while recording

Build the authority experience so it always feels predictable:

- local control first
- remote requests honest
- state change visible
- recording protected

