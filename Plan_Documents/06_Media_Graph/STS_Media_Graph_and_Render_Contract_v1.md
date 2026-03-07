# STS Media Graph and Render Contract

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the shared media graph and render contract for the STS ecosystem.

It is the foundation that must unify:

- preview
- export
- SmartFill
- PiP
- trim and crop
- future multi-track editing
- future voice-over and post workflows

This is not a UI layout spec.
This is not an implementation file map.
This is the contract for how media should be represented and processed across the product family.

## 2. Problem Statement

Current STS behavior includes multiple media paths:

- capture review preview
- editor preview
- SmartFill preview and export
- PiP export
- general export flows

That split is survivable in a single iPhone app, but it is not survivable in a cross-platform ecosystem with:

- native macOS editing
- iPad authority surfaces
- utility apps
- future voice-over workflows
- future 3D/spatial extensions

The core problem is:

STS currently has multiple media behaviors, but it does not yet have one canonical media language.

## 3. Core Decision

Recommendation:

- Build a shared `STSMediaGraph` model plus a shared `STSRenderCore` contract.
- Represent media work as graph-based tracks, clips, effects, and render intents.
- Treat SmartFill and PiP as graph-expressible operations, not isolated one-off pipelines.

## 4. Domain Goals

The media graph must support:

1. deterministic preview and export contracts
2. single-clip mobile flows
3. multi-track Mac editing flows
4. SmartFill as a first-class graph operation
5. PiP as a first-class graph operation
6. audio and voice-over layers
7. future proxies and background rendering
8. serialized persistence
9. stable diagnostics and golden tests

## 5. Non-Goals for v1

The initial contract does not need to fully solve:

- every NLE feature found in Final Cut or Premiere
- third-party plugin SDK support
- distributed cloud render farms
- arbitrary collaborative timeline editing
- advanced compositing graphs with unrestricted node editors

## 6. Design Laws

## Law 1: One graph, many intents

There should not be separate private data models for:

- preview
- export
- SmartFill
- PiP
- editor save

There should be:

- one graph
- multiple render intents

## Law 2: Graph truth is not player state

The canonical truth is not:

- an `AVPlayer`
- an `AVPlayerItem`
- a view controller
- a UI selection

The canonical truth is:

- serialized graph state
- render intent
- output profile

## Law 3: Render intent is explicit

The system should know whether it is rendering for:

- live preview
- review preview
- thumbnail
- export
- proxy
- analysis

That intent should shape performance and quality decisions.

## Law 4: Media features should compose

SmartFill, PiP, crop, trim, color, and voice-over should be composable graph operations.

They should not require private parallel pipelines to coexist.

## Law 5: Determinism beats convenience

If preview and export differ materially, the graph or intent model is wrong or incomplete.

## 7. High-Level Graph Overview

Recommended conceptual shape:

```text
MediaProject
  contains TimelineGraph
  contains AssetCatalog
  contains RenderProfiles
  contains Diagnostics

TimelineGraph
  contains ordered Tracks
  each Track contains Clips
  Clips contain effect stacks and timing info

RenderRequest
  references MediaProject
  references RenderIntent
  references OutputProfile
```

## 8. Core Domain Types

## 8.1 `MediaProject`

Top-level container for graph-based media work.

Required fields:

- `projectID`
- `version`
- `canvasSpec`
- `fps`
- `assetCatalog`
- `timeline`
- `renderProfiles`
- `metadata`

## 8.2 `CanvasSpec`

Defines intended output space.

Required fields:

- width
- height
- aspect ratio
- color space
- dynamic range policy

## 8.3 `TimelineGraph`

Ordered track system that can scale from simple mobile review to Mac editing.

Required fields:

- `timelineID`
- `duration`
- `tracks`
- `markers`

## 8.4 `Track`

Represents one layer of media or control semantics.

Required fields:

- `trackID`
- `trackKind`
- `ordinal`
- `isEnabled`
- `isLocked`
- `clips`

### Recommended initial track kinds

- `videoPrimary`
- `videoSecondary`
- `smartFillBackground`
- `pipOverlay`
- `titleOverlay`
- `audioProduction`
- `audioVoiceOver`
- `audioMusic`
- `audioGuide`
- `metadataMarkers`

## 8.5 `Clip`

The fundamental media unit.

Required fields:

- `clipID`
- `assetRef`
- `trackID`
- `sourceRange`
- `timelineRange`
- `transform`
- `effects`
- `metadata`

## 8.6 `AssetRef`

Stable reference to source or generated media.

Required fields:

- `assetID`
- `assetKind`
- `storageRef`
- `provenance`

### Recommended asset kinds

- `capturedVideo`
- `capturedPhoto`
- `generatedSmartFill`
- `generatedPiP`
- `editedRender`
- `voiceOverTake`
- `image`
- `documentDerivedGraphic`
- `proxy`
- `future3DAsset`

## 8.7 `EffectStack`

Ordered effect list for a clip.

Required fields:

- `effectIDs`
- `effectOrder`

## 8.8 `MediaEffect`

Polymorphic effect family.

Initial effect types should include:

- `trim`
- `crop`
- `transform`
- `opacity`
- `blendMode`
- `colorAdjust`
- `smartFill`
- `pipLayout`
- `speed`
- `audioGain`
- `audioDucking`
- `audioEQ`

## 8.9 `RenderIntent`

Defines why the graph is being rendered.

Required intents:

- `livePreview`
- `reviewPreview`
- `thumbnail`
- `export`
- `proxyGeneration`
- `analysisPass`

## 8.10 `OutputProfile`

Defines desired output characteristics.

Required fields:

- `profileID`
- `codec`
- `container`
- `resolutionPolicy`
- `bitratePolicy`
- `frameRatePolicy`
- `audioPolicy`
- `colorPolicy`

## 8.11 `RenderRequest`

Canonical render request envelope.

Recommended shape:

```swift
struct RenderRequest: Codable {
    let requestID: UUID
    let projectID: UUID
    let graphVersion: Int
    let intent: RenderIntent
    let outputProfileID: String?
    let destinationPolicy: DestinationPolicy
    let diagnosticsLevel: DiagnosticsLevel
}
```

## 8.12 `RenderResult`

Required fields:

- `requestID`
- `status`
- `outputRefs`
- `diagnostics`
- `timing`

## 9. Relationship to Existing STS Feature Areas

## 9.1 SmartFill

SmartFill must be representable as graph data, not only as a job side path.

Recommended representation:

- foreground clip on `videoPrimary`
- generated or selected background clip on `smartFillBackground`
- `smartFill` effect stack entry defining style parameters

## 9.2 PiP

PiP must be representable as graph data.

Recommended representation:

- primary clip on `videoPrimary`
- secondary clip on `pipOverlay`
- `pipLayout` effect defines frame, crop, and position rules

## 9.3 Trim and crop

Trim and crop become effects or clip-range transforms inside the same graph, not standalone preview state.

## 9.4 Voice-over

Voice-over should be modelled as:

- `audioVoiceOver` track
- clip timing
- gain/EQ/ducking effects

## 9.5 Mac editing timeline

The macOS editor is a richer shell over the same graph, not a separate media truth system.

## 10. Preview Contract

## 10.1 Preview law

Preview must be graph-aware and intent-aware.

It should not rely on ad hoc feature-specific player setup.

## 10.2 Preview result types

The preview layer may produce:

- AVFoundation-backed preview composition
- player item or equivalent preview asset
- still thumbnail
- waveform/analysis visualization

But those are outputs of render intent, not the graph itself.

## 10.3 Preview performance rules

`livePreview` may:

- use lower-resolution proxies
- defer expensive effects where explicitly allowed

`reviewPreview` should be closer to export fidelity.

## 11. Export Contract

## 11.1 Export law

Export must be a render intent over the same graph, not a different private composition logic tree.

## 11.2 Export rules

Every export should specify:

- output profile
- naming policy
- destination policy
- diagnostics level

## 11.3 Output profile policy

Initial profiles should support:

- review/share
- balanced 1080p
- high quality master
- source-preserving where valid
- voice-over optimized profile later

## 12. Proxy and Cache Model

The graph should support proxies from the beginning, even if v1 uses them sparingly.

## 12.1 Proxy use cases

- macOS timeline scrubbing
- large-asset previews
- background relinking
- degraded-device preview support

## 12.2 Cache identity

Caches should be keyed by:

- graph version
- render intent
- output profile
- relevant asset hashes

## 13. Audio Model

## 13.1 Audio must be first-class

