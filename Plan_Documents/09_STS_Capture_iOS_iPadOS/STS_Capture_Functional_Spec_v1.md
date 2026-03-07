# STS Capture Functional Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the iPhone and iPad authority app `STSCapture`.

It answers:

1. What the authority app is
2. What it owns versus what other products own
3. How iPhone and iPad should differ while remaining one product
4. What core modes it needs
5. How live coaching, teleprompter, capture, SmartFill, PiP, and documents fit together
6. How it phases toward implementation

This is a functional product spec, not an implementation ticket list.

## 2. Product Definition

`STSCapture` is the primary actor-facing authority app for the STS ecosystem on iPhone and iPad.

It is the product that owns:

- live actor capture
- live session authority
- teleprompter truth during live sessions
- script and document presentation during capture
- remote coach approval and control application
- core project/session/take creation
- local-first truth for live recording workflows

It is not:

- the Mac editing workstation
- the admin console
- the standalone SmartFill utility

## 3. Product Laws

## Law 1: One authority app for iPhone and iPad

There should be one iOS/iPadOS authority app target.

Why:

- same live session truth
- same capture pipeline
- same script and teleprompter logic
- same approval and command application model

## Law 2: iPhone and iPad are one product, not one layout

The app must share one core model and one feature family, but the UX should adapt intentionally.

That means:

- iPhone: focused actor device experience
- iPad: larger, operator-friendly authority surface

## Law 3: Authority stays here

During live sessions, `STSCapture` owns:

- recording state
- camera session state
- teleprompter anchor truth
- live session mutation
- approval and rejection of remote joins

## Law 4: Remote commands are requests, not direct mutation

`STSDirector` and future clients send intents.
`STSCapture` validates and applies them.

## Law 5: Local-first truth remains mandatory

Capture behavior must continue safely even when:

- network is unavailable
- remote coach disconnects
- cloud services are degraded
- speech tracking is unavailable

## 4. Product Positioning

`STSCapture` is the high-trust actor and capture surface.

Its job is to let the user:

- prepare
- rehearse
- record
- review
- receive live remote coaching
- create high-quality capture artifacts safely

It should feel:

- dependable
- fast
- low-friction
- premium
- focused on performance and capture quality

## 5. Core Jobs To Be Done

`STSCapture` must support six primary jobs.

## 5.1 Prepare for a session

The user can:

- pick or review project/session context
- load script and reference docs
- configure camera, audio, and teleprompter
- prepare SmartFill and PiP-related capture modes where relevant

## 5.2 Run a live self-tape session

The user can:

- capture scenes and slates
- use teleprompter and document surfaces
- move fluidly through takes
- stay in a stable authority experience

## 5.3 Run a live coached session

The user can:

- start a live session
- approve a remote coach/reader
- receive command requests safely
- see remote coach media in an intentional, dismissible way
- continue recording if the remote party drops

## 5.4 Review and organize takes

The user can:

- inspect takes
- review media
- access project/session context
- trigger lightweight edit or transformation workflows

## 5.5 Trigger media transformations

The user can:

- initiate SmartFill
- initiate PiP workflows where relevant
- trigger export or review flows

## 5.6 Maintain a portable actor workflow

The user can:

- carry the authority app on iPhone or iPad
- keep the same account and project model
- work locally first and sync intentionally

## 6. Scope Boundaries

## 6.1 What `STSCapture` owns

- camera and recording
- take creation
- local project/session/take truth for live capture
- teleprompter live state
- remote join approval
- command application
- actor-facing live UI

## 6.2 What `STSDirector` owns instead

- native Mac coach console
- desktop editing workstation
- voice-over workstation
- admin console depth

## 6.3 What `SmartFillUtility` owns instead

- standalone SmartFill utility flows
- Photos share-sheet utility jobs
- utility-first engine proving surface

## 7. App Modes

Recommended primary app modes:

- `Home`
- `Session`
- `Capture`
- `Review`
- `Library`
- `Settings`

These do not have to be top-level tabs forever, but they define the product’s major functional zones.

## 7.1 `Home`

Purpose:

- entrypoint and orientation

Key functions:

- resume recent work
- launch or join current session path
- quick access to projects and recent sessions
- status and reminders later

