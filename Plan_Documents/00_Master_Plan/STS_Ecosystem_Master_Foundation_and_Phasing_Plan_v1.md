# STS Ecosystem Master Foundation and Phased Execution Plan

Date: 2026-03-07
Owner: Kevin
Mode: Planning only
Status: Canonical draft v1

## 1. Purpose

This document is the build manual for the next-generation STS ecosystem.

It exists to answer five questions before implementation starts:

1. What product family are we actually building?
2. What should live in one workspace versus separate apps?
3. What must be shared across iPhone, iPad, macOS, watchOS, and future visionOS?
4. In what order should work be executed so speed increases instead of slowing down?
5. What is the north star so short-term decisions do not trap the long-term product?

This plan assumes:

- Planning first, implementation second.
- No repo changes in the current STS worktree during this planning phase.
- Native Apple-platform quality is the standard.
- Shared logic is good; forced shared UI is not.
- Authority boundaries must be explicit before feature work starts.

## 2. Executive Recommendation

### Recommendation in one sentence

Build a new ecosystem workspace with multiple native app targets and a shared package graph, not a single giant cross-platform app target and not separate repos from day one.

### The Apple-engineer way of thinking here

The right operating model is:

- one ecosystem workspace
- multiple platform-native app shells
- one shared domain and media foundation
- one authority model for live capture sessions
- separate user experiences by platform role

### What this means in practice

#### Keep iPhone and iPad together

The iPhone and iPad product should be the same authority app family.

Reason:

- Both are capture/control surfaces.
- Both need access to the same session, script, recording, teleprompter, SmartFill, PiP, and project foundations.
- iPad is not a separate product concept; it is a larger authority surface.
- Splitting iPhone and iPad early would create duplicated logic and permanent drift.

Recommendation:

- One iOS app target that supports iPhone and iPad.
- Different layouts and workflows by size class and capability, but one authority codepath.

#### Build macOS as a separate native app target

macOS should not be treated as "the iPad app on a Mac" and should not be the same UI shell.

Reason:

- The Mac product is not just a companion viewer.
- It must grow into a coach console, a full editor, a voice-over studio, and a post-production workstation.
- That requires native macOS interaction models, more advanced media workflows, keyboard-heavy UX, file workflows, multicolumn navigation, and pro-surface affordances.
- Long term, this product shape is closer to Final Cut / Premiere / CapCut desktop thinking than to an iPad app stretched wider.

Recommendation:

- Native macOS app target.
- SwiftUI where it fits.
- AppKit bridges where pro workflows require it.
- No Mac Catalyst as the main long-term foundation.

#### Keep watchOS as a companion target, not a product center

watchOS remains a lightweight remote/control endpoint.

Recommendation:

- Keep watchOS inside the ecosystem workspace.
- Treat it as a constrained remote client and status surface.
- Do not let watchOS architecture drive core platform decisions.

#### Prepare for visionOS, but do not let it distort the first build

visionOS should be planned as a future target, not a current execution burden.

Recommendation:

- Reserve package seams now.
- Do not create a visionOS app target until the domain, realtime, and media foundations are stable.
- Design 3D/spatial abstractions now so later work can snap in without rewriting core models.

### What not to do

- Do not start with separate repos for iPhone, iPad, and Mac.
- Do not start with one massive multiplatform UI target.
- Do not build the Mac app as a Catalyst stopgap if the long-term destination is a serious pro app.
- Do not let realtime networking logic live in view code.
- Do not let AI touch the critical recording path until the deterministic system is stable.

## 3. Product Family Definition

The ecosystem should be defined as a family of coordinated apps, not one monolithic app.

### 3.1 Product Line

#### A. STS Capture

Platforms:

- iPhone
- iPad

Purpose:

- Primary authority for actor sessions
- Camera recording
- Teleprompter/script execution
- SmartFill capture-side workflows
- PiP/slate/capture controls
- Local-first session/project truth

Authority:

- Recording state
- Capture configuration
- Session mutation
- Script anchor state during live sessions

#### B. STS Director

Platform:

- macOS

Purpose:

- Remote coach/reader console
- Companion live-session control
- Multi-panel document/script surface
- Voice-over recording/editing
- Full timeline editing
- SmartFill/PiP/post-production workstation
- Admin/operator tools