Do not treat audio as an afterthought under a video-only graph.

The model must support:

- production audio
- guide audio
- remote-reader playback references where needed
- voice-over takes
- music and ambience later

## 13.2 Audio effect examples

- gain
- mute
- ducking
- EQ
- time trim
- fade in/out

## 14. Metadata and Marker Model

The media graph should support timeline markers for:

- notes
- jump points
- take markers
- cue points
- export chapters if needed later

Markers should not be hardcoded as UI-only annotations.

## 15. Diagnostics Contract

Render diagnostics should be stable and structured.

Capture:

- request ID
- graph version
- asset IDs
- render stage timings
- failure reason
- warning list

This matters for:

- SmartFill parity
- export reliability
- Mac editor debugging
- future support tooling

## 16. Platform Mapping

## 16.1 STSCapture

Uses the graph for:

- capture review preview
- quick edit flows
- SmartFill/PiP initiation
- export/review surfaces

## 16.2 STSDirector

Uses the graph for:

- full timeline editing
- voice-over workflows
- reel assembly
- higher-fidelity review and export

## 16.3 SmartFill Utility

Uses the graph for:

- isolated SmartFill job construction
- deterministic preview/export

## 17. Persistence Model

The graph must be serializable and versioned.

Recommended persistence pieces:

- `MediaProject` record
- `AssetCatalog` record set
- render profile definitions
- generated output registry

The graph serialization should be independent of any one platform UI implementation.

## 18. Migration Strategy from Current STS

## 18.1 Current-state reality

Current STS has separate paths for:

- SmartFill
- PiP
- trim/crop editor
- export
- preview

## 18.2 Migration law

Do not try to replace all legacy media code in one sweep.

Instead:

1. define the graph contract
2. adapt one feature area at a time
3. create adapters from legacy outputs into graph concepts
4. retire legacy private paths incrementally

## 18.3 Recommended migration order

1. SmartFill
2. PiP
3. trim/crop editor
4. export
5. full Mac timeline

## 19. Testing Matrix

### Graph tests

- track ordering
- clip timing
- serialization round-trip
- effect ordering

### Preview tests

- livePreview graph compiles
- reviewPreview matches expected state
- preview cache invalidates correctly

### Export tests

- export uses same graph truth
- output profiles resolve correctly
- diagnostics emit stable IDs and timings

### Feature parity tests

- SmartFill graph parity
- PiP graph parity
- trim/crop parity

## 20. Rollout Phases

## Phase M0. Contract freeze

Deliverables:

- graph types
- render request/result types
- output profile types

## Phase M1. SmartFill graph adaptation

Deliverables:

- SmartFill represented cleanly in graph

## Phase M2. PiP graph adaptation

Deliverables:

- PiP represented cleanly in graph

## Phase M3. Export unification

Deliverables:

- export path reads graph truth

## Phase M4. Mobile edit integration

Deliverables:

- trim/crop/mobile preview flows use graph contracts

## Phase M5. Mac timeline foundation

Deliverables:

- richer multi-track UI shell over same graph

## 21. Open Decisions To Resolve Later

Still open:

1. exact serialization format detail
2. exact proxy file policy
3. exact HDR and color management policy
4. exact plugin/extension posture for future Mac workflows
5. exact waveform and audio-analysis storage strategy

## 22. Final Recommendation

Lock these decisions now:

1. one shared media graph exists across the ecosystem
2. preview and export are render intents over one graph
3. SmartFill and PiP become graph-expressible features
4. audio is first-class in the graph from the beginning
5. graph truth stays independent from player/view/controller state
6. migration happens feature area by feature area, not as one rewrite

## 23. Sources Consulted

Primary sources used for this planning recommendation:

- AVFoundation overview
- ScreenCaptureKit documentation
- Apple media and graphics workflow guidance

Representative links:

- https://developer.apple.com/av-foundation/
- https://developer.apple.com/documentation/screencapturekit/capturing-screen-content-in-macos
- https://developer.apple.com/videos/play/wwdc2024/10155/

## 24. Recommended Next Planning Document

Create next:

- `07_SmartFill/STS_SmartFill_Canonical_Extraction_Plan.md`

Reason:

- the graph contract now exists, so SmartFill extraction can be specified cleanly against it
- SmartFill is the highest-value media feature to normalize first

End of document.
