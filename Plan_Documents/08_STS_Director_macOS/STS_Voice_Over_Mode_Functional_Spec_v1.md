# STS Voice-Over Mode Functional Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the `Voice Over` mode inside `STSDirector`.

It answers:

1. What Voice Over mode is inside the Mac product
2. What user jobs it must support first
3. What recording, review, comping, and export behaviors it needs
4. What architecture boundaries it depends on
5. What should be deferred until the foundation is stable
6. How the mode grows into a serious workstation without becoming chaotic

This is a product and workflow spec.
It is not a file-level implementation plan.

## 2. Why This Mode Exists

`STSDirector` is not only a remote coaching console.
It also needs one area where the Mac is unquestionably local authority.

Voice Over mode is one of the best early examples of that.

It gives the ecosystem:

- a native Mac recording workflow
- a high-value creator use case outside live iPhone capture
- a clean proving ground for audio-first timeline behavior
- a bridge into reels, finishing, and future directed remote sessions

It also gives the product family a second strong pillar:

- `STSCapture` owns live on-device actor capture
- `STSDirector Voice Over` owns local Mac voice performance recording and finishing

That separation is structurally healthy.

## 3. Product Definition

Voice Over mode is the native macOS environment inside `STSDirector` for:

- recording voice-over auditions
- recording commercial, animation, narration, and character reads
- managing scripts, cues, and takes
- comping and finishing deliverables
- exporting audio or reel-ready assets

It is not:

- a generic DAW replacement
- a full Pro Tools clone
- a plugin lab in v1
- a lightweight voice memo screen

It is:

- focused
- performance-oriented
- script-aware
- audition-aware
- non-destructive
- built to grow into a gold-class vertical workstation

## 4. Product Role in the Ecosystem

Voice Over mode sits at the intersection of:

- `STSScriptCore`
- `STSMediaGraph`
- `STSRenderCore`
- future `STSAudioCore`
- `STSDiagnostics`
- `STSStorage`

It should prove several long-term ecosystem truths:

1. the Mac can own serious local media workflows
2. script-aware editing can exist without turning into a general writing app
3. shared media graph contracts can handle audio-first workflows
4. the ecosystem can support both live coaching and offline finishing under one product roof

## 5. Primary Jobs To Be Done

Voice Over mode must eventually support six major jobs.

## 5.1 Audition Recording

The user can:

- load copy
- rehearse
- record multiple takes
- tag preferred takes
- export clean audition deliverables quickly

## 5.2 Directed Recording

The user can:

- record while receiving notes
- maintain script visibility
- manage retakes by cue or section
- preserve session notes and take metadata

In v1 this can be local-only.
Remote directed sessions are a later phase.

## 5.3 Take Review and Comping

The user can:

- compare takes
- select best line or section reads
- assemble a preferred comp
- keep the full take history non-destructively

## 5.4 Cleanup and Finishing

The user can:

- trim heads and tails
- normalize levels according to delivery profile
- manage fades
- prepare polished exports without leaving the STS ecosystem

## 5.5 Reel Assembly

The user can:

- combine selected spots or read sections
- build a simple voice-over reel sequence
- export deliverables suitable for review, submission, or later video packaging

## 5.6 Archive and Recall

The user can:

- reopen prior sessions
- inspect take metadata
- reuse scripts and cue lists
- preserve a trusted history of delivered work

## 6. Target Users

Primary users:

- actors recording voice-over auditions
- performers creating VO reels
- coaches or managers directing sessions
- internal studio or admin operators preparing assets

Secondary future users:

- talent managers curating client packages
- producers directing remote VO sessions
- advanced creators managing a personal VO library

## 7. Product Principles

## Principle 1: Script-aware by default

Voice Over mode should understand that reading performance is attached to copy, cues, beats, and notes.

## Principle 2: Recording first, editing second

The first experience must make recording reliable before it makes editing powerful.

## Principle 3: Non-destructive by law

Takes should remain intact.
Comping, trims, and cleanup choices should be reversible.

## Principle 4: One audio engine owner

The archaeology in the current iOS app already shows the risk of split audio ownership.

Voice Over mode must have one clear owner for:

- audio device selection
- record state
- monitor state
- playback routing
- level metering

No duplicate owner model should be tolerated.

## Principle 5: Fast to first record

The user should be able to launch, load copy, confirm input, and record quickly.

## Principle 6: Professional surface, narrow intent

The mode should feel serious, but it should not pretend to be every audio product at once.

## 8. Product Laws

## Law 1: Mac-local authority

In Voice Over mode, `STSDirector` is the local authority for:

- record transport
- take creation
- comp state
- local export
- local archive

This is different from live companion capture, where iPhone or iPad remains authority.