Authority:

- No direct authority over live session state
- Sends commands to STS Capture authority
- Owns local macOS-only editing projects and exports where applicable

#### C. STS Watch Remote

Platform:

- watchOS

Purpose:

- Fast remote trigger/control
- Session mode switching
- Lightweight status mirror

Authority:

- None
- Command-only client

#### D. STS SmartFill Utility

Platform:

- iOS utility app or utility target group

Purpose:

- Standalone SmartFill ingest/process/save
- Share-sheet handoff from Photos
- Engine proving ground outside the legacy app

Authority:

- Standalone job processing only

#### E. Future STS Spatial

Platforms:

- visionOS
- macOS
- iPad Pro where supported

Purpose:

- Spatial rehearsal
- 3D scene blocking
- LiDAR/RoomPlan capture
- Virtual staging
- Performance-space visualization

Authority:

- Future scoped

### 3.2 Long-Horizon Ecosystem Expansion

The future product family may expand into:

- entertainment-industry profile graph
- casting/collaboration network
- coach-reader marketplace
- secure messaging and session invitations
- portfolio and reel publishing
- role discovery and workflow coordination
- industry-grade media review and approvals

This is allowed in the north star, but it must not contaminate the foundation layers.

## 4. Core Product Laws

These are the laws that should govern architecture from the beginning.

### Law 1: Shared logic, separate shells

Share:

- domain models
- sync contracts
- script contracts
- media graph
- realtime protocol
- security models
- render/export engines

Do not share:

- primary platform navigation
- major layout composition
- input models
- windowing behavior
- professional tooling chrome

### Law 2: iPhone/iPad is authority for live capture

For live actor recording sessions:

- iPhone/iPad owns truth.
- Mac attaches by trust and approval.
- Watch attaches by trust and approval.
- Other clients never dual-write session state.

### Law 3: macOS is native and role-distinct

macOS is not a second copy of the mobile app.

It is:

- a reader/coach station
- a production/editor workstation
- an operator/admin surface

### Law 4: Contracts before features

Before building any cross-device feature, define:

- identity
- authority
- snapshot format
- command protocol
- persistence contract
- failure behavior
- audit trail

### Law 5: Deterministic media path first, AI second

Recording, preview, export, and remote command execution must remain deterministic even when:

- AI features are unavailable
- the network is degraded
- speech recognition is unavailable
- cloud sync is disabled

### Law 6: Social/network features must not own the core system

The future industry-network layer must sit above the app foundation, not inside it.

That means:

- separate service boundaries
- separate privacy boundaries
- separate moderation and trust rules
- separate rollout phases

## 5. Recommended Workspace Topology

## 5.1 Top-Level Shape

Create one new Xcode workspace for the ecosystem.

Recommended workspace name:

- `iTFactorEcosystem.xcworkspace`

Recommended initial contents:

- `STSCapture.xcodeproj`
- `STSDirector.xcodeproj`
- `STSUtilities.xcodeproj`
- `STSEcosystemPackages/Package.swift`

This is better than one giant `.xcodeproj` because:

- package boundaries remain visible
- platform-specific app shells stay cleaner
- future utilities can be added without bloating one project
- code ownership scales better

## 5.2 Target Inventory

### Project: `STSCapture.xcodeproj`

Targets:

- `STSCapture` (iOS universal: iPhone + iPad)
- `STSCaptureTests`
- `STSCaptureUITests`
- `STSWatchRemote` (watchOS app)
- `STSWatchRemoteTests` if needed later

### Project: `STSDirector.xcodeproj`

Targets:

- `STSDirector` (native macOS)
- `STSDirectorTests`
- `STSDirectorUITests`

### Project: `STSUtilities.xcodeproj`

Targets:

- `SmartFillUtility`
- `SmartFillShareExtension`
- optional future utility targets

### Deferred target

- `STSSpatial` (visionOS) when foundation is ready

## 5.3 Shared Package Graph

Recommended package set:

### `STSDomain`

Owns:

- project/session/take IDs
- user/workspace identities
- permissions
- domain errors
- role enums
- audit event types

### `STSPersistence`

Owns:

- SQLite schema and migrations
- repositories
- store protocols
- file references
- local transaction boundaries

### `STSScriptCore`

Owns:

