# STS Director Functional Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the macOS app `STSDirector`.

It answers:

1. What the Mac app is
2. What jobs it performs in the ecosystem
3. What is included in each product phase
4. How it behaves as a native macOS app
5. What it controls remotely versus what it owns locally
6. How it grows from companion coach console into a pro workstation

This is a functional product spec, not an implementation ticket list.

## 2. Product Definition

`STSDirector` is the native macOS command, coaching, and post-production workstation of the STS ecosystem.

It is not:

- a simulator-like mirror of the iPhone app
- an iPad UI stretched onto a Mac
- a thin admin utility only

It is:

- a remote reader/coach console for live sessions
- a multi-panel script and document workstation
- a post-production environment for auditions and reels
- a voice-over recording and finishing environment
- an operator and admin surface

## 3. Product Positioning

## 3.1 V1 Positioning

The first useful version of `STSDirector` should be positioned as:

- a premium companion reader/coach app
- a master control panel for live sessions
- a native Mac console with clear expansion seams into editing and voice-over

## 3.2 Long-Term Positioning

The long-term product should become:

- a gold-class creative workstation for STS media
- a specialized audition and reel editor
- a voice-over recording and finishing tool
- a remote coaching and directing command center

The north-star comparison set is not literal feature parity with Final Cut, Premiere, and CapCut on day one, but the level of seriousness, polish, performance, and workflow coherence should aim in that class.

## 4. Product Laws

## Law 1: Native Mac first

`STSDirector` must feel like a native Mac app.

That means:

- multiwindow behavior where justified
- keyboard-first efficiency
- sidebar and inspector patterns where appropriate
- file workflows that respect macOS norms
- drag and drop where it belongs

## Law 2: Share logic, not mobile screens

It may share:

- domain logic
- render contracts
- realtime contracts
- script and media models

It must not share:

- iPhone navigation model
- mobile-first screen composition
- actor-device interaction assumptions

## Law 3: Live session authority stays on iPhone/iPad

During live capture sessions:

- Mac sends commands
- iPhone/iPad authority applies them
- Mac renders snapshots and remote media

Mac does not directly own live capture truth in v1.

## Law 4: Local Mac editing is legitimate local authority

Outside live capture sessions, the Mac may own:

- local edit projects
- voice-over sessions
- reel assembly
- render/export jobs

## Law 5: One app, multiple modes

The Mac app should not fragment into unrelated mini-apps.

It should be one product with multiple major work modes:

- Live
- Library
- Edit
- Voice Over
- Admin

## 5. Primary Jobs To Be Done

`STSDirector` must eventually support five main jobs.

## 5.1 Live Reader and Coach

The Mac should let a remote coach:

- attach to a live actor session
- see the actor
- talk to the actor
- read and manage script flow
- send transport and teleprompter controls
- guide performance without disrupting capture authority

## 5.2 Live Session Operator

The Mac should let an operator:

- monitor session state
- manage overlays and docs
- coordinate script and camera-flow controls
- prepare transitions and notes

## 5.3 Editor

The Mac should let the user:

- assemble auditions
- cut reels
- apply SmartFill and PiP
- build timeline-based edits
- review and export polished media

## 5.4 Voice-Over Artist Workstation

The Mac should let the user:

- record voice-over auditions
- monitor and comp takes
- view script while recording
- edit and export VO deliverables

## 5.5 Admin and Operations

The Mac should let approved operators:

- view user/account state
- manage access overrides
- inspect audit history
- observe system health signals

## 6. V1 Scope

V1 should focus on the smallest high-value version of the Mac app that is still structurally correct.

## 6.1 Included in V1

### Live session shell

- session browser
- join by code/invite
- approval wait state
- live actor preview
- remote coach audio path
- teleprompter/script surface
- document surface
- command control bar
- session status indicators

### Core navigation shell

- native macOS root window
- sidebar-driven mode switching
- inspector-capable detail layouts
- reusable panel system

### Operator surfaces

- active session state panel
- connection quality panel
- script and doc panel
- control panel

### Admin seed surface

- initial access override console
- audit list shell
- placeholder system panels

## 6.2 Explicitly out of scope for V1

- full multi-track NLE parity
- marketplace or social graph surfaces
- broad collaboration editing
- advanced plug-in ecosystem
- full voice-over workstation
- spatial/visionOS workflows

## 7. Product Phases for STSDirector

## Phase D0. Shell and identity

Goal:

- create the native Mac shell correctly

Deliverables:

- app entry
- root navigation
- signed-in identity shell
- placeholder modes
- theme and design primitives

## Phase D1. Live companion and reader console

Goal:

- make the Mac useful for live remote sessions

