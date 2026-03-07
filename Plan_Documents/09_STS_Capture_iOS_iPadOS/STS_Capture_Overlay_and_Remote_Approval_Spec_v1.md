# STS Capture Overlay and Remote Approval Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `STSCapture` on iPhone and iPad should handle:

- live overlay layers during capture
- remote join requests and approval
- active coach presence during a session
- safe application of remote commands
- recording-state-specific UI behavior
- authority-preserving actor experience

This is the interaction contract for the authority capture surface.
It is not a backend schema or implementation ticket list.

## 2. Core Decision

Recommendation:

- Build `STSCapture` around one authoritative capture surface with an explicit overlay stack.
- Treat remote join approval as a high-trust gate owned only by the actor authority device.
- Treat all remote commands as classed requests evaluated against session state.
- Keep the actor’s recording view visually stable, even when remote coach presence is active.
- Let iPhone and iPad share one authority model while presenting different layout density and secondary panels.

This is the right foundation for safe live capture with remote coaching.

## 3. Why This Matters

The capture screen is the most sensitive product surface in the ecosystem.

If it becomes noisy or ambiguous, the product will fail in the exact moment that matters most:

- while the actor is performing
- while the camera is rolling
- while a remote coach is attached

The wrong model is:

- modal chaos
- overlapping floating controls
- remote actions that mutate capture state without clear owner authority
- alerts that cover the actor during performance
- inconsistent behavior between iPhone and iPad

The right model is:

- one authority screen
- stable visual hierarchy
- explicit approval
- predictable overlay rules
- command gating by state

## 4. Product Role

This document sits at the boundary between:

- `STSCapture` functional behavior
- realtime session contracts
- teleprompter/script surfaces
- remote coach console interaction
- security and trust decisions

It defines how the actor-facing authority device remains trustworthy when a remote participant is present.

## 5. Product Laws

## Law 1: The actor must never lose authority

No remote control path may bypass the authority device.

## Law 2: Recording view stability matters more than feature density

During active performance, the user should see:

- the camera preview
- the minimum required capture chrome
- the selected script or teleprompter state
- optional remote coach presence in a controlled form

Nothing else should compete for the screen.

## Law 3: Approval is explicit and local

Every remote participant must be approved, denied, or blocked by the authority device.

## Law 4: Overlay hierarchy must be deterministic

The same stimulus should always produce the same overlay behavior for a given session state.

## Law 5: Commands are state-scoped

What a remote coach can request depends on whether the session is:

- idle
- ready
- recording
- post-take
- degraded

## Law 6: iPhone and iPad differ in layout, not in authority rules

The larger iPad can display more persistent supporting surfaces, but it cannot change the authority model.

## 6. Session States on the Authority Device

Recommended session states:

1. Local Only
2. Remote Request Pending
3. Remote Approved, Not Live
4. Live Ready
5. Recording
6. Post-Take Review
7. Degraded
8. Remote Revoked
9. Disconnected

## 6.1 Local Only

No remote participant is attached.

The capture UI behaves like a normal owner-only session.

## 6.2 Remote Request Pending

A remote coach or reader has requested entry.

The actor must decide:

- approve once
- deny
- block

## 6.3 Remote Approved, Not Live

The remote participant is approved, but media channels or full session sync are not yet active.

The UI should show trust state without forcing a disruptive modal.

## 6.4 Live Ready

The remote participant is active and the session is ready, but recording is not rolling.

This is the most flexible state for approvals, control adjustment, and script coordination.

## 6.5 Recording

This is the highest-protection state.

Only the minimum safe overlays and command classes should be active.

## 6.6 Post-Take Review

Recording has stopped.

The UI may safely expose more review and decision affordances.

## 6.7 Degraded

Connectivity or transport quality has dropped below the preferred level.

The actor must remain able to continue locally.

## 6.8 Remote Revoked

The actor has explicitly removed remote access.

The UI should return to local-only posture quickly and clearly.

## 6.9 Disconnected

The remote side dropped unexpectedly.

The actor should remain stable and in control.

## 7. Overlay Philosophy

The capture surface should use layers, not random floating UI.

Recommended overlay categories:

- base capture layer
- script and teleprompter layer
- remote presence layer
- approval layer
- transient status layer
- review layer
- emergency interruption layer

Only one high-priority modal layer should own attention at a time.

## 8. Base Capture Layer

This is always present.

It includes:

- camera preview
- record control
- elapsed or state indicator
- camera and audio status
- essential framing guides where enabled

This layer should remain visually stable across all session states.

## 9. Script and Teleprompter Layer

This layer contains:

- teleprompter text
- anchor or scroll state
- script navigation state
- optional doc reference entry points

Rules:

- script remains subordinate to the actor’s visibility and performance need
- iPhone favors one dominant reading surface at a time
- iPad may keep more supporting script context visible

## 10. Remote Presence Layer

This layer represents the active coach or reader once approved.

It may include:

- remote participant badge
- connection quality indicator
- remote audio activity hint
- remote video PiP or avatar surface
- session trust indicator

This layer must never feel like FaceTime took over the app.

## 10.1 Recommended remote presence form on iPhone

Default:

- compact movable PiP or compact coach chip

Behavior:

- swipable away
- auto-hide while recording if configured
- re-expandable after recording or on user demand

The actor should be able to reduce remote visual presence without terminating the remote session.

## 10.2 Recommended remote presence form on iPad

Default:

- docked side panel or compact floating panel depending orientation

Behavior:

- may stay persistent when there is room
- may collapse to a chip in tighter states

## 11. Approval Layer

This layer appears when a remote user requests session entry or elevated permission.

It must interrupt clearly but briefly.

Required content:

- requester display name
- role requested
- session they are trying to join
- trust signal summary
- what they will be able to do
- approve, deny, and block actions

Recommended optional content:

- relationship hint later
- prior approved history later
- device class summary later

## 11.1 Approval timing rules

If the actor is not recording:

- show a centered approval sheet or card immediately

If the actor is recording:

- do not interrupt with a full takeover modal unless absolutely required for safety
- show a persistent pending-request banner or chip
- allow actor to decide after the take or during a natural pause

V1 recommendation:

- do not allow first-time remote approval to preempt active recording
- queue the request until recording ends unless the actor manually opens it

This keeps the performance surface stable.

## 11.2 Approval actions

Recommended actor choices:

- `approveOnce`
- `deny`
- `blockParticipant`

Future options:

- `approveForSession`
- `allowAsPreferredCoach`

Do not start with too many choices.

## 11.3 Elevated permission requests

If a remote role later asks for stronger privileges, treat that as a new approval event.

Examples:

- expanded command authority
- higher review visibility
- delegated session operation mode

## 12. Command Class Model

Remote commands should be grouped by safety class.

## 12.1 Class A: low-risk UI requests

Examples:

- jump script anchor
- adjust scroll bias within safe bounds
- show or hide supporting doc
- request next scene prompt

These may be auto-applied in `Live Ready` if already approved by session policy.

## 12.2 Class B: session flow requests

Examples:

- request start recording
- request stop recording
- request retake
- request arm next slate

These require higher visibility and explicit actor understanding.

Recommendation:

- always visible in capture chrome
- never silent

## 12.3 Class C: disruptive or sensitive requests

Examples:

- camera reconfiguration
- audio route switch
- session revoke of another participant
- any workflow that could materially affect capture fidelity

These should require explicit local confirmation and generally be unavailable during active recording.

## 12.4 Class D: forbidden during live session

Examples:

- direct destructive deletion
- background asset browsing takeover
- private-library access expansion
- any direct mutation of canonical owner rating state by the remote coach

These are not allowed on the live capture surface.

## 13. State-by-State Command Rules

## 13.1 Local Only

Remote commands do not exist.

## 13.2 Remote Request Pending

Only the actor may:

- inspect request
- approve
- deny
- block

## 13.3 Live Ready

Allowed:

- most Class A requests
- selected Class B requests with clear confirmation or obvious local affordance

Disallowed:

- disruptive configuration changes without confirmation

## 13.4 Recording

Allowed:

- live markers arriving from coach
- lightweight script anchor or pace requests if the actor enabled them
- clearly surfaced stop or retake request signals

Disallowed or heavily restricted:

- connection-requiring blocking modal flows
- first-time permission grants
- camera mode changes
- disruptive layout changes

## 13.5 Post-Take Review

Allowed:

- advisory rating and comments inbound
- replay-ready notifications
- retake recommendation
- controlled transition to next take setup

## 13.6 Degraded or Disconnected

Allowed:

- local recording continuation
- local review continuation
- reconnect prompts

Disallowed:

- command classes that depend on stale remote truth

## 14. Overlay Priority Order

Recommended highest-to-lowest attention order:

1. emergency or safety interruption
2. local recording-state critical warning
3. remote approval or permission gate
4. post-take decision sheet
5. remote presence layer
6. script and teleprompter layer
7. routine status banners
8. decorative or optional helper UI

This order should be deterministic.

## 15. Recording-State UI Rules

During recording, the screen should prioritize:

- actor readability
- record state confidence
- minimal command visibility
- safe remote presence

Rules to lock:

- no large modal takeovers unless safety requires it
- no hidden remote mutation of recording state
- no surprise layout shift
- no forced reveal of nonessential controls

## 16. Post-Take Transition

When recording stops:

- authority device finalizes the take locally
- capture UI transitions to post-take state
- review artifact generation may begin
- coach advisory feedback may arrive once the review artifact is available

Recommended UI sequence:

1. local take saved confirmation
2. compact processing state if needed
3. post-take action strip
4. remote feedback readiness or pending state

## 17. iPhone Layout Recommendation

On iPhone:

- prioritize one dominant visual task at a time
- teleprompter and camera remain central
- remote presence defaults to compact PiP or chip
- approval appears as a focused sheet when safe
- post-take actions use a bottom action region or compact sheet

The actor should always feel that the device is theirs first.

## 18. iPad Layout Recommendation

On iPad:

- maintain the same authority laws
- allow more persistent contextual surfaces
- keep script/doc support more visible
- allow remote presence in a docked side region where space permits

However:

- recording state and record controls must remain dominant
- iPad must not become a mini-Mac with diluted authority clarity

## 19. Approval UX Details

The actor should see:

- who is requesting access
- why they are joining
- what role they will have
- whether the session is about to expose live camera or audio

Recommended approval copy style:

- direct
- low-friction
- plain language

Example concepts:

- "Coach requests to join this session"
- "They can watch live preview, hear audio, read script state, and send approved coaching requests"

Do not present legalese on the critical path.

## 20. Trust and Privacy Indicators

The capture surface should always make active remote presence visible.

Required indicators:

- remote connected badge
- recording active badge
- mic and camera active state
- degraded connection badge when relevant

If the remote participant is removed, the UI should clearly acknowledge that local-only mode has resumed.

## 21. Failure and Recovery Behavior

The overlay system must degrade gracefully.

If remote transport drops during recording:

- keep local recording active
- collapse remote presence to disconnected state
- avoid layout jump
- offer reconnect status after the take or in a compact non-blocking form

If a remote approval expires or fails:

- dismiss pending request
- keep the actor in local control

If review artifact generation is delayed:

- show pending state
- do not block local review or next-take decisions more than necessary

## 22. Accessibility and Ergonomics

The authority surface should support:

- large touch targets
- predictable placement of critical controls
- VoiceOver-readable status indicators
- reduced-motion-safe overlay transitions
- left- and right-handed use where possible

The overlay system should not rely on tiny floating affordances as the only path to critical actions.

## 23. Phase Recommendation

## Phase CO0. Overlay law and base shell

Deliver:

- capture overlay stack definition
- local-only capture shell
- remote connected indicators

## Phase CO1. Join approval and safe remote presence

Deliver:

- approval sheet
- pending-request queue behavior
- compact remote presence UI
- actor-visible trust indicators

## Phase CO2. Command gating by recording state

Deliver:

- command class handling
- recording-state lockouts
- post-take transition strip

## Phase CO3. iPad authority expansion

Deliver:

- denser iPad support surfaces
- docked remote panel behavior
- larger script/doc coexistence model

## 24. Decisions To Lock Now

1. `STSCapture` should use one deterministic overlay stack, not ad hoc floating UI.
2. The authority device alone approves remote entry and elevated permissions.
3. First-time remote approval should not interrupt active recording with a takeover modal.
4. Remote coach presence on iPhone should default to compact PiP or chip form with dismiss and auto-hide behavior.
5. iPad may show more persistent context, but authority rules remain identical.
6. Remote commands must be classified by safety and gated by session state.
7. Local recording continuation takes priority over remote connection continuity.
8. Active remote presence must always be visible through clear trust indicators.

## 25. Recommended Next Documents

After this spec, the highest-value adjacent documents are:

1. `11_Test_Strategy/STS_Device_Validation_Runbook_and_Evidence_Pack.md`
2. `08_STS_Director_macOS/STS_Project_Template_and_Derived_Artifact_Spec.md`
3. `04_Realtime/STS_Session_Invite_and_Presence_Model.md`