## Law 2: Recording engine is not UI state

The audio engine, take state, and session state must not be implicit in view lifecycle.

## Law 3: Takes are immutable source assets

Edits and comps reference source takes.
They do not overwrite them.

## Law 4: Monitoring policy is explicit

The app must always know:

- which input is armed
- whether direct monitor is expected from hardware
- whether software monitoring is active
- what output route is selected
- whether echo-risk conditions exist

## Law 5: Export profiles are explicit

The mode must not silently guess final delivery settings when it can present them clearly.

## 9. Scope Definition

## 9.1 Included in first serious version

- script or cue import
- recording session creation
- input and output device selection
- level metering
- countdown and punch-in support
- multi-take recording
- take notes and tags
- waveform review
- non-destructive trim
- basic comp assembly
- export presets for common VO deliverables

## 9.2 Explicitly out of scope for the first version

- full DAW-grade mixer
- third-party plugin ecosystem
- surround mixing
- ADR video sync tooling
- automatic noise repair with destructive processing
- advanced mastering chains
- cloud collaboration editing
- remote session co-recording

These can come later if the foundation earns them.

## 10. Work Modes Inside Voice Over

Recommendation:

Voice Over mode should have four internal work phases surfaced in one coherent layout:

1. Prep
2. Record
3. Review and Comp
4. Export

The app should feel like one session workspace, not four separate apps.

## 10.1 Prep

Purpose:

- set project identity
- load copy
- choose input and output
- set delivery profile
- rehearse before recording

## 10.2 Record

Purpose:

- arm track
- count in
- record takes
- add cue-based or freeform notes

## 10.3 Review and Comp

Purpose:

- listen back
- compare takes
- mark selects
- assemble best-read comp

## 10.4 Export

Purpose:

- confirm deliverable
- render or package output
- archive final exports and metadata

## 11. Information Architecture

Recommended main window layout:

- left sidebar for projects, sessions, scripts, and takes
- central workspace for script, waveform, or compare view
- top transport and session status bar
- right inspector for input, notes, tags, cue metadata, and export settings
- bottom lane or drawer for take bins and markers

This is the right Mac posture:

- keyboard efficient
- multi-panel
- document-centric
- inspector capable

## 12. Core Surfaces

## 12.1 Session Browser

Shows:

- recent VO projects
- active sessions
- archived sessions
- template starts

Required actions:

- New Session
- Open Session
- Duplicate Template
- Import Script

## 12.2 Recording Workspace

Required elements:

- armed input display
- input gain visibility where available
- live level meters
- transport controls
- countdown control
- talkback or note indicator for future directed mode
- record status banner
- current cue or active script section

## 12.3 Script Surface

The script surface should be first-class, not an afterthought.

It should support:

- full copy view
- cue-by-cue navigation
- optional large-type talent view
- annotations
- take-linked notes
- pronunciations or emphasis notes
- line status markers

Script behavior should integrate with `STSScriptCore`, not invent a parallel text model.

## 12.4 Takes Bin

Shows:

- all takes for the active cue or session
- take number
- duration
- notes
- selected or favorite state
- technical warnings if present

Required actions:

- audition take
- rename take
- mark select
- reject
- add note

## 12.5 Waveform and Compare Surface

The review surface should support:

- single take waveform review
- side-by-side or stacked take comparison
- cue-range audition
- markers
- basic trims

The first version does not need spectral editing.

## 12.6 Comp Timeline

The comp surface should allow:

- best-take selection by section
- assembling a preferred comp lane
- swapping chosen regions non-destructively
- previewing the current comp

This should map cleanly into `STSMediaGraph`.

## 12.7 Export Surface

Shows:

- delivery profile
- format
- sample rate
- bit depth
- mono or stereo policy
- loudness target when applicable
- destination

Required actions:

- export audio master
- export compressed review copy
- reveal exported file
- copy session summary

## 13. Functional Requirements

## 13.1 Session creation

The app must support session creation from:

- blank template
- imported script
- duplicated prior session
- future handoff from another STS product

Required session metadata:

- session ID
- project name
- role or spot name
- client or brand
- delivery due date
- notes
- delivery profile

## 13.2 Script and cue handling

The mode should support:

- plain text paste
- rich text import where feasible
- PDF reference attachment
- cue segmentation
- line numbering
- cue notes
- alternate reads

The canonical script truth still belongs to shared script models.
Voice Over mode adds audio-session semantics on top.

## 13.3 Recording

Required recording behaviors:

- arm and disarm record safely
- countdown before record
- immediate retake
- record multiple sequential takes
- stop and save cleanly
- preserve partial take state on interruption

Required take metadata:

- take ID
- cue range
- start time
- end time
- duration
- input device used
- sample rate
- channel policy
- notes
- technical flags

## 13.4 Monitoring

Required behaviors:

- input selection
- output selection
- level metering
- latency or buffer status visibility where practical
- software monitoring on or off
- warning when echo risk is likely

If hardware direct monitoring is expected, the app should state that clearly rather than pretending it owns the whole signal path.

## 13.5 Review

Required review behaviors:

- playback current take
- playback selected range
- loop selected range
- compare two or more takes
- add markers
- attach performance notes

## 13.6 Comping

Required comp behaviors:

- mark selects
- choose preferred region by cue or range
- assemble current comp
- revert comp choices
- export either the comp or the chosen full take

Comping should begin simple.
It does not need a deep track stack in the first version.

## 13.7 Cleanup

Required v1 cleanup:

- trim heads and tails
- fade in and fade out
- clip gain adjustment or take gain trim
- silence padding controls where needed

Deferred cleanup:

- advanced denoise
- de-click
- de-ess chains
- EQ chains
- compression presets beyond simple delivery normalization

## 13.8 Export

The first version should support:

- WAV master export
- compressed review export
- session package export with script and notes

Optional if low risk:

- voice-over reel export preset

## 14. Delivery Profiles

Recommendation:

Ship with explicit delivery profiles rather than endless manual permutations.

Suggested first profile families:

- Audition WAV Master
- Audition Review Copy
- Commercial Submission
- Character Read Review
- Narration Master

Each profile should define:

- sample rate
- bit depth
- mono or stereo
- loudness target if applicable
- file naming convention
- included metadata

## 15. Audio Device and Engine Requirements

Voice Over mode should have a dedicated shared audio subsystem for Mac workflows.

Recommended conceptual package:

- `STSAudioCore`

Responsibilities:

- device discovery
- input and output selection
- audio engine lifecycle
- waveform capture feeds
- level metering feeds
- monitor policy
- record transport hooks

The UI must not directly own audio graph state.

## 15.1 Recording engine ownership

There must be exactly one recording engine owner per active session.

That owner is responsible for:

- route changes
- buffer changes
- interruption handling
- active record state
- monitor state
- take finalization

This is a hard architectural rule.

## 15.2 Default quality posture

Recommendation for first serious version:

- 48 kHz default
- 24-bit preferred master when supported by pipeline
- mono default for audition voice tracks unless profile requires otherwise

The important point is not the exact number.
The important point is that the profile is explicit and validated end to end.

## 15.3 Failure handling

Required failure cases to model:

- no input device available
- revoked microphone permission
- route disappears mid-session
- disk full
- waveform generation failure
- partial take finalization failure
- export failure

Every failure must preserve session truth and explain the next safe action.

## 16. Data Model Requirements

Recommended primary objects:

- `VoiceOverProject`
- `VoiceOverSession`
- `VoiceCue`
- `VoiceTake`
- `VoiceComp`
- `VoiceDeliveryProfile`
- `VoiceExportRecord`

## 16.1 `VoiceOverProject`

Fields should include:

- `projectID`
- `title`
- `clientName`
- `roleName`
- `createdAt`
- `updatedAt`
- `scriptRef`
- `sessionRefs`
- `archiveState`

## 16.2 `VoiceOverSession`

Fields should include:

- `sessionID`
- `projectID`
- `status`
- `deliveryProfile`
- `recordingConfig`
- `cueRefs`
- `takeRefs`
- `compRef`
- `notes`

## 16.3 `VoiceCue`

Fields should include:

- `cueID`
- `scriptAnchor`
- `displayText`
- `cueOrdinal`
- `notes`
- `preferredTakeRef`
- `markerRefs`

## 16.4 `VoiceTake`

Fields should include:

- `takeID`
- `cueID`
- `ordinal`
- `sourceAudioRef`
- `waveformRef`
- `durationMs`
- `recordingConfigSnapshot`
- `createdAt`
- `noteRefs`
- `technicalFlags`
- `favoriteState`

## 16.5 `VoiceComp`

Fields should include:

- `compID`
- `sessionID`
- `selectedRegions`
- `sourceTakeRefs`
- `renderState`
- `updatedAt`

## 17. Storage and Persistence

Storage rules:

- source takes are immutable
- derived waveforms are rebuildable artifacts
- comp instructions are lightweight metadata
- exports are explicit artifacts with lineage

Persistence must support:

- app relaunch recovery
- interrupted recording recovery
- interrupted export recovery
- archive recall
- deterministic reopen of the active session

## 18. Script Integration

Voice Over mode should use the shared script domain with VO-specific overlays.

Important behaviors:

- cue lock to the active take target
- notes attached to specific cues
- alternate read notes
- emphasis or pronunciation hints
- completion state per cue