Deliverables:

- session join flow
- approval wait flow
- actor preview
- remote audio return
- script surface
- docs surface
- transport and teleprompter commands

## Phase D2. Operator and session control depth

Goal:

- make the live session workflow more professional

Deliverables:

- richer command palette
- notes and marker tools
- faster anchor navigation
- surface availability awareness
- better disconnect and reconnect handling

## Phase D3. SmartFill and media prep integration

Goal:

- make Mac useful for media preparation, not only live coaching

Deliverables:

- SmartFill timeline template
- media import shell
- preview/export integration

## Phase D4. Editing foundation

Goal:

- introduce the serious Mac editing base

Deliverables:

- timeline shell
- asset browser
- inspector
- preview canvas
- render/export jobs

## Phase D5. Voice-over studio

Goal:

- add differentiated Mac-only value

Deliverables:

- booth mode
- script-linked VO recording
- waveform review
- take comping and export

## Phase D6. Pro desktop expansion

Goal:

- move toward full workstation maturity

Deliverables:

- reel assembly workflows
- advanced timeline tools
- richer automation and batch operations
- review and approval tools

## Phase D7. Admin and enterprise depth

Goal:

- harden the admin/operator side

Deliverables:

- richer access management
- audit analytics
- diagnostics dashboards
- support tooling

## 8. Core App Modes

The app should be organized around major work modes, not random screen piles.

Recommended top-level modes:

- `Live`
- `Library`
- `Edit`
- `Voice Over`
- `Admin`
- `System`

## 8.1 `Live`

Purpose:

- active and joinable realtime sessions

Key surfaces:

- session list
- live stage
- script and docs
- control panel
- inspector

## 8.2 `Library`

Purpose:

- local and synced assets, scripts, and project references

Key surfaces:

- projects
- scripts
- documents
- media imports
- tags and filters later

## 8.3 `Edit`

Purpose:

- audition and reel editing

Key surfaces:

- asset browser
- timeline
- preview canvas
- inspector
- render/export queue

## 8.4 `Voice Over`

Purpose:

- dedicated VO recording and finishing

Key surfaces:

- booth/record pane
- script pane
- takes pane
- waveform and comp lane
- export pane

## 8.5 `Admin`

Purpose:

- access overrides
- audit records
- support actions

## 8.6 `System`

Purpose:

- diagnostics
- connectivity
- environment and config state

## 9. Navigation Model

## 9.1 Primary shell

Recommended primary shell:

- `NavigationSplitView`

Suggested shape:

- sidebar
- content list or workspace rail
- detail/work area

This is the best starting point because it is:

- Mac-native
- extensible
- easy to evolve into editor and admin surfaces

## 9.2 Windowing model

Recommended initial windowing:

- one primary application window
- optional detached utility panels later
- optional separate editor/export windows later

Do not start with too many windows.

Start disciplined, then expand intentionally.

## 9.3 Command palette and shortcuts

Mac efficiency should be built in from the beginning.

Planned inputs:

- keyboard shortcuts
- menu commands
- command menu
- contextual right-click actions

## 10. Live Session Functional Spec

## 10.1 Session browser

The user must be able to:

- join by code
- accept invite
- view recent sessions later
- see connection and role status

## 10.2 Pre-join and approval

Join flow must include:

- session code input or invite acceptance
- waiting-for-approval state
- approval accepted/rejected result
- reconnect or retry path

## 10.3 Live stage layout

The live stage should include:

- actor preview as the primary visual surface
- optional remote self-preview if needed later
- session status bar
- control cluster
- script/doc panels

## 10.4 Session status visibility

Always visible where relevant:

- connection quality
- recording state
- teleprompter state
- current anchor
- mic/camera path state
- participant identity

## 10.5 Remote controls

The Mac should expose:

- request start/stop recording
- teleprompter show/hide
- pause/resume tracking
- jump to anchor
- speed bias
- highlight mode
- document selection
- future SmartFill/PiP entry controls as available

Controls must respect snapshot availability and participant permissions.

## 10.6 Failure behavior

If connection degrades:

- show it clearly
- preserve local UI state where possible
- freeze unsafe controls if needed
- allow reconnect and resync

## 11. Script and Document Surfaces

## 11.1 Script pane

The script pane should support:

- role-aware highlighting
- fast anchor navigation
- jump commands
- manual hold/resume
- reader-oriented emphasis

## 11.2 Document pane

The document pane should support:

- script-adjacent sides and breakdowns
- PDF/image/text viewing
- docked or tabbed context
- quick switching

## 11.3 Notes and cues

Later phases should support:

- coach notes
- cue markers
- private operator notes

## 12. Editing Functional Spec

