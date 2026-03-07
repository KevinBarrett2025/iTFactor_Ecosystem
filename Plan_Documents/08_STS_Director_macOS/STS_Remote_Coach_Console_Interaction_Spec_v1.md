# STS Remote Coach Console Interaction Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how the macOS remote coach console should behave inside `STSDirector` during live coached sessions.

It answers:

1. What the remote coach console is
2. How the coach joins and attaches to a live session
3. What the coach can see and control
4. What the coach can do during recording versus after recording
5. How the session review bin, script surface, and command bar work together
6. How permissions, authority, and degraded network behavior should be handled

This is the interaction contract for the live coach console.
It is not a backend schema or implementation ticket list.

## 2. Product Definition

The remote coach console is the live macOS operating surface for a reader, coach, or director attached to an active `STSCapture` session.

It is:

- a premium live session control surface
- a script-aware reader interface
- a low-latency actor monitoring surface
- a note, marker, and review console
- a post-take decision support surface

It is not:

- the owner’s full media library
- a direct camera authority client
- a raw mirror of the iPhone UI
- a hidden backdoor into the actor’s backup storage

## 3. Core Decision

Recommendation:

- Build the remote coach console around one session workspace with four coordinated areas:
  - live actor preview
  - script and document surface
  - command and state rail
  - session review bin

During recording, the coach primarily works through:

- live observation
- script guidance
- live markers
- low-friction command requests

After a take stops, the coach shifts into:

- immediate replay
- advisory rating
- short notes
- retake recommendations

This split is essential.

## 4. Why This Matters

If the console tries to do everything at once, it will become noisy and dangerous.

The coach console must support a very specific mode of work:

- watch the actor
- read along
- control the pace of the session safely
- mark important moments quickly
- react immediately after the take

That is different from:

- full editing
- full asset management
- private library browsing
- admin workflows

The interaction model must stay narrow and precise.

## 5. Product Laws

## Law 1: The console is a remote operator surface, not the authority device

`STSCapture` on iPhone or iPad remains live session authority.
The Mac sends intent requests and renders authority-approved state.

## Law 2: Live session work must be low-friction

The coach should not need to dig through modal flows while the actor is performing.

## Law 3: During-recording actions differ from post-take actions

During recording:

- markers
- notes
- controlled session commands

After recording:

- replay
- advisory rating
- retake decision

These are not the same interaction class.

## Law 4: The console must be readable at a glance

The coach should always be able to tell:

- whether the actor is live
- whether the actor is recording
- what script region is active
- what commands are available
- what the network state is

## Law 5: Shared review stays scoped

The console sees the session review bin, not the actor’s entire private library.

## 6. Primary Jobs To Be Done

The console must support five core jobs.

## 6.1 Join and attach to a live session

The coach can:

- enter a join code or accept an invite
- wait for approval
- land in a ready session workspace quickly

## 6.2 Monitor actor performance live

The coach can:

- see the actor preview
- hear the actor
- understand the current recording state
- watch connection quality

## 6.3 Drive the script and coaching flow

The coach can:

- read the script
- jump to approved anchors
- pause or resume tracking
- adjust teleprompter bias where allowed
- reference supporting docs

## 6.4 Mark and annotate live moments

The coach can:

- create timestamped live markers
- attach brief notes
- flag retake candidates

## 6.5 Review the take immediately after capture

The coach can:

- replay the shared review proxy
- add an advisory rating
- add a short note
- suggest next action

## 7. Session States

The console should behave differently across session states.

Recommended states:

1. Join
2. Awaiting Approval
3. Connecting
4. Live Ready
5. Recording
6. Post-Take Review
7. Degraded
8. Disconnected
9. Revoked

## 7.1 Join

Coach enters session code or invite link.

Required UI:

- join code field
- recent invite list later
- identity and role summary

## 7.2 Awaiting Approval

Coach has requested entry and is waiting on owner approval.

Required UI:

- pending state
- session identity if available
- cancellation action

## 7.3 Connecting

Realtime transport and initial snapshot are being established.

Required UI:

- network handshake state
- media connection state
- script bootstrap progress

## 7.4 Live Ready

Coach is attached but recording is not active.

Required focus:

- prep
- script alignment
- note readiness
- session status

## 7.5 Recording

This is the most sensitive state.

Required focus:

- actor preview
- script location
- live markers
- minimal safe commands

## 7.6 Post-Take Review

The take has stopped and the review artifact is available or pending.

Required focus:

- replay
- advisory rating
- comments
- next-step decision

## 7.7 Degraded

Network or media quality is impaired.

Required focus:

- keep audio and command continuity
- display degradation honestly
- reduce nonessential UI noise

