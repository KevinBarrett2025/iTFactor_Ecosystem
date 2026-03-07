# STS SmartFill Utility Functional Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the standalone SmartFill utility app as an implementation-ready product surface for proving the canonical SmartFill engine before full reintegration into the broader STS ecosystem.

It answers:

1. What the SmartFill Utility app is
2. Who it serves first
3. What the first release must do
4. What package boundaries and contracts it depends on
5. What workflows it must validate for the ecosystem
6. What is intentionally excluded from the first release

This is the product specification that sits on top of:

- `STS_SmartFill_Canonical_Extraction_Plan_v1.md`
- `STS_Media_Graph_and_Render_Contract_v1.md`
- `STS_Workspace_Topology_and_Target_Matrix_v1.md`
- `STS_Master_Test_and_Validation_Strategy_v1.md`

## 2. Product Role in the Ecosystem

The SmartFill Utility exists to do two jobs at once:

1. ship a useful standalone product surface for SmartFill workflows
2. de-risk the canonical SmartFill engine before it becomes a shared dependency of STSCapture and STSDirector

This utility is not a side experiment.
It is the proving ground for:

- canonical SmartFill input validation
- deterministic preview and export
- shared render contracts
- persistence and save semantics
- style preset architecture
- diagnostics and failure handling
- future graph integration discipline

If the utility is vague or overbuilt, it will fail its purpose.
If it is precise and disciplined, it will let the later puzzle pieces fit quickly.

## 3. Core Product Definition

Recommendation:

- Build SmartFill Utility as an iPhone-first utility app with iPad support in the same target
- Use it to exercise `STSSmartFillCore` end to end
- Keep the UI simple, fast, and operationally transparent
- Make preview and export behavior identical in contract
- Treat every successful utility workflow as future reusable ecosystem evidence

The utility is not the final editor.
It is the narrowest useful product that validates the hardest SmartFill foundation decisions.

## 4. Product Goals

The first product version must:

1. import a source portrait video
2. generate a deterministic SmartFill preview
3. let the user choose or adjust a style
4. let the user choose the background source mode allowed in v1
5. export a final SmartFill render
6. save or share the result safely
7. persist enough job state for interrupted recovery
8. emit diagnostics that are useful for development and future support

The first product version should also:

- feel trustworthy rather than flashy
- show progress honestly
- preserve user media ownership
- prove the render contract under realistic device conditions

## 5. Non-Goals for v1

The first SmartFill Utility release does not need to provide:

- a general timeline editor
- multilayer compositing beyond SmartFill scope
- cloud rendering
- collaborative sessions
- account-based cross-device job syncing
- advanced AI background generation
- remote coaching features
- voice-over workflows
- social graph or entertainment network features

Those belong elsewhere in the ecosystem.

## 6. Target Users

Primary early users:

- actors preparing quick self-tape derived assets
- coaches or managers who need a fast background polish pass
- internal QA and product validation users proving the engine

Secondary future users:

- creators using SmartFill Utility as a quick conversion tool separate from a full STS session
- users who want a faster, narrower product than full STSCapture

## 7. Platform Scope

## 7.1 Release posture

Recommendation:

- one iOS/iPadOS app target
- iPhone-first UX
- iPad gets layout expansion, not a separate product definition

Why:

- the shared engine is the real asset
- iPad is useful for review and style tuning
- keeping one utility target reduces product noise while still exercising device adaptation

## 7.2 Deferred platform posture

Not in the initial utility release:

- macOS target
- watchOS target
- visionOS target

Mac support should come later only if the utility grows into a desktop batch or review tool, which is not required to prove the engine.

## 8. Product Principles

## Principle 1: One job, one truth

At any moment the user should be able to tell:

- what video is the source
- what SmartFill configuration is active
- what preview represents
- what output will be exported

## Principle 2: Preview and export must match

If preview implies one output and export produces another, the utility is not ready.

## Principle 3: User trust beats hidden magic

SmartFill can be intelligent, but the app should not feel mysterious.
Users must understand:

- what was selected
- what can be tuned
- what is processing
- what failed

## Principle 4: Operational transparency

Jobs, progress, cancellations, storage, and save outcomes must be explicit.

## Principle 5: Tight scope

The utility wins by being narrow, robust, and reusable.

## 9. Product Surface Overview