## 12.1 Editing scope

The Mac editor should be designed as a serious timeline environment, but phased.

The first editing foundation should support:

- reel assembly
- audition assembly
- SmartFill
- PiP
- trim/crop
- basic titles
- audio layers

## 12.2 Editor layout

Recommended editor layout:

- left asset or project browser
- center preview and timeline
- right inspector
- bottom jobs/export lane later if needed

## 12.3 Editing law

The editor should be graph-backed from the beginning.

Do not ship a Mac-only private edit model that later has to be thrown away.

## 12.4 Mac-only value

The Mac should add value beyond mobile by supporting:

- bigger timeline context
- more simultaneous visual context
- keyboard efficiency
- richer export control
- voice-over integration

## 13. Voice-Over Functional Spec

## 13.1 Why VO belongs on Mac

Voice-over is a strong Mac differentiator because it benefits from:

- desktop monitoring
- microphone chain control
- large script surface
- waveform inspection
- layered audio workflows

## 13.2 V1 VO foundation

Not in the first shipping phase, but must be planned now.

The VO mode should eventually support:

- script-linked recording
- take list
- waveform review
- retake and comp flow
- export presets

## 14. Admin Functional Spec

The Mac app should include a controlled admin surface that evolves from the earlier Director handoff.

## 14.1 V1 admin seed

Include:

- user search
- access override status
- grant/revoke path
- audit trail snippet

## 14.2 Future admin depth

Later:

- diagnostic dashboards
- environment health
- support workflows
- access analytics

## 15. Platform Integration Requirements

## 15.1 File workflows

The Mac app must support:

- drag and drop
- open/import panels
- security-scoped bookmarks where required
- clear project and export locations

## 15.2 Capture preview and media integration

The Mac app will consume:

- realtime actor preview
- remote session metadata
- local imported media for editing

## 15.3 Screen and media tooling

Future desktop tooling may integrate:

- ScreenCaptureKit
- richer local audio routing
- desktop previews and background jobs

## 16. Design Direction

The Mac app should feel premium and intentional, but it should not copy the current mobile glam surface blindly.

## 16.1 Visual direction

Recommended direction:

- cinematic but restrained
- dark neutral foundation
- selective accent color
- glass and depth only where it helps hierarchy
- precise typography and spacing

## 16.2 Native-first controls

Use native Mac patterns where appropriate:

- sidebars
- inspectors
- tables and source lists
- segmented controls
- search fields
- toolbar commands

## 17. Performance Requirements

The Mac app must be engineered for:

- fast window launch
- responsive live session surfaces
- efficient preview updates
- scalable timeline rendering
- background export and job monitoring

## 18. Security and Trust Requirements

The Mac app must respect the ecosystem trust model.

Requirements:

- explicit session approval
- scoped access
- auditable admin actions
- proper local file access security
- future attestation hooks

## 19. Testing Requirements

### Functional tests

- join and approval flow
- live controls visible and correctly gated
- script and doc switching
- disconnect and reconnect behavior

### Desktop UX tests

- keyboard shortcut correctness
- focus behavior
- drag-and-drop flows
- window and panel behavior

### Editing tests

- graph-backed preview correctness
- export job correctness
- SmartFill timeline behavior

### Admin tests

- access override correctness
- audit event generation
- authorization boundaries

## 20. Rollout Safety Rules

## Rule 1

Do not port iPhone views into Mac just to move faster.

## Rule 2

Do not make the Mac app the authority for live capture sessions too early.

## Rule 3

Do not build the editor UI on top of a private non-graph data model.

## Rule 4

Do not let admin features bleed into general user UX accidentally.

## 21. Open Decisions To Resolve Later

Still open:

1. final app name and branding details
2. final pricing and packaging posture
3. exact VO phase timing
4. exact multiwindow and detached panel strategy
5. exact local project storage posture for Mac edit jobs
6. exact AppKit bridges needed for pro workflows

## 22. Final Recommendation

Lock these decisions now:

1. `STSDirector` is a native macOS app, not a stretched mobile shell
2. V1 focuses on live coach/reader value and native Mac shell correctness
3. Live authority remains on iPhone/iPad
4. Mac owns local editing and future VO workflows
5. One app contains multiple work modes instead of splitting into many mini-tools
6. The editor foundation must be graph-backed from the beginning

## 23. Recommended Next Planning Document

Create next:

- `10_Security_and_Trust/STS_Security_Trust_and_Attestation_Plan.md`

Reason:

- the platform, realtime, script, media, SmartFill, and Mac shell planning are now far enough along that the next highest-risk seam is trust, security, attestation, and enterprise-grade boundaries

End of document.