Future nice-to-have behaviors:

- transcript alignment
- cue auto-splitting suggestions
- search by spoken phrase

These can exist later, not in the first serious version.

## 19. Relationship to Media Graph

Voice Over mode should not invent a parallel audio timeline language.

It should map into the shared graph direction:

- source takes as audio assets
- cue selections or comp segments as graph clips
- voice comp lane as `audioVoiceOver`
- future beds or guide tracks as `audioGuide` or `audioMusic`

This matters because the mode will eventually connect to:

- reel assembly
- hybrid audio and video packaging
- future Mac edit flows

## 20. Keyboard and Interaction Model

Voice Over mode should be strongly keyboard friendly.

Recommended command families:

- record
- stop
- play or pause
- previous cue
- next cue
- mark select
- add marker
- add note
- toggle script focus

Exact bindings can be refined later, but keyboard efficiency is a requirement, not a bonus.

## 21. Accessibility Requirements

Required:

- VoiceOver-readable transport controls
- clear focus order
- scalable script text
- high-contrast meter and state indicators
- keyboard-only operation for the main flows
- non-color-only state communication

Voice Over mode is a text and timing heavy environment.
Accessibility should be designed into the layout from the start.

## 22. Security and Privacy

Requirements:

- local-first recording and storage
- no silent upload of takes
- explicit sharing/export only
- permission prompts only when needed
- session metadata stored predictably

Future remote-directed features must not weaken the local privacy model by default.

## 23. Diagnostics and Supportability

Required diagnostics:

- device route changes
- record start and stop times
- dropped frame or buffer warning equivalents where applicable
- take finalization outcomes
- waveform generation status
- export stage timing
- active delivery profile

This mode will be too operationally important to ship blind.

## 24. Remote Direction Future Path

Remote-directed voice-over should be a later explicit phase.

The right path is:

1. local voice-over mode first
2. robust session and audio engine ownership second
3. remote notes, talkback, and guided session layer later

Do not start with remote-directed co-record complexity.

When it comes later, remote direction should support:

- live talkback
- live script highlighting
- note markers
- approved take signaling
- optional remote participant presence

The local Mac should still remain recording authority for the actual take assets.

## 25. AI and Advanced Future Seams

Voice Over mode should be built with clean seams for future assistance, but assistance should not own the creative truth.

Good future uses:

- transcript generation
- cue segmentation suggestions
- alternate take labeling
- pronunciation note assistance
- searchable performance notes
- silence or breath pattern suggestions
- reel assembly suggestions

Unsafe first-wave uses:

- automatic destructive replacement of takes
- hidden processing chains
- opaque performance scoring that overrides the human

AI should assist the operator, not replace artistic judgment.

## 26. Phased Delivery Recommendation

## Phase VO0: Spec and shell

Deliver:

- mode shell in Director architecture
- session model
- audio subsystem boundary
- script integration boundary

## Phase VO1: Record and review foundation

Deliver:

- create session
- import script
- choose input and output
- record takes
- waveform generation
- basic playback
- notes and selects

## Phase VO2: Comp and export

Deliver:

- comp lane
- simple region selection
- export profiles
- session packaging
- archive and reopen

## Phase VO3: Pro workflow hardening

Deliver:

- improved monitoring
- punch-in polish
- compare tools
- keyboard polish
- accessibility hardening
- performance benchmarking

## Phase VO4: Advanced finishing and directed sessions

Deliver:

- remote-directed layer
- reel packaging depth
- optional cleanup tool expansion
- AI-assisted organization features

## 27. Release Readiness Criteria

Do not treat Voice Over mode as ready for serious users unless:

1. recording is stable across approved device routes
2. takes remain immutable and recoverable
3. script and cue linkage survives relaunch
4. comp state is non-destructive
5. export profiles are explicit and trustworthy
6. diagnostics are strong enough to debug real-user failures

## 28. Recommended Decisions To Lock Now

1. Voice Over mode is macOS-only at first.
2. The first release is local-first, not remote-first.
3. One dedicated audio engine owner is mandatory.
4. Script is first-class in the workspace.
5. Takes are immutable source assets.
6. Comping starts simple and non-destructive.
7. Plugin ecosystems and deep audio processing are deferred.
8. The mode must map into the shared media graph rather than inventing a private audio system.

## 29. Final Recommendation

Build Voice Over mode as one of the first serious local-authority workflows in `STSDirector`.

If this mode is disciplined:

- the Mac app gains legitimate standalone value
- audio-first graph workflows become real
- future reel editing becomes easier
- remote-directed features have a stable base
- the ecosystem becomes stronger, not more fragmented

That is the right Mac-first move.

End of document.