- script document model
- role-tagged segments
- anchors
- tokenization
- alignment state
- teleprompter preferences model

### `STSRealtime`

Owns:

- session pairing
- invite/session code flows
- command/snapshot protocol
- transport abstraction
- reconnect logic
- latency/quality metrics

### `STSMediaGraph`

Owns:

- clip graph
- track graph
- effect stack graph
- composition contracts
- render intent types

### `STSRenderCore`

Owns:

- media processing engines
- export orchestration
- preview contracts
- codec profiles
- deterministic render pipeline

### `STSSmartFillCore`

Owns:

- SmartFill contracts
- orientation normalization
- effect chain
- background treatment
- render events

### `STSAudioCore`

Owns:

- voice-over recording contracts
- monitoring/bus graph abstractions
- speech input bus isolation
- audio route policy

### `STSVisionCore`

Owns:

- person segmentation contracts
- framing analysis
- pose analysis
- motion analysis
- future 3D capture abstractions

### `STSSecurity`

Owns:

- keychain abstractions
- app/session trust
- passkey models
- attestation hooks
- audit log contracts

### `STSCloud`

Owns:

- CloudKit data access
- sync metadata
- admin data records
- iCloud integration adapters

### `STSPlatformAdapters`

Owns:

- Photos adapters
- AppKit/UIKit bridges
- watch connectivity adapters
- ScreenCaptureKit adapters
- platform-specific file/security wrappers

### `STSUIFoundation`

Owns:

- shared design tokens
- typography/color/motion system
- platform-safe reusable controls

Important:

- `STSUIFoundation` shares primitives, not full-screen flows.

## 6. Platform Strategy Decision

## 6.1 iPhone + iPad

Recommendation:

- One iOS target.
- Universal app behavior.
- Platform-adaptive UI.

Why:

- Same authority logic.
- Same data ownership.
- Same recording/capture session truth.
- Same feature family.

What differs:

- iPad gets better split views, sidebars, timeline side panels, reader-side local controls, richer document docks, and advanced multitasking.
- iPhone remains the focused actor/capture device.

## 6.2 macOS

Recommendation:

- Separate native macOS app target.
- Same shared package graph.
- Different UI shell and command model.

Why:

- Different job to perform.
- Different user mental model.
- Different file management needs.
- Different pro-audio/video requirements.

## 6.3 Separate repos later?

Not at first.

If one day the Mac product becomes independently staffed and release-cadenced, split only after package boundaries are proven.

The order should be:

1. one workspace
2. clean packages
3. stable public interfaces
4. only then consider repo separation

## 7. Technical North Star

The north star is not "a Mac companion app."

The north star is:

An Apple-grade performance ecosystem for actors, coaches, readers, editors, and creative operators that unifies capture, live direction, script intelligence, post-production, and future industry collaboration across Apple devices.

### North-Star outcomes

- Actor can record on iPhone or iPad while a reader/coach connects from anywhere through Mac.
- Reader can see the actor and control the live session with near-real-time feedback.
- Teleprompter follows actor speech intelligently, while preserving manual fallback.
- SmartFill and PiP are shared media primitives, not isolated feature hacks.
- Mac becomes a serious post-production workstation for reels, auditions, and voice-over.
- User data remains local-first, secure, auditable, and portable.
- Future AI helps planning, search, notes, metadata, and coaching without destabilizing capture.
- Future spatial tools add rehearsal, room mapping, camera/blocking simulation, and 3D-aware editing.
- Future network/community features layer on top cleanly instead of forcing a rewrite.

## 8. Architecture Baselines

## 8.1 Persistence Baseline

Recommendation:

- Local-first SQLite remains canonical local truth.
- File assets remain file-based.
- CloudKit and iCloud are synchronization and metadata layers, not the only source of truth.

Reason:

- Deterministic local behavior matters for capture and editing.
- Pro workflows need reliable local/offline behavior.
- Realtime and editing workloads should not wait on cloud round trips.

## 8.2 Realtime Baseline

Recommendation:

- Use WebRTC for media transport.
- Use a separate signaling layer for pairing/session setup.
- Keep iPhone/iPad authority and Mac as an approved client.
- Build TURN support in from the beginning.

Reason:

