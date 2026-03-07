# STS SmartFill Canonical Extraction Plan

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how SmartFill should be extracted, normalized, and rebuilt as one canonical shared engine for the STS ecosystem.

It answers:

1. What SmartFill should become
2. What must be extracted from the existing STS implementation
3. What must be discarded or deprecated
4. In what order SmartFill should be migrated
5. How to preserve behavior while reducing architecture debt
6. How SmartFill should serve iOS utility, STS Capture, and future macOS editing

This is both:

- a domain normalization plan
- a phased implementation migration plan

## 2. Problem Statement

Current STS SmartFill is strategically valuable but architecturally fragmented.

The existing codebase already proves demand and feature value, but archaeology shows several problems:

- multiple render paths exist
- preview and export are not guaranteed to be the same path
- persistence semantics are mixed
- notifications are inconsistent
- SmartFill logic is mixed with app lifecycle, repository, and UI state
- SmartFill is treated partly as a feature, partly as a job system, and partly as a variant path

That architecture is too fragile for the future ecosystem, where SmartFill must power:

- STS Capture on iPhone and iPad
- SmartFill Utility on iOS
- future macOS timeline workflows
- graph-based preview and export

The right question is not "how do we patch SmartFill again."
The right question is "how do we promote SmartFill into one canonical product-grade engine."

## 3. Core Decision

Recommendation:

- Extract SmartFill into `STSSmartFillCore`
- Make it graph-compatible with `STSMediaGraph`
- Build a platform-neutral engine with platform-specific adapters
- Normalize preview and export around one render contract
- Use a standalone utility app as the proving ground before full STS reintegration

## 4. SmartFill Product Definition

SmartFill should become:

- a shared media transformation engine
- a graph-compatible effect system
- a standalone utility capability
- a feature that can be applied within capture and editing products

SmartFill should not remain:

- a UI-owned feature island
- a notification-defined side path
- a pile of private preview/export implementations

## 5. What SmartFill Must Support

The canonical engine must support:

1. portrait-source analysis
2. background generation or selection
3. style presets and custom style parameters
4. deterministic preview and export
5. foreground/background compositing
6. local-only processing
7. iOS utility flows
8. STS Capture integration
9. future macOS timeline editing

## 6. Non-Goals for the First Canonical Extraction

The first canonical extraction does not need to solve:

- cloud rendering
- arbitrary batch farms
- AI-generated background synthesis
- collaborative SmartFill editing
- every future motion graphics extension

## 7. SmartFill Laws

## Law 1: One render engine

There must be one canonical SmartFill render path.

Different output intents may exist, but they must go through one engine contract and one effect model.

## Law 2: Preview and export share truth

If preview and export differ materially, the system is still wrong.

## Law 3: Platform-neutral core, platform adapters outside

The engine must not depend on:

- SwiftUI
- UIKit
- AppKit
- repository types
- app navigation state

## Law 4: Persistence is explicit

SmartFill output persistence must not be left to ad hoc variant mutations or inconsistent side effects.

## Law 5: Utility-first proving ground

The standalone SmartFill utility is the safest early proving ground because it reduces legacy wiring noise.

## 8. Target Architecture

## 8.1 Package and layer shape

Recommended components:

### `STSSmartFillCore`

Owns:

- SmartFill domain contracts
- orientation normalization policy
- style model
- background source model
- render orchestration
- diagnostics
- progress events

### `STSRenderCore`

Owns:

- shared rendering contract
- preview/export request and result semantics
- output profiles

### `STSMediaGraph`

Owns:

- graph representation that can host SmartFill as track + effect constructs

### `STSPlatformAdapters`

Owns:

- Photos import/save
- file import/export
- app-group manifest handling
- background task integration

### App shells

- `SmartFillUtility`
- `STSCapture`
- `STSDirector`

## 8.2 Canonical SmartFill model

SmartFill should map to graph concepts as:

- subject clip on primary video track
- SmartFill background source on background track
- `smartFill` effect entry containing style and behavior parameters

## 9. Canonical Domain Types

## 9.1 `SmartFillJobRequest`

Required fields:

- `jobID`
- `sourceVideoRef`
- `backgroundSource`
- `style`
- `outputSpec`
- `savePolicy`
- `requestOrigin`

## 9.2 `SmartFillBackgroundSource`

Supported cases:

- `autoPreset`
- `customImage`
- `customVideo`

Optional future:

- `generatedBackground`
- `graphReference`

## 9.3 `SmartFillStyle`

Must include:

- preset identity where applicable
- blur
- saturation
- brightness
- contrast
- vignette
- grain
- shadow lift
- highlight rolloff
- additional future-safe style metadata

## 9.4 `SmartFillOutputSpec`

Must include:

- canvas
- codec
- bitrate policy
- frame-rate policy
- audio policy