## 7.2 `Session`

Purpose:

- project/session preparation

Key functions:

- choose project and session
- manage script and docs
- configure capture preferences
- prepare live-coach session

## 7.3 `Capture`

Purpose:

- live actor recording and authority control

Key functions:

- camera preview
- record scenes/slates/photos where relevant
- teleprompter
- docs
- remote coach overlay
- live control state

## 7.4 `Review`

Purpose:

- take review and immediate post-capture workflows

Key functions:

- review takes
- rate or mark
- enter SmartFill or PiP
- launch lightweight edit or export flows

## 7.5 `Library`

Purpose:

- browse project and media context more broadly

Key functions:

- scripts
- documents
- takes
- media references

## 7.6 `Settings`

Purpose:

- privacy
- permissions
- capture preferences
- teleprompter defaults
- account and storage

## 8. iPhone vs iPad Strategy

## 8.1 Shared logic

iPhone and iPad share:

- domain models
- capture authority
- teleprompter truth
- script model
- remote approval flow
- command application logic
- project/session data model

## 8.2 iPhone product posture

iPhone should feel:

- focused
- vertical
- actor-centered
- low-distraction

Best for:

- self capture
- travel
- direct handheld or mounted sessions
- minimal operator overhead

## 8.3 iPad product posture

iPad should feel:

- expanded
- more operator-friendly
- more context-rich
- capable of side-by-side work

Best for:

- larger teleprompter/document layouts
- richer local control visibility
- operator use on set or at a desk
- better live reader setup in physically local scenarios

## 8.4 iPad design opportunities

iPad should support, where appropriate:

- split panels
- persistent document or script sidebars
- richer pre-session setup
- larger session dashboard
- better review side-by-side context

It should not become a separate product or private code path.

## 9. Live Session Functional Spec

## 9.1 Session start

The user must be able to:

- start a new live coaching session
- generate a join code or invite
- view session readiness
- cancel before approval

## 9.2 Join approval

The user must be able to:

- see who wants to join
- approve or reject explicitly
- understand what the remote user will be able to do
- revoke them later

## 9.3 Authority HUD

During a live coached session, the authority surface should always make clear:

- whether recording is active
- whether a remote coach is connected
- connection quality
- teleprompter state
- current anchor or mode state

## 9.4 Remote media surface

The user should be able to:

- receive remote coach audio
- optionally receive remote coach video
- see that media in a picture-in-picture-like or floating surface
- dismiss, minimize, or auto-hide that surface when appropriate

## 9.5 Disconnect behavior

If the remote coach disconnects:

- local recording continues
- session truth remains intact
- the user is notified clearly
- reconnect can happen without corrupting local session state

## 10. Capture Functional Spec

## 10.1 Core capture surface

The capture screen must remain the most reliable surface in the ecosystem.

It should prioritize:

- camera preview
- record controls
- mode clarity
- script access
- confidence and focus

## 10.2 Capture modes

Planned capture modes may include:

- scene recording
- slate recording
- keyframe or photo modes where relevant
- PiP source capture where relevant

## 10.3 Remote-safe command application

Remote commands must not destabilize the capture experience.

That means:

- invalid commands are rejected
- risky commands are gated
- accepted commands are reflected through authoritative state

## 11. Script and Teleprompter Functional Spec

## 11.1 Script truth

`STSCapture` renders the script domain model and owns live anchor truth during active authority sessions.

## 11.2 Teleprompter surface

The teleprompter must support:

- actor-readable presentation
- manual and tracked modes
- persistent preferences
- quick visibility toggles
- safe fallback when tracking is unavailable

## 11.3 Local vs remote interaction

Local actor controls should always remain authoritative for teleprompter visibility and safe local use.

Remote readers may request:

- jump
- pause
- resume
- speed adjustment

But the authority app applies those requests.

## 12. Document Functional Spec

## 12.1 Documents in capture

The user should be able to access:

- sides
- breakdowns
- notes
- related script or coaching references

## 12.2 Document law

Document viewing must support performance, not overwhelm it.

On iPhone:

- simpler, focused overlays

On iPad:

- richer docked or split-view presentation

## 13. Review Functional Spec

## 13.1 Take review

The user must be able to:

- review captured takes
- inspect variants and related outputs
- re-enter project/session context cleanly

## 13.2 Immediate post-capture actions

The user may trigger:

- SmartFill
- PiP workflows
- lightweight edits
- export or sharing paths

These actions should route through shared contracts, not one-off private flows.

## 14. SmartFill and PiP Integration

## 14.1 SmartFill role in `STSCapture`

`STSCapture` is not the utility proving ground, but it must still expose SmartFill as a user-facing capability.

Its role should be:

- initiate SmartFill requests
- reflect progress and results
- integrate returned assets or variants intentionally

## 14.2 PiP role in `STSCapture`

`STSCapture` should remain the primary place where PiP source material and PiP-specific capture context originate.

## 15. Review and Export Boundaries

`STSCapture` should support immediate review and actor-focused export workflows.

But it should not try to become:

- the full Mac editing workstation
- the full voice-over workstation

Keep the authority app focused.

## 16. Account, Privacy, and Trust Requirements

`STSCapture` must expose:

- account state
- permission state
- recording state
- remote connection state
- approval decisions

It should respect:

- local-first truth
- secure local storage
- explicit remote approval
- strong user clarity around what is live and what is recording

## 17. Design Direction

The iOS/iPadOS product should feel premium and cinematic, but function-first.

### iPhone direction

- concentrated
- calm
- high-signal
- minimal clutter

### iPad direction

- expanded
- more panelized
- more deliberate about dual-context presentation

## 18. Performance Requirements

`STSCapture` should be optimized for:

- fast launch
- low-latency capture interaction
- responsive teleprompter controls
- stable live-coach session behavior
- low-friction take review

## 19. Phase Plan

## Phase C0. Functional shell

Goal:

- define the authority shell clearly

Deliverables:

- app structure
- major modes
- iPhone/iPad behavior split

## Phase C1. Session and capture authority

Goal:

- make the authority behavior rock solid

Deliverables:

- session creation
- capture surface
- local truth enforcement

## Phase C2. Script and teleprompter migration

Goal:

- move from legacy prompt fields toward the new script model

Deliverables:

- script rendering
- teleprompter preference behavior
- migration adapters

## Phase C3. Live remote coaching

Goal:

- enable worldwide reader/coach sessions

Deliverables:

- join approval
- remote controls
- remote media overlay
- reconnect behavior

## Phase C4. SmartFill and media transformation integration

Goal:

- integrate canonical SmartFill and media graph flows

Deliverables:

- SmartFill request and result integration
- graph-backed review and transformation paths

## Phase C5. iPad authority depth

Goal:

- make iPad a first-class authority surface

Deliverables:

- richer split layouts
- better operator visibility
- stronger review and document context

## 20. Testing Requirements

`STSCapture` will require:

- app shell tests
- authority state tests
- teleprompter tests
- live coaching UI and command tests
- media review and action tests
- device validation for capture, permissions, and local auth flows

## 21. Risks To Avoid

### Risk 1

Letting iPad drift into a separate product.

Avoid by:

- one target
- one authority model
- adaptive UI only

### Risk 2

Letting remote coach behavior override actor safety or local truth.

Avoid by:

- explicit command validation
- authority-only mutation

### Risk 3

Overloading the capture app with desktop-editing responsibilities.

Avoid by:

- keeping Mac and utility boundaries explicit

### Risk 4

Keeping old teleprompter and SmartFill paths as permanent parallel systems.

Avoid by:

- adapter-led migration to canonical contracts

## 22. Final Recommendation

Lock these decisions now:

1. `STSCapture` is the one iPhone+iPad authority app
2. iPhone and iPad share core truth but not identical layouts
3. live session authority remains local to the app
4. remote coach interactions are request-based and authority-applied
5. SmartFill and PiP integrate through shared contracts, not one-off feature islands
6. the app stays focused on capture, session, review, and actor-safe workflows

## 23. Recommended Next Planning Document

Create next:

- `01_Workspace_Topology/STS_Bundle_IDs_Signing_and_App_Record_Matrix.md`

Reason:

- after the functional specs, the next highest-value execution sub-spec is the concrete product/package/signing matrix needed before any clean workspace bootstrap

End of document.