- Worldwide live reader/coach use requires NAT traversal, relays, and resilient peer media flows.
- CloudKit is not a realtime transport.
- SharePlay/GroupActivities can be an Apple-only enhancement, not the main backbone.

## 8.3 AI Baseline

Recommendation:

- Keep AI behind explicit service boundaries.
- Start with assistive AI, not authoritative AI.

Early safe use cases:

- script summarization
- rehearsal notes
- take tagging
- transcript cleanup
- metadata suggestions
- smart search
- editor assist

Unsafe early use cases:

- auto-driving critical recording state
- replacing deterministic export paths
- hidden autonomous mutation of session/project truth

## 8.4 3D / Spatial Baseline

Recommendation:

- Define abstractions now.
- Ship later.

Initial scope:

- room model references
- spatial scene metadata
- 3D asset references
- camera-blocking anchors

## 9. Phased Execution Plan

The order below is optimized for long-term speed, not short-term demo value.

## Phase 0. Charter, Naming, and Decision Freeze

Goal:

- Freeze the shape of the ecosystem before any code bootstrap starts.

Deliverables:

- Canonical product map
- Final workspace and target names
- Shared package map
- Authority model
- Realtime transport decision
- Data/privacy posture
- Commercial posture notes

Exit criteria:

- No open disagreement on one-workspace/multi-target strategy.
- No open disagreement on iPhone+iPad staying together.
- No open disagreement on native macOS target.

## Phase 1. Ecosystem Workspace Bootstrap

Goal:

- Create the empty but correct shell.

Deliverables:

- New workspace
- Projects and targets scaffolded
- Local package graph scaffolded
- Build settings baseline
- Bundle ID strategy
- Shared signing/container map
- Test target scaffolding

Exit criteria:

- All shell targets compile with placeholder screens.
- Shared packages resolve cleanly.
- CI can build every target in skeleton form.

## Phase 2. Domain and Identity Contracts

Goal:

- Freeze the nouns before building verbs.

Deliverables:

- Domain IDs and naming policy
- User identity model
- App/session/device identity model
- Role/permission model
- Audit event schema
- Project/session/take domain contract

Exit criteria:

- No target defines private competing versions of core domain types.
- Serialization formats are versioned.

## Phase 3. Persistence and Local Data Foundation

Goal:

- Build the data layer the whole ecosystem can trust.

Deliverables:

- Shared SQLite contract
- File reference model
- Migration strategy
- Local transaction policy
- Asset manifest model
- Cross-target repository interface set

Exit criteria:

- Data models round-trip cleanly.
- Local-first persistence works independent of cloud sync.

## Phase 4. Media Graph and Render Foundation

Goal:

- Replace feature-specific render islands with a canonical media graph.

Deliverables:

- Track/clip/effect graph contracts
- Preview contract
- Export contract
- Deterministic media graph serialization
- Render diagnostics contract

Must absorb:

- SmartFill foundation
- PiP foundation
- trim/crop foundation
- editor export foundation

Exit criteria:

- SmartFill and PiP can be represented as graph-based operations.
- Preview/export contract is shared.

## Phase 5. SmartFill Core Extraction

Goal:

- Turn SmartFill into a first-class shared engine.

Deliverables:

- `STSSmartFillCore`
- typed events/errors
- canonical render path
- shared settings contract
- platform adapters
- golden vector tests

Exit criteria:

- No competing SmartFill render implementations remain in active architecture.
- Output and preview contracts are deterministic.

## Phase 6. Capture Authority Core

Goal:

- Harden the authority app for live recording and future remote control.

Deliverables:

- capture session authority service
- recording state machine
- device/camera policy model
- remote-safe command execution layer
- local audit hooks

Exit criteria:

- Live session state has one owner.
- Remote requests cannot bypass authority validation.

## Phase 7. Script, Teleprompter, and Alignment Core

Goal:

- Replace the current session-text teleprompter assumptions with a first-class script system.

Deliverables:

- `STSScriptCore`
- role-tagged script document model
- anchor model
- alignment engine
- manual override model
- teleprompter settings model

Exit criteria:

- Script model is independent of current session text fields.
- Tracking can be disabled without breaking script state.

## Phase 8. Realtime Session Layer

Goal:

- Make worldwide coach-reader sessions real.

Deliverables:

- pairing and session code flow
- trust approval flow
- command/snapshot protocol
- transport abstraction
- media channel contract
- reconnect and revoke flows
- latency/jitter telemetry

Exit criteria:

- Mac can attach to a live iPhone/iPad session through approved pairing.
- Command path is authoritative and auditable.

## Phase 9. iPad Authority Experience

Goal:

- Turn the authority app into a first-class iPad experience without splitting the product.

Deliverables:

- iPad-specific layout system
- richer script/doc docking
- split view operator surface
- improved local reader/coaching mode
- side-by-side content management

Exit criteria:

- iPad feels intentional, not stretched.
- Same authority engine as iPhone.

## Phase 10. macOS Director v1

Goal:

- Ship the first true Mac companion shell.

Deliverables:

- native macOS navigation shell
- session browser
- reader/coach viewport
- script/document surfaces
- transport controls
- command/snapshot binding
- operator panels

Exit criteria:

- Mac can coach/read/control a live authority session.
- Mac UI is clearly native, not a mobile port.

## Phase 11. SmartFill Utility and Share-Sheet Utility Flow

Goal:

- Prove SmartFill independently and reduce core-app integration risk.

Deliverables:

- utility app shell
- share extension
- App Group handoff
- save/import policies
- standalone job queue

Exit criteria:

- SmartFill utility works independently of the main STS app.
- Shared engine contract is proven.

## Phase 12. macOS Editing Foundation

Goal:

- Build the pro editing base.

Deliverables:

- timeline model and editor shell
- multi-clip track support
- effect stack infrastructure
- media browser
- preview/playhead model
- project save model

Exit criteria:

- Mac editor is no longer single-asset-only.
- Timeline foundation can host reels/auditions/voice-over.

## Phase 13. Voice-Over Studio

Goal:

- Add a serious voice-over workflow that the mobile app does not need to own.

Deliverables:

- voice-over capture pipeline
- booth/monitor routing model
- waveforms and take comping
- script-follow mode for VO
- punch-in support plan
- audition export presets

Exit criteria:

- Mac supports credible voice-over recording and post workflows.

## Phase 14. Security, Trust, and Admin Hardening

Goal:

- Make the ecosystem enterprise-worthy.

Deliverables:

- passkey strategy
- session/device trust model
- App Attest plan
- admin allowlist and role model
- audit ledger design
- incident logging posture
- privacy/compliance matrix

Exit criteria:

- Every cross-device connection has explicit trust semantics.
- Admin features are auditable.

## Phase 15. Networked Industry Layer

Goal:

- Define the future social/collaboration layer without poisoning the base architecture.

Deliverables:

- profile graph model
- contact/reputation primitives
- messaging/invite primitives
- project/reel sharing model
- coach/reader marketplace concept
- moderation/trust boundary

Exit criteria:

- Network layer sits above product foundation.
- No foundation package requires social graph dependencies.

## Phase 16. AI, Search, and Knowledge Layer

Goal:

- Add intelligent assistance on top of stable systems.

Deliverables:

- transcript indexing
- semantic search
- rehearsal notes summarization
- project intelligence
- guidance surfaces
- assistant safety rules

Exit criteria:

- AI never becomes the only path for required behavior.
- All AI mutations are reviewable or reversible.

## Phase 17. Spatial, LiDAR, 3D, and visionOS

Goal:

- Expand into future-facing creation and rehearsal experiences.

Deliverables:

- room model abstraction
- 3D asset pipeline
- virtual set references
- rehearsal blocking model
- visionOS product exploration

Exit criteria:

- Spatial work plugs into the package graph without rewriting the base system.

## 10. Immediate Build Order for Fast Execution

If execution began right after planning, the first sequence should be:

1. Phase 0
2. Phase 1
3. Phase 2
4. Phase 3
5. Phase 4
6. Phase 5
7. Phase 6
8. Phase 7
9. Phase 8
10. Phase 9
11. Phase 10

This order matters.

Why:

- It builds the puzzle pieces before the picture.
- It prevents platform drift.
- It keeps Mac and iPad work from inventing their own private foundations.
- It front-loads contracts, which shortens later build time.

## 11. What Should Be Planned Before Any Line of New Code

These sub-docs should exist before implementation begins:

1. Workspace topology and bundle/container plan
2. Package boundary and dependency rulebook
3. Domain model dictionary
4. Persistence schema and migration strategy
5. Realtime protocol and trust model
6. Script/teleprompter contract
7. Media graph contract
8. SmartFill canonical contract
9. macOS Director shell specification
10. Security and compliance plan
11. Test strategy and acceptance matrix

## 12. First 90-Day Planning and Build Program

If the goal is to execute fast but safely, the first 90-day focus should be:

### Days 1-14

- finalize canonical planning docs
- name targets/packages
- decide bundle and app record strategy
- freeze authority model
- freeze realtime transport direction

### Days 15-30

- create workspace shell
- create package skeletons
- stand up CI build matrix
- define domain contracts

### Days 31-45

- persistence contract
- script contract
- SmartFill contract
- media graph contract

### Days 46-60

- start SmartFill core extraction
- start authority session core
- start realtime protocol prototype

### Days 61-75

- build Mac shell skeleton
- build iPad adaptive shell
- connect command/snapshot mock flows

### Days 76-90

- validate foundation integration
- cut scope
- lock next implementation wave

## 13. Testing Philosophy

The testing strategy should mirror the architecture.

### Required layers

- package unit tests
- persistence round-trip tests
- protocol serialization tests
- media golden tests
- deterministic preview/export tests
- realtime contract tests
- UI flow tests by target
- device matrix for capture and audio behavior

### Special rule

Cross-platform work is not "done" when it compiles on all targets.

It is done when:

- authority is correct
- contracts are stable
- deterministic tests pass
- device behavior matches design

## 14. Risks to Avoid Early

### Risk 1: Building the Mac UI before the shared contracts

Outcome:

- the Mac product invents private models

Avoid by:

- freezing domain/script/realtime/media contracts first

### Risk 2: Splitting iPad from iPhone too early

Outcome:

- duplicated authority logic

Avoid by:

- one authority app target
- adaptive UI

### Risk 3: Using CloudKit as realtime transport

Outcome:

- unreliable live session behavior

Avoid by:

- dedicated signaling and media transport

### Risk 4: Letting AI drive deterministic media behavior

Outcome:

- unstable capture/export pipeline

Avoid by:

- keeping AI assistive and optional

### Risk 5: Building social graph features before trust/security

Outcome:

- privacy and moderation risk

Avoid by:

- separate later phase with explicit trust architecture

### Risk 6: Relying on Mac Catalyst for a pro desktop future

Outcome:

- interaction debt
- file workflow debt
- performance and UX compromises

Avoid by:

- native macOS target from the beginning

## 15. Recommended Folder Layout on Disk

Suggested structure for the ecosystem planning workspace root:

- `00_Master_Plan/`
- `01_Workspace_Topology/`
- `02_Domain_Model/`
- `03_Persistence/`
- `04_Realtime/`
- `05_Script_and_Teleprompter/`
- `06_Media_Graph/`
- `07_SmartFill/`
- `08_STS_Director_macOS/`
- `09_STS_Capture_iOS_iPadOS/`
- `10_Security_and_Trust/`
- `11_Test_Strategy/`
- `12_Research/`
- `99_Archive/`

## 16. Final Decision Summary

These are the planning decisions this document recommends locking now:

1. Start with one new ecosystem workspace.
2. Use multiple native app targets, not one giant app target.
3. Keep iPhone and iPad together in one authority app.
4. Build macOS as a separate native target.
5. Keep watchOS as a companion target.
6. Defer visionOS target creation, but reserve seams for it now.
7. Use shared Swift packages as the real foundation.
8. Use local-first persistence as the base truth.
9. Use dedicated realtime transport for live reader/coach sessions.
10. Treat SmartFill, PiP, teleprompter, and editing as shared engines, not isolated feature islands.
11. Keep AI assistive until deterministic systems are fully stable.
12. Keep the future social/industry graph as a later layer above the product foundation.

## 17. Next Documents To Create

The next most useful planning documents after this one are:

1. Workspace topology and target matrix
2. Shared package dependency law
3. Realtime session protocol spec
4. Script and teleprompter domain spec
5. Media graph and render contract
6. SmartFill canonical extraction plan
7. macOS Director functional specification
8. Security, trust, and attestation plan
9. Master test and validation strategy

End of document.