## 9.5 `SmartFillEvent`

Canonical event set should include:

- `queued`
- `validating`
- `preparing`
- `rendering(progress)`
- `exporting(progress)`
- `saving`
- `completed(result)`
- `failed(error)`
- `cancelled`

## 9.6 `SmartFillResult`

Required fields:

- `jobID`
- `outputRefs`
- `durationMs`
- `diagnostics`
- `savedToDestination`

## 9.7 `SmartFillError`

Must include typed errors such as:

- invalid input
- unsupported source
- unsupported codec
- permission denied
- export failed
- save failed
- cancelled
- insufficient storage
- internal invariant

## 10. Current-State Archaeology Summary

The legacy STS implementation has already surfaced the key problems that must be fixed.

### Known current-state issues to lock into planning

1. Multiple render implementations exist.
2. Preview can diverge from export.
3. Notification payloads differ.
4. Persistence semantics mix inline update and standalone take creation.
5. Some logic still assumes portrait-only gating based on mutable orientation metadata.
6. Render assumptions such as frame rate and output profile are not consistently centralized.

These are not implementation details to ignore.
They are the extraction requirements.

## 11. Extraction Strategy

## 11.1 Guiding approach

Do not perform a one-shot rewrite.

Use a staged extraction:

1. freeze contracts
2. prove them in a standalone utility
3. bridge legacy STS to the new core
4. retire legacy private paths gradually

## 11.2 Why utility-first is correct

The utility app:

- reduces legacy wiring noise
- forces the engine to stand on its own
- makes Photos/share-extension flows explicit
- lets parity be proven without destabilizing STS Capture

## 11.3 Why STS reintegration comes later

Reintegrating into STS too early would drag the new engine back into:

- old notification paths
- old repository mutation assumptions
- old UI-owned lifecycle behavior

The utility proves the engine first.

## 12. Canonical Execution Phases

## Phase SF0. Contract freeze

Goal:

- freeze canonical SmartFill nouns before touching implementation

Deliverables:

- request/result/event/error types
- style model
- output model
- background source model
- adapter interfaces

Exit criteria:

- compile-safe contracts exist
- no unresolved ambiguity about output or persistence semantics

## Phase SF1. Legacy archaeology harness

Goal:

- build the parity and evidence baseline

Deliverables:

- golden sample inputs
- golden expected outputs
- baseline timing measurements
- known variance notes
- visual comparison methodology

Exit criteria:

- SmartFill behavior is measured, not remembered

## Phase SF2. `STSSmartFillCore` extraction

Goal:

- create the platform-neutral engine

Deliverables:

- core engine package
- orientation normalization policy
- render orchestration
- diagnostics contract
- deterministic event stream

Exit criteria:

- core engine compiles independent of app shells
- no UI or repository types leak into the package

## Phase SF3. Canonical preview/export unification

Goal:

- make preview and export share the same truth

Deliverables:

- preview request path through shared engine contract
- export request path through shared engine contract
- parity tests proving equivalence within tolerance

Exit criteria:

- preview/export divergence is no longer an accepted architecture state

## Phase SF4. SmartFill Utility shell

Goal:

- stand up the first production proving surface

Deliverables:

- minimal utility app
- import source
- style selection
- render/save confirmation

Exit criteria:

- utility can process supported jobs end-to-end

## Phase SF5. Share extension and handoff

Goal:

- support Photos share-sheet handoff

Deliverables:

- share extension
- app group manifest format
- utility wake/handoff path
- resume/recovery behavior

Exit criteria:

- utility can accept a supported movie from Photos and process it predictably

## Phase SF6. STS Capture reintegration

Goal:

- replace legacy SmartFill entrypoints with the new engine

Deliverables:

- capture-side adapter
- current UI integration bridge
- typed event bridge
- rollout guard or feature flag if needed

Exit criteria:

- STS Capture is using the canonical engine under the hood

## Phase SF7. Graph-native SmartFill

Goal:

- make SmartFill a first-class graph capability

Deliverables:

- graph mapping for subject/background/effect
- graph-native preview path
- graph-native export path

Exit criteria:

- SmartFill is expressible inside `STSMediaGraph`

## Phase SF8. macOS timeline integration

Goal:

- make SmartFill available inside the Mac editing model

Deliverables:

- SmartFill track template
- editable style controls
- graph-backed render integration

Exit criteria:

- Mac editor can apply and edit SmartFill as a timeline-backed effect system

## 13. Legacy-to-Canonical Mapping

## 13.1 Legacy inputs

Map existing SmartFill inputs into canonical request types:

- original source path -> `sourceVideoRef`
- settings snapshot -> `style`
- implicit defaults -> explicit `outputSpec`
- existing take context -> `requestOrigin` and save policy

## 13.2 Legacy outputs

