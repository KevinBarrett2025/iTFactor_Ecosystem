# STS Editor Timeline and Tooling Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the editing timeline and tooling model for `STSDirector` on macOS.

It answers:

1. What the Mac editor is supposed to be
2. What the first serious editing version must support
3. How the timeline, preview, browser, and inspector should work together
4. How SmartFill, PiP, voice-over, and reels fit into one editing system
5. What should be deferred instead of overbuilt early
6. How the editor should grow from focused audition tooling into a gold-class workstation

This is a product and workflow specification.
It is not a file-level implementation plan.

## 2. Why This Mode Exists

The Mac app needs a local-authority creative surface that is more powerful than review but more focused than a generic NLE.

That surface is the editor.

It gives the ecosystem:

- a true macOS post-production workflow
- a place for auditions and reels to be assembled seriously
- a natural home for SmartFill and PiP finishing
- a long-term destination for voice-over and mixed-media packaging
- a strong reason for `STSDirector` to exist beyond live coaching

Without this, the Mac app remains a companion.
With it, the Mac app becomes a workstation.

## 3. Product Definition

The `STSDirector` editor is the native Mac timeline-based environment for:

- assembling auditions
- cutting reels
- building selects
- applying SmartFill and PiP
- integrating voice-over and other audio layers
- reviewing and exporting polished deliverables

It is not:

- a thin wrapper around the iPhone review screen
- a generic full-scope Hollywood finishing suite on day one
- a parallel island with its own private media model

It is:

- focused
- timeline-based
- graph-backed
- non-destructive
- keyboard-efficient
- purpose-built for actor, audition, reel, and coaching workflows

## 4. Product Role in the Ecosystem

The editor sits at the intersection of:

- `STSMediaGraph`
- `STSRenderCore`
- `STSSmartFillCore`
- future `STSAudioCore`
- `STSDomain`
- `STSStorage`
- `STSDiagnostics`

It should prove these ecosystem truths:

1. one graph can drive preview and export
2. Mac editing can remain native without inventing separate media truth
3. SmartFill, PiP, trim, crop, and voice-over can coexist in one timeline system
4. local-authority Mac workflows can scale beyond live-coach functionality cleanly

## 5. Product Positioning

The long-term comparison class is serious tools like Final Cut, Premiere, and CapCut, but the correct first move is not shallow parity.

The correct first move is:

- fewer features
- stronger cohesion
- faster core workflows
- better trust in preview, export, and asset state

The first serious version should feel like:

- a pro actor and reel workstation
- not a half-finished general editor

## 6. Product Laws

## Law 1: One editing system

The Mac app should not have:

- one editor for reels
- another for SmartFill
- another for PiP
- another for voice-over packaging

There should be one timeline system and one graph-backed editing model.

## Law 2: Preview is graph truth, not UI illusion

The preview canvas must be driven from the same graph intent as export.

## Law 3: Source assets are immutable

Original takes, imported media, and source audio remain intact.
The editor works through references, recipes, and derived outputs.

## Law 4: Inspector owns detail, not surprise

The timeline should stay readable.
Detailed tuning belongs in inspector workflows, not scattered hidden controls.

## Law 5: Mac-first interaction matters

The editor must support:

- keyboard-driven edits
- drag and drop
- inspector workflows
- precise scrubbing
- stable multi-panel layout

## Law 6: Focused workflow beats checkbox parity

Do not add broad features just to imitate other editors.
Add tools only when they strengthen the core STS use cases.

## 7. Primary Jobs To Be Done

The editor must eventually support six major jobs.

## 7.1 Audition assembly

The user can:

- select takes
- trim and reorder them
- add slates
- build a clean audition output quickly

## 7.2 Reel assembly

The user can:

- sequence multiple clips
- create selects
- add transitions where appropriate
- package polished reel outputs

## 7.3 SmartFill and PiP finishing

The user can:

- apply or refine SmartFill
- apply or refine PiP compositions
- review the results in the same timeline environment

## 7.4 Voice-over and audio layering

The user can:

- place voice-over takes against picture
- layer guide audio or music later
- adjust levels and timing non-destructively

## 7.5 Review and approval support

The user can:

- review cuts
- compare versions
- annotate export choices
- create review copies

## 7.6 Export and archive

The user can:

- export final deliverables
- export review proxies
- archive timeline state and output lineage

## 8. First Serious Version Scope

## 8.1 Included

- timeline shell
- asset browser
- preview canvas
- inspector
- playhead and transport
- clip trim
- clip order changes
- basic transitions or cut-only editorial in v1 depending complexity
- SmartFill and PiP entry points
- basic audio lane support
- export jobs
- project save and reopen

## 8.2 Explicitly out of scope

- unrestricted node compositor
- third-party plugin SDK
- full color grading suite
- multicam editing
- collaborative simultaneous editing
- deep motion-graphics authoring
- studio-grade audio mixer parity
- surround or immersive finishing

The first serious version should be editorially trustworthy before it is broad.

## 9. Core Workspace Layout

Recommended default Mac editor layout:

- left sidebar: project browser and asset browser
- center top: preview canvas
- center bottom: timeline
- right sidebar: inspector
- top bar: project identity, tool mode, transport summary, export actions

This is the right native posture for the product.

## 9.1 Asset browser

Should show:

- imported media
- captured takes
- slates
- SmartFill variants
- PiP variants
- voice-over takes
- exports

Required actions:

- import
- reveal in project
- favorite or tag
- insert to timeline
- audition source

The asset browser should expose curated project media, not raw backup storage.

## 9.2 Preview canvas

Should show:

- current frame
- overlays where appropriate
- safe area guides
- playback state
- selected clip transform handles when relevant

Required capabilities:

- play
- pause
- frame-step
- scrub
- zoom or fit modes
- before and after comparison for selected effects later

## 9.3 Timeline

This is the editorial core.

The timeline should support:

- track-based editing
- clip stacking
- markers
- zoom
- snapping
- selection
- playhead movement
- ripple-aware operations where supported

The first version does not need infinite track complexity, but it does need coherent track semantics.

## 9.4 Inspector

The inspector should show context-sensitive controls for:

- clip timing
- transform
- crop
- SmartFill settings
- PiP layout
- audio gain
- output settings where relevant

The inspector is where complexity belongs.

## 10. Timeline Model

The Mac editor must map directly onto the shared graph direction.

Recommended timeline primitives:

- project
- sequence
- track
- clip
- marker
- effect stack
- render profile

The timeline UI should be a native editor surface over graph-backed state, not an unrelated UI data model.

## 10.1 Track kinds

Recommended first-class track kinds:

- `videoPrimary`
- `videoSecondary`
- `pipOverlay`
- `smartFillBackground`
- `titleOverlay`
- `audioProduction`
- `audioVoiceOver`
- `audioGuide`
- `audioMusic`
- `metadataMarkers`

These match the broader media graph direction already locked.

## 10.2 Sequence posture

Recommended first serious sequence types:

- audition sequence
- reel sequence
- SmartFill polish sequence
- PiP sequence
- voice-over-over-picture sequence

The timeline can use one engine while exposing different templates for those jobs.

## 11. Project and Sequence Types

The editor should support project templates rather than one empty intimidating workspace.

Recommended starting templates:

- Self-Tape Assembly
- Reel Builder
- SmartFill Polish
- PiP Assembly
- Voice Over to Picture

Templates should:

- define default track layouts
- define output profiles
- define inspector defaults
- reduce setup friction

## 12. Tool Families

The editor should group tools by editorial intent.

## 12.1 Navigation tools

Required:

- hand or pan
- zoom timeline
- jump to playhead
- previous or next marker

## 12.2 Selection tools

Required:

- select clip
- multi-select clips
- select track contents later

## 12.3 Editorial tools

Required first version:

- trim start
- trim end
- slip later if low risk
- split or blade later if low risk
- move clip
- reorder clips

Do not flood v1 with too many tool modes.

## 12.4 Effect tools

Inspector-driven first version:

- crop
- transform
- SmartFill apply or tune
- PiP layout apply or tune
- audio gain

## 12.5 Review tools

Required:

- marker add
- note add
- version compare later
- review export action

## 13. Editorial Behaviors

## 13.1 Selection

The editor should always make clear:

- what clip is selected
- what track is active
- what the playhead is showing
- what the inspector is editing

Selection ambiguity is a major pro-editor tax.

## 13.2 Trim

Required trim behaviors:

- drag-in trim
- inspector numeric trim fields
- snap to playhead or markers where supported

Trim must be non-destructive and graph-backed.

## 13.3 Reorder and move

Required behaviors:

- drag reorder in same track
- move between compatible tracks where valid
- prevent illegal graph states clearly

## 13.4 Markers

Required markers:

- timeline markers
- clip markers
- review markers
- imported coach markers later

Markers matter heavily for this product because coaching and review are already first-class concerns.

## 14. SmartFill in the Timeline

SmartFill should not open a separate conceptual editor.

Recommended interaction:

- select clip
- choose SmartFill action
- inspector or side panel exposes SmartFill controls
- timeline reflects derived state cleanly
- preview canvas shows graph-backed result

Possible sequence models:

- SmartFill as clip effect
- SmartFill as generated background plus effect metadata

The exact implementation can be finalized later, but it must remain graph-compatible.

## 15. PiP in the Timeline

PiP should also live inside the same editorial system.

Recommended interaction:

- choose primary and secondary clips
- create PiP template or compound action
- adjust layout in inspector
- preview in canvas
- keep the output as a graph-expressible composition

The Mac editor should make PiP far more legible than current mobile-only approximations.

## 16. Voice-Over in the Timeline

Voice-over should be a native timeline citizen.

Recommended behavior:

- voice-over takes appear as assets
- user can place them on `audioVoiceOver`
- guide audio or music can live on separate lanes
- gain, trim, fades, and timing remain non-destructive

This is how the Voice Over mode and the editor stay coherent instead of drifting apart.

## 17. Preview and Playback Model

The editor should distinguish preview intents clearly.

Required preview intents:

- live editing preview
- high-fidelity review preview
- final export

The user should not need to think in those exact terms, but the product must.

## 17.1 Playback rules

Required:

- stable playhead
- frame stepping
- scrub without state corruption
- audio sync awareness
- quality adaptation where necessary

## 17.2 Preview trust rule

If preview and export diverge materially, the editor is not ready.

This is a hard release principle.

## 18. Audio Tooling

The first serious version needs enough audio control to be credible, but not a full DAW.

Required:

- clip gain
- mute or solo later if low risk
- fades
- lane visibility
- waveform display
- output profile awareness

Deferred:

- advanced EQ chains
- compressor chains
- plugin racks

## 19. Import and Asset Ingestion

The editor should support:

- import from local disk
- import from explicitly synced owner project bins later
- import from review or capture outputs where allowed
- import voice-over takes from local Mac workflows

Do not make iCloud Drive backup folders the editing browser.

The editor should operate on app-defined project assets and manifests.

## 20. Export and Deliverables

The editor must support explicit export profiles.

Recommended first export families:

- audition master
- review copy
- reel export
- voice-over over picture export
- SmartFill or PiP deliverable export

Required export signals:

- active sequence
- profile
- resolution
- codec or container
- audio policy
- job progress
- output lineage

## 21. Versioning and Undo

The editor must support safe editing history.

Required:

- undo and redo
- autosave of project state
- explicit project versions later

Do not rely on destructive mutation plus backup copy semantics.

## 22. Review and Compare Tools

The editor should eventually support:

- compare current cut to prior version
- compare SmartFill variant choices
- compare PiP layout choices
- review marker navigation

The first version can start simpler:

- timeline markers
- export review copy
- notes

## 23. Keyboard and Gesture Model

This is a Mac editor.

Required strong keyboard posture:

- play or pause
- trim commands
- nudge
- zoom timeline
- add marker
- next or previous marker
- export
- reveal inspector focus

Mouse and trackpad interactions should feel native:

- drag clips
- scroll zoom
- precise trim handles
- scrub in ruler

## 24. Accessibility Requirements

Required:

- clear focus order
- keyboard-only editorial flow for core tasks
- non-color-only selection states
- scalable inspector text
- VoiceOver-readable controls where practical

This is a professional tool.
Accessibility must be engineered, not bolted on.

## 25. Diagnostics and Supportability

The editor should expose enough diagnostics to debug real issues.

Required diagnostic domains:

- asset resolution
- graph compile failures
- preview engine failures
- export job failures
- audio route or playback state where relevant
- project autosave or load failures

## 26. Relationship to Existing STS Archaeology

Current STS archaeology already shows important lessons:

- audio ownership must be single-owner and explicit
- preview and export drift are dangerous
- SmartFill and PiP currently have separate preview/export paths that need convergence
- editor state should not be owned by player objects

The Mac editor must inherit those lessons, not repeat the same architectural splits at larger scale.

## 27. Phased Delivery Recommendation

## Phase ET0: Spec and shell

Deliver:

- editor mode shell
- project and sequence model
- preview canvas shell
- timeline shell
- inspector shell

## Phase ET1: Core editorial foundation

Deliver:

- asset browser
- sequence templates
- selection
- trim
- reorder
- playhead and transport
- project save and reopen

## Phase ET2: SmartFill, PiP, and audio lanes

Deliver:

- SmartFill inspector integration
- PiP sequence behavior
- waveform and audio lane support
- export profile groundwork

## Phase ET3: Export and review hardening

Deliver:

- export jobs
- review copy generation
- timeline marker workflows
- preview/export parity checks

## Phase ET4: Professional depth

Deliver:

- better compare tools
- version workflows
- deeper keyboard acceleration
- performance tuning
- larger asset and sequence handling

## 28. Release-Readiness Criteria

Do not call the editor ready for serious users unless:

1. timeline state persists safely
2. preview and export are trustworthy
3. SmartFill and PiP use the same editor foundation, not parallel hidden flows
4. audio lanes are stable enough for real deliverables
5. project assets are app-defined and not dependent on backup folder browsing
6. the workspace feels like a native Mac editor rather than a stretched mobile screen

## 29. Recommended Decisions To Lock Now

1. The Mac editor is one graph-backed editing system for auditions, reels, SmartFill, PiP, and voice-over packaging.
2. The first serious version focuses on editorial trust, not broad parity.
3. Asset browser, preview canvas, timeline, and inspector are the four core workspace pillars.
4. Templates are preferred over an empty generic timeline start.
5. SmartFill and PiP remain inside the same timeline model.
6. Voice-over assets are timeline citizens, not a separate export-only concept.
7. iCloud Drive backup folders are never the editor’s media browser.

## 30. Final Recommendation

Build the Mac editor as a focused, graph-backed, native creative workstation for STS media.

If this is done right:

- the Mac product gains real standalone gravity
- SmartFill and PiP become easier to reason about
- voice-over and video workflows converge cleanly
- export trust improves
- future feature growth becomes additive instead of chaotic

That is the correct editorial foundation.

End of document.