The app should be organized around five primary surfaces:

1. Intake
2. Preparation
3. Preview and Tuning
4. Export
5. Library and Job History

## 10. Functional Surface Details

## 10.1 Intake

The user can start from:

- photo library video selection
- Files import
- share sheet handoff from another app
- future deep link or app-group handoff from STSCapture

The intake surface must:

- validate source asset eligibility before deeper navigation
- extract quick source metadata
- reject unsupported assets early and clearly

Required intake validation:

- supported duration range
- supported codecs or transcodable assets
- supported orientation classes
- local accessibility of the file
- storage headroom estimate for preview/export workflow

If the source fails validation, the app must return a human-readable reason with a developer-diagnostic code.

## 10.2 Preparation

Preparation converts an imported source into a canonical SmartFill job request.

Preparation tasks:

- normalize asset references
- gather source metadata
- detect portrait framing posture
- load default style preset
- determine allowed background source options
- create the initial `SmartFillJobRequest`

Preparation must be fast enough that the user sees either:

- a ready preview state
- or an honest preparation spinner with explicit progress state

## 10.3 Preview and Tuning

This is the primary product surface.

The preview/tuning screen should include:

- source preview pane
- SmartFill result preview pane or single adaptive preview surface
- style preset selector
- lightweight manual controls
- output summary
- reset to preset action
- export action

v1 tuning controls should be intentionally limited.

Recommended controls:

- preset picker
- blur amount
- brightness
- contrast
- saturation
- vignette
- grain

Optional if low risk:

- shadow lift
- highlight rolloff

Do not add a large matrix of micro-sliders in v1.
The utility should prove determinism and quality, not become a color lab.

## 10.4 Export

The export surface must let the user:

- confirm output profile
- start export
- observe export progress
- cancel export
- save to Photos
- save to Files
- share the result

The export flow must display:

- estimated output format
- resolution
- frame rate policy
- audio treatment
- save destination

The app must clearly distinguish:

- preview generation
- final export rendering
- saving/sharing completion

## 10.5 Library and Job History

The utility should include a lightweight local history surface.

Purpose:

- recover interrupted work
- revisit recent outputs
- inspect failed jobs
- simplify QA and diagnostics

History is local-first.
Cloud syncing is deferred.

Each history item should show:

- source thumbnail
- job status
- last style preset
- created date
- export outcome

## 11. User Flows

## 11.1 Primary happy path

1. User launches app
2. User selects portrait video
3. App validates and prepares the job
4. User sees SmartFill preview with default preset
5. User changes preset or adjusts limited controls
6. User taps export
7. App renders final output
8. User saves or shares result
9. Job appears in history

## 11.2 Recovery path

1. User imported a source earlier but export was interrupted
2. App relaunches
3. History shows the interrupted job
4. User reopens job
5. App either resumes from safe checkpoint or reconstructs from canonical request state
6. User exports successfully

## 11.3 Failure path

1. User imports asset
2. Preparation or render fails
3. App presents human-readable failure
4. App preserves diagnostic metadata and safe retry action
5. User can retry, remove the job, or export with a different preset if supported

## 12. Information Architecture

Recommended navigation model:

- Launch / Home
- Import
- Preview and Tuning
- Export Sheet
- History
- Settings

The app should not have a deeply nested tab structure.
Keep navigation task-oriented.

## 13. UX and Interaction Requirements

## 13.1 Home

Home should immediately answer:

- what the app does
- how to start
- what recent jobs exist

Required controls:

- Import from Photos
- Import from Files
- Resume Recent Job
- Open History

## 13.2 Preview screen

Required behaviors:

- responsive scrubbing
- before/after comparison mode if cheap enough
- explicit active preset indication
- non-destructive adjustments
- safe state preservation on backgrounding

Recommended comparison modes:

- split compare
- toggle compare

Do not require both if one adds complexity.

## 13.3 Export state

Export must be modal in intent but not confusing.
The user should understand whether cancellation is safe and what stage the job is currently in.

## 13.4 Error state

Every error should offer:

- plain-language summary
- retry when valid
- dismiss/remove when valid
- diagnostic identifier for support or internal QA

## 14. Accessibility Requirements

The utility should be usable by a broad range of users from the first release.

Required:

- VoiceOver labels for all controls
- Dynamic Type support where practical
- sufficient contrast
- reduced motion safe behavior
- large tap targets
- progress announcements for long operations

Preview-intensive surfaces may have reasonable limits, but core controls and state should remain accessible.

## 15. Domain and Data Model Requirements

The SmartFill Utility should rely on the canonical engine contracts rather than invent product-local variants.

Primary domain objects:

- `SmartFillJobRequest`
- `SmartFillBackgroundSource`
- `SmartFillStyle`
- `SmartFillOutputSpec`
- `SmartFillEvent`
- `SmartFillResult`
- `SmartFillError`

Utility-local supporting models:

- `UtilityJobRecord`
- `UtilityImportSource`
- `UtilitySaveDestination`
- `UtilityPresetCollection`
- `UtilityDiagnosticRecord`

## 15.1 `UtilityJobRecord`

Purpose:

- local persistence shell around canonical SmartFill job state

Required fields:

- `jobID`
- `sourceAssetRef`
- `createdAt`
- `updatedAt`
- `status`
- `requestSnapshot`
- `lastPreviewArtifactRef`
- `lastExportArtifactRef`
- `lastErrorCode`
- `lastErrorSummary`
- `diagnosticsRef`

## 15.2 `UtilityPresetCollection`

This app should ship with a curated preset family.

Recommended initial preset groups:

- Neutral
- Studio Clean
- Warm Lift
- Cool Contrast
- Soft Depth
- Dramatic Separation

Each preset must map to canonical `SmartFillStyle` values.

## 16. Background Source Policy

Recommendation for v1:

- support auto preset backgrounds
- support curated static image backgrounds
- defer custom video background until v1.1 or later unless it is already low risk in the engine

Why:

- custom video backgrounds expand complexity materially
- they complicate performance and determinism
- they are not required to prove core SmartFill value

If custom image backgrounds are supported in v1, they should be tightly validated.

## 17. Render and Preview Contract Requirements

The utility is the first proving surface for the canonical SmartFill engine.

Therefore:

- preview requests must use the same effect model as export requests
- differences can only come from explicit output intent policies
- any approximation used for preview must be documented and measurable

Required render intents:

- `interactivePreview`
- `highQualityPreview`
- `finalExport`

Required proof:

- preview parameter state serializes exactly into export parameter state

## 18. Persistence Requirements

Persistence must be boring and reliable.

Recommendation:

- store job metadata locally in SQLite or SwiftData-backed records only if it cleanly wraps canonical job state
- store large artifacts in app-managed file storage
- maintain explicit cleanup rules

Persistence must support:

- app termination recovery
- storage pressure cleanup
- orphan artifact reconciliation
- deterministic rehydration of unfinished jobs

## 19. Photos, Files, and Sharing

The utility must treat media ownership carefully.

Rules:

- imported sources remain user-owned
- exported outputs are written only after explicit user intent
- Photos save must confirm success or failure
- Files export must use safe document semantics
- share sheet handoff must not silently delete source or output

Recommended save destinations:

- Save to Photos
- Save to Files
- Share

## 20. Backgrounding and Recovery

Required behaviors:

- preserve active adjustment state on background
- safely suspend non-export work
- continue export only within supported background task policies
- on relaunch, reconstruct the last known safe state

The app must not pretend a job finished if only the render phase completed but the save phase failed.

## 21. Performance Requirements

The utility should define minimum acceptable operational thresholds even before benchmarks are finalized.

Initial product requirements:

- import validation should feel near-immediate for common local assets
- first preview should appear fast enough to feel interactive on supported flagship devices
- slider or preset changes should refresh predictably without apparent state corruption
- export progress must update continuously for long jobs
- memory pressure must not corrupt the active job state

The exact thresholds should be refined into device-tier benchmarks later, but the app should already distinguish:

- performance target
- warning threshold
- release blocker threshold

## 22. Diagnostics and Supportability

This utility is also an engine validation product, so diagnostics are a first-class requirement.

Required diagnostics:

- job lifecycle timestamps
- source asset metadata summary
- active style/preset snapshot
- render intent used
- failure stage
- structured engine error code
- save destination outcome

Diagnostics should be exportable in an internal support mode later, but that mode is not required in v1 UI.

## 23. Settings and Controls

Keep settings narrow.

Recommended settings:

- default export profile
- default save destination
- keep recent jobs duration
- analytics or diagnostics opt-in policy if applicable
- storage cleanup controls

Do not hide core job behavior behind settings.

## 24. Security and Privacy

The utility should be privacy-forward by default.

Requirements:

- local-first processing
- no forced account requirement
- minimal analytics
- explicit permission requests only when needed
- no silent media upload

If future account features are added, they should remain optional for the core utility workflow.

## 25. Package Dependencies

Recommended package graph for this product:

- `STSSmartFillCore`
- `STSRenderCore`
- `STSMediaGraph`
- `STSFoundation`
- `STSStorage`
- `STSDiagnostics`
- `STSPlatformAdapters`

The app shell should own:

- import UI
- tuning UI
- history UI
- settings UI
- save/share flows

The shell should not own:

- render math
- SmartFill effect semantics
- export state machine rules

## 26. Architecture Boundaries

## App shell owns

- navigation
- permissions prompts
- surface composition
- user intent dispatch
- local presentation state

## Shared engine owns

- canonical request validation
- SmartFill effect execution
- render lifecycle
- progress events
- job result semantics

## Platform adapters own

- Photos bridges
- Files bridges
- background task bridges
- file security-scoped access where needed

## 27. Analytics and Telemetry

If analytics are included, they should focus on operational product quality rather than user surveillance.

Useful events:

- import started
- import failed
- preview ready time bucket
- export started
- export failed by stage
- export completed
- save destination used
- crash or termination during job

Do not track sensitive media contents.

## 28. QA Requirements

The utility must become the first repeatable SmartFill validation surface.

Test scope should include:

- import matrix coverage
- preset determinism
- preview/export parity
- interruption recovery
- storage cleanup
- background/foreground transitions
- save destination success/failure
- unsupported asset behavior

Golden-media coverage should include:

- different skin tones
- wardrobe detail
- varied lighting
- motion-heavy source clips
- noisy backgrounds
- multiple portrait framing distances

## 29. Release Readiness Criteria

Do not ship v1 unless all of the following are true:

1. SmartFill preview and export use one canonical contract
2. import validation is stable across the approved media matrix
3. interrupted jobs can be resumed or safely reconstructed
4. save/share semantics are trustworthy
5. diagnostics are sufficient to debug field failures
6. app state survives background and relaunch without corruption

## 30. Phased Delivery Recommendation

## Phase U0: Specification and package skeleton

Deliver:

- final utility functional spec
- package/API stubs
- preset definition schema
- job record schema

## Phase U1: Engine proof without production shell polish

Deliver:

- import
- default preview
- preset switching
- export to app-local storage
- diagnostics logging

## Phase U2: Product shell hardening

Deliver:

- history
- save to Photos
- save to Files
- share sheet
- interruption recovery
- storage cleanup rules

## Phase U3: Quality and parity hardening

Deliver:

- benchmark pass
- golden media validation
- error handling pass
- accessibility pass
- release-readiness evidence set

## Phase U4: Ecosystem handoff enablement

Deliver:

- app-group or import contract for STSCapture handoff
- stable request schema for future STS integration
- shared preset contract
- release note on what is now safe to reuse elsewhere

## 31. Future Expansion Paths

Possible later additions:

- custom video background
- batch processing
- Mac companion utility surface
- shared preset marketplace or pack system
- STSCapture direct handoff import
- STSDirector quick polish ingest
- advanced AI-assisted style recommendations

These are explicitly later.
The utility should earn them by first proving the core.

## 32. Recommended Decisions to Lock Now

1. The utility is one iOS/iPadOS target, not separate products.
2. v1 keeps the tuning surface intentionally narrow.
3. preview and export must share one contract.
4. job history is local-first.
5. diagnostics are mandatory.
6. custom video backgrounds are deferred unless engine maturity makes them nearly free.
7. the utility is a proving ground for reuse, not a dumping ground for experiments.

## 33. Final Recommendation

Build the SmartFill Utility first as the narrowest serious product that proves the hardest SmartFill engineering truths.

If the utility is disciplined:

- SmartFill becomes reusable
- STSCapture integration becomes lower risk
- STSDirector integration becomes tractable
- testing becomes more deterministic
- future ecosystem assembly becomes faster

That is the right use of time.

End of document.