Map existing output side effects into explicit result handling:

- saved asset
- created standalone take
- variant reference update
- diagnostics

## 13.3 Notification replacement

Legacy notification sprawl should be replaced by:

- typed async event streams
- bridge adapters only where older STS surfaces still depend on notifications

## 14. Persistence Policy

## 14.1 Persistence law

SmartFill persistence must be intentional and configurable.

Supported policies should distinguish:

- standalone output creation
- capture-app variant update
- save-to-Photos
- save-to-files

## 14.2 Preferred future default

Preferred future behavior:

- utility app creates standalone outputs
- STS Capture chooses explicitly whether output is standalone or attached as a variant path
- Mac editor writes graph-backed outputs or derived renders explicitly

## 14.3 Do not hide persistence semantics

The user and product must know whether SmartFill produced:

- a new independent asset
- a variant of an existing take
- a Photos-saved output

## 15. Preview Policy

## 15.1 Preview levels

SmartFill preview should support:

- still preview
- live lightweight preview
- full-fidelity review preview

These are different intents, not different truths.

## 15.2 Preview rule

Still previews are allowed as fallback or convenience, but they must be recognized as preview intents, not mistaken for full render equivalence.

## 16. Output Policy

## 16.1 Output profile rules

SmartFill output must not hardcode format assumptions in scattered places.

Profiles should be centralized.

Minimum profile families:

- utility-default social/share profile
- balanced 1080p profile
- high-quality profile
- future editor-integrated profile

## 16.2 Frame rate policy

Frame rate policy must be explicit.

No hidden hard-coded frame-rate forcing should remain once the canonical engine is in place.

## 17. Diagnostics and Evidence

Every SmartFill run should be able to produce structured diagnostics:

- source metadata
- output profile
- timing stages
- warnings
- errors
- render engine version

This is essential for:

- parity debugging
- performance tuning
- future support tooling

## 18. Test Strategy

### Unit tests

- style clamping
- background source rules
- output profile mapping
- error mapping

### Golden-media tests

- portrait input baseline
- custom background image baseline
- custom background video baseline
- short background loop policy baseline

### Preview/export parity tests

- still preview intent correctness
- live preview intent correctness
- export equivalence within tolerance

### Integration tests

- utility ingest to save flow
- share extension handoff
- STS Capture adapter flow

### Performance tests

- 10-second 1080p target timings
- 30-second 1080p target timings
- memory budget tracking

## 19. Rollout Safety

## 19.1 Adapter-first reintegration

When integrating back into STS Capture:

- keep the current UI surface stable where possible
- swap engine internals behind adapters
- measure parity before deleting legacy code

## 19.2 Feature-flag posture

It is acceptable to keep a temporary fallback path during reintegration.

It is not acceptable to let both systems remain permanent first-class architectures.

## 20. macOS Positioning

SmartFill on macOS should not be a one-off export trick.

It should become:

- a graph-native timeline template
- an editable effect stack
- a reusable post-production building block

Recommended initial Mac expression:

- subject track
- SmartFill background track
- style inspector
- export through canonical engine

## 21. What Should Be Reused from Existing STS

Reuse:

- orientation learnings
- asset import/save primitives
- proven style semantics
- existing output naming knowledge where useful
- parity test examples

Do not blindly reuse:

- old notification contracts
- mixed preview fallbacks as permanent architecture
- multiple exporters/compositors as co-equal paths
- private repository mutation assumptions inside engine code

## 22. Risks to Avoid

### Risk 1

Re-extracting SmartFill but keeping multiple canonical render paths.

Avoid by:

- explicitly designating one engine and one truth model

### Risk 2

Reintegrating into STS before the utility app proves the engine.

Avoid by:

- utility-first execution

### Risk 3

Letting graph integration wait until much later.

Avoid by:

- designing SmartFill core against the media graph contract now

### Risk 4

Hiding output/persistence semantics again.

Avoid by:

- explicit save policies and typed results

## 23. Immediate Build Order After Planning

If implementation began from this doc, the SmartFill-specific work order should be:

1. contract freeze
2. golden harness
3. core extraction
4. preview/export unification
5. utility shell
6. share extension
7. STS Capture adapter reintegration
8. graph-native Mac integration

## 24. Final Recommendation

Lock these decisions now:

1. `STSSmartFillCore` becomes the canonical SmartFill engine
2. utility-first proving strategy is the correct first implementation path
3. preview and export must share one truth model
4. SmartFill should be graph-compatible from the beginning
5. legacy STS reintegration must happen through adapters, not rewrites
6. SmartFill persistence and save semantics must be explicit and typed

## 25. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Director_Functional_Spec.md`

Reason:

- the ecosystem backbone is now strong enough to define the native Mac product shell clearly
- that shell is the next major platform-specific planning surface

End of document.