## 7.8 Disconnected

Coach lost transport unexpectedly.

Required UI:

- reconnect state
- last-known session identity
- whether resume is being attempted

## 7.9 Revoked

Owner revoked access or session ended.

Required UI:

- explicit revocation message
- no silent retry loop
- no lingering access to session review

## 8. Workspace Layout

Recommended default macOS layout:

- center: large actor preview
- left: script and document stack
- right: session state, command rail, notes, and markers
- bottom: session review bin and recent takes

The exact panel proportions can evolve, but this layout matches the coach job.

## 8.1 Center preview panel

Shows:

- actor live preview
- recording badge
- connection badge
- timing badge
- optional subtle framing guides later

This should be the visual anchor of the workspace.

## 8.2 Script and document panel

Shows:

- current script text
- anchor progression
- highlight mode
- reader emphasis
- linked side documents

This panel should support quick jumps without losing the actor context.

## 8.3 Command rail

Shows:

- session transport state
- teleprompter controls
- marker controls
- note actions
- connection quality
- participant status

This rail should never become a dumping ground.

## 8.4 Session review bin

Shows:

- current session takes only
- thumbnails or review cards
- artifact status
- advisory ratings
- quick notes

This panel becomes more active after each take.

## 9. Join and Bootstrap Flow

Recommended flow:

1. Coach opens `STSDirector` Live mode.
2. Coach enters join code or opens invite link.
3. System shows pending identity and requested role.
4. Owner approves on `STSCapture`.
5. Realtime session connects.
6. Coach receives first snapshot.
7. Console renders actor preview, script state, and session review bin.

The coach should not be dropped into an empty shell without authority state.

## 10. Primary Interaction Zones

## 10.1 Actor preview interactions

Allowed coach interactions:

- resize preview emphasis within workspace
- pop preview to focused mode
- mute or unmute local coach playback if role rules allow
- inspect connection quality

Not allowed:

- direct camera ownership changes without authority acceptance
- hidden local-only state that pretends the actor session changed

## 10.2 Script interactions

Required actions:

- jump to anchor request
- next anchor request
- previous anchor request
- pause tracking request
- resume tracking request
- highlight mode selection where allowed
- document tab switching

These must go through authority-approved commands when they mutate live session state.

## 10.3 Marker interactions

The marker surface must be fast.

Recommended one-click marker actions:

- Good Moment
- Flub
- Pace
- Emotion
- Retake

Optional note entry:

- short freeform note

Markers should capture:

- timestamp
- actor session time
- current anchor if known
- coach identity
- marker type

## 10.4 Post-take review interactions

Required actions:

- replay review proxy
- advisory rate take
- add short note
- suggest next action

Suggested next actions:

- keep moving
- one more for safety
- immediate redo
- change pacing
- change energy

## 11. Command Clusters

The coach console should group commands by interaction risk.

## 11.1 Safe live commands

Available during recording or live ready:

- jump to anchor request
- pause tracking
- resume tracking
- speed bias adjustment
- document switch
- marker creation

## 11.2 Guarded live commands

Require higher confidence or more prominent confirmation:

- request start recording
- request stop recording
- participant revoke request where role allows

These should be surfaced carefully to avoid accidental taps.

## 11.3 Post-take commands

Available after the take:

- replay proxy
- add advisory rating
- add note
- request retake setup
- request next document or next setup

## 12. During-Recording Interaction Rules

The console must simplify while recording.

During recording:

- actor preview remains dominant
- script panel stays visible
- nonessential controls collapse
- live markers become primary quick actions
- advisory rating should not appear as the main action

The coach should not be nudged to make a final judgment before the take ends.

## 13. Post-Take Review Rules

Once recording stops:

- the console shifts focus to the session review bin
- the newest take becomes highlighted
- replay becomes primary
- advisory rating becomes available
- short notes become easy to enter

If the review artifact is not ready yet, the UI should show:

- finalizing
- proxy pending
- metadata ready

The coach should see honest availability, not a dead play button.

## 14. Ratings and Feedback Model

The coach console must reflect the rating split already locked in the media library spec.

## 14.1 Live markers

Use during recording.

Purpose:

- moment annotation
- coaching breadcrumbs
- retake reasoning support

## 14.2 Advisory coach rating

Use after the take.

Purpose:

- quick evaluation
- coaching recommendation
- later review support

Examples:

- strong
- maybe
- redo
- favorite

## 14.3 Owner selection state

The coach may see owner selection state where sharing rules allow, but does not overwrite it by default.

## 15. Session Review Bin Behavior

The session review bin is the coach-facing library for the active session.

Required behavior:

- new takes appear automatically after authority finalization
- cards show take number, duration, and status
- replay uses shared review proxy
- coach notes and advisory ratings are visible on the card
- current take is clearly distinguished

Not allowed:

- browsing unrelated historical projects by default
- showing private backup sets
- exposing raw file paths

## 16. Suggested macOS Interaction Details

This is a Mac console, so it should support:

- keyboard shortcuts
- inspector toggles
- split-view resizing
- optional detached note panel later
- multiple window support later for advanced operators

But v1 should still prefer one primary live session window.

## 17. Keyboard-First Requirements

Recommended high-value shortcuts:

- start or stop request
- add marker
- add note
- next anchor
- previous anchor
- pause or resume tracking
- focus script panel
- focus review bin
- replay latest take

Shortcuts should favor speed but avoid dangerous accidental recording actions.

## 18. Degraded Network Behavior

The console must degrade intentionally.

Priority order:

1. command continuity
2. actor audio
3. actor preview
4. review artifact sync
5. optional return video

If the network worsens:

- actor preview can reduce quality
- optional coach return video can drop first
- script and markers must remain responsive
- session state badges must explain what degraded

## 19. Failure Handling

Required failure cases:

- approval timeout
- no initial snapshot
- media path connected but script state missing
- review proxy generation delay
- reconnect after temporary drop
- owner revocation

The UI should always preserve user orientation:

- what happened
- whether the session still exists
- what the coach can do next

## 20. Permission and Role Surface

The console should make scope visible.

The coach should be able to tell:

- current role
- whether they can control recording
- whether they can jump script anchors
- whether they can rate takes
- whether they can see current review artifacts only or retained session review

Permission ambiguity is unacceptable.

## 21. Accessibility Requirements

Required:

- clear recording state indicators not based on color alone
- keyboard-only operation for main coach tasks
- scalable script text
- high-contrast status badges
- VoiceOver-readable controls
- reduced motion safe transitions

This console will be used under stress.
Accessibility and clarity are the same design problem here.

## 22. Privacy and Trust Requirements

Required rules:

- no hidden access to private owner library
- no coach access to iCloud backup storage
- all live attachment requires explicit owner approval
- session review access is scoped and revocable
- coach notes and ratings are attributable and auditable

## 23. Relationship to Other Specs

This spec depends on:

- `STS_Realtime_Session_Protocol_Spec_v1.md`
- `STS_Script_and_Teleprompter_Domain_Spec_v1.md`
- `STS_Capture_Functional_Spec_v1.md`
- `STS_Director_Functional_Spec_v1.md`
- `STS_Media_Library_Review_and_Permissions_Spec_v1.md`

This spec should be complemented later by:

- detailed coach feedback schema
- detailed fixture and golden media plan
- capture overlay and approval detail specs

## 24. Phased Delivery Recommendation

## Phase RC0: Shell and layout

Deliver:

- live session workspace shell
- join flow
- approval wait state
- preview, script, command rail, and review bin placeholders

## Phase RC1: Core live session interactions

Deliver:

- actor preview
- script navigation requests
- pause or resume tracking
- live markers
- connection quality state

## Phase RC2: Post-take review loop

Deliver:

- session review bin
- review proxy replay
- advisory ratings
- short notes
- next-step recommendations

## Phase RC3: Professional polish

Deliver:

- keyboard acceleration
- inspector refinement
- degraded network tuning
- accessibility hardening
- better note and marker workflows

## Phase RC4: Advanced coaching depth

Deliver:

- richer document support
- more advanced role-based surfaces
- optional detached panels
- future social-professional integration seams

## 25. Release-Readiness Criteria

Do not call the remote coach console ready unless:

1. join and approval flow is reliable
2. actor preview, script state, and command scope stay coherent
3. live markers are fast and trustworthy
4. post-take review artifacts appear predictably
5. coach advisory feedback is clearly separate from owner selection truth
6. the console never exposes the actor’s private backup library

## 26. Recommended Decisions To Lock Now

1. The console is one session workspace, not a loose collection of popovers.
2. During recording, markers and script control are primary.
3. After recording, replay and advisory review are primary.
4. The coach uses a scoped session review bin, not the full owner library.
5. Mac sends requests; iPhone or iPad remains live authority.
6. Permission visibility must be explicit in the UI.
7. Network degradation must preserve commands and audio before visual fidelity.

## 27. Final Recommendation

Build the remote coach console as a disciplined live operating surface with:

- strong actor visibility
- strong script visibility
- fast marker capture
- immediate post-take review
- clean authority boundaries

If this is done well, the macOS app becomes genuinely useful on day one without compromising the safety of the capture authority model.

That is the correct interaction foundation.

End of document.
