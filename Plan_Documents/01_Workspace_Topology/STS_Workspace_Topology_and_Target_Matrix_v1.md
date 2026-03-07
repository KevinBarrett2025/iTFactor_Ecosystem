# STS Workspace Topology and Target Matrix

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document translates the master ecosystem plan into a concrete workspace shape.

It answers:

1. What should exist in the new workspace?
2. Which projects and targets should be created?
3. Which packages should each target depend on?
4. Which containers, app groups, and storage boundaries should exist?
5. What should be shared versus isolated?
6. How should build and test lanes be organized?

This is the planning document that should be used before anyone creates the first real implementation targets.

## 2. Top-Level Decision

Recommendation:

- One new ecosystem workspace
- Multiple Xcode projects
- Multiple native app targets
- One shared local Swift package graph
- One common product naming and signing strategy
- One explicit authority model

This is the correct middle path between two bad options:

- a single giant cross-platform app target
- separate repos with duplicated foundations from day one

## 3. Workspace Strategy

## 3.1 Recommended workspace

Recommended workspace name:

- `iTFactorEcosystem.xcworkspace`

Recommended location once implementation starts:

- outside the current STS GM-P2 worktree
- in its own clean implementation root

Reason:

- the current STS repo is still an active product line and archaeology donor
- the new ecosystem should start clean
- migration should be deliberate, package by package

## 3.2 Recommended workspace composition

The workspace should contain:

- `STSCapture.xcodeproj`
- `STSDirector.xcodeproj`
- `STSUtilities.xcodeproj`
- `STSEcosystemPackages/Package.swift`

Optional later additions:

- `STSSpatial.xcodeproj`
- `STSNetworkServices` only if server-adjacent tooling must live nearby

## 3.3 Why multiple projects instead of one giant project

Multiple projects inside one workspace gives better long-term control over:

- platform-specific signing and entitlements
- target explosion
- App Store record separation
- build graph clarity
- team ownership
- future extraction if needed

## 4. Product and App Record Topology

## 4.1 STS Capture

Platforms:

- iPhone
- iPad

App record recommendation:

- one iOS App Store record

Commercial role:

- actor-facing primary authority app

Why one record:

- same core feature set
- same data model
- same session authority behavior
- same purchase and entitlement center

## 4.2 STS Director

Platform:

- macOS

App record recommendation:

- separate macOS App Store record

Why separate:

- likely different pricing and positioning
- different job-to-be-done
- pro desktop workflow
- likely different release cadence and marketing

## 4.3 STS Watch Remote

Platform:

- watchOS

App record recommendation:

- embedded/paired with STS Capture

## 4.4 SmartFill Utility

Platform:

- iOS

App record recommendation:

- separate utility app record unless later folded into a broader utility bundle strategy

Reason:

- independent onboarding and utility workflow
- share-sheet entry makes sense as a dedicated surface
- SmartFill engine can mature without destabilizing STS Capture

## 4.5 Future visionOS

Platform:

- visionOS

App record recommendation:

- defer until the product role is clear

Do not force this decision now.

## 5. Recommended Filesystem Topology

Once implementation starts, the root should be organized roughly like this:

```text
iT_Factor_Ecosystem/
  Workspace/
    iTFactorEcosystem.xcworkspace
    STSCapture.xcodeproj
    STSDirector.xcodeproj
    STSUtilities.xcodeproj
    STSEcosystemPackages/
      Package.swift
      Sources/
      Tests/
  Docs/
    00_Master_Plan/
    01_Workspace_Topology/
    02_Domain_Model/
    03_Persistence/
    04_Realtime/
    05_Script_and_Teleprompter/
    06_Media_Graph/
    07_SmartFill/
    08_STS_Director_macOS/
    09_STS_Capture_iOS_iPadOS/
    10_Security_and_Trust/
    11_Test_Strategy/
    12_Research/
  Fixtures/
  GoldenMedia/
  Tools/
  CI/
```

## 6. Project-Level Structure

## 6.1 `STSCapture.xcodeproj`

Purpose:

- authority app shell for iPhone and iPad
- watchOS companion

Targets:

- `STSCapture`
- `STSCaptureTests`
- `STSCaptureUITests`
- `STSWatchRemote`
- `STSWatchRemoteTests` if needed later

What belongs here:

- iOS/iPadOS app entry and platform shell
- watchOS app entry and paired remote shell
- iOS/watch-specific entitlements
- minimal platform UI composition

What does not belong here:

- core domain models
- shared persistence schema logic
- shared render engine logic
- shared realtime protocol models

## 6.2 `STSDirector.xcodeproj`

Purpose:

- macOS coach/editor/admin shell

Targets:

- `STSDirector`
- `STSDirectorTests`
- `STSDirectorUITests`

What belongs here:

- macOS app entry
- macOS navigation shell
- editor UI shell
- reader/coach UI shell
- admin/operator panels
- macOS-specific entitlements

What does not belong here:

- shared business/domain logic
- shared media/render contracts
- shared transport contracts

## 6.3 `STSUtilities.xcodeproj`

Purpose:

- focused utility targets with smaller blast radius

Targets:

- `SmartFillUtility`
- `SmartFillShareExtension`
- optional future utility targets

What belongs here:

- utility app entry points
- app-group wiring
- utility-only UX shells

## 7. Target Matrix

| Target | Platform | Role | Authority Level | App Record | Notes |
|---|---|---|---|---|---|
| `STSCapture` | iOS (iPhone + iPad) | Primary authority app | authoritative for live capture sessions | shared iOS record | one target, adaptive UI |
| `STSWatchRemote` | watchOS | paired remote client | none | embedded with Capture | lightweight command/status surface |
| `STSDirector` | macOS | coach/editor/admin workstation | none for live session truth | separate macOS record | native Mac UX |
| `SmartFillUtility` | iOS | standalone SmartFill utility | standalone job authority only | separate utility record | can mature independently |
| `SmartFillShareExtension` | iOS extension | Photos handoff | none | bundled with utility | writes manifest and launches utility |
| `STSSpatial` | visionOS future | spatial rehearsal/editor surface | future scoped | deferred | do not create yet |

## 8. Shared Package Topology

Recommended package list:

| Package | Layer | Owned Concerns | Allowed Platform APIs |
|---|---|---|---|
| `STSDomain` | 0 | core models, IDs, enums, domain errors | Foundation |
| `STSPersistence` | 1 | SQLite schema, migrations, repositories, manifests | Foundation |
| `STSSecurity` | 1 | trust models, key abstractions, attestation contracts | Foundation |
| `STSCloud` | 1 | CloudKit and iCloud adapters | CloudKit, Foundation |
| `STSScriptCore` | 2 | script docs, anchors, alignment models | Foundation |
| `STSRealtime` | 2 | command/snapshot protocol, transport abstraction, reconnect model | Foundation |
| `STSMediaGraph` | 2 | tracks, clips, effects, graph serialization | Foundation, CoreMedia |
| `STSRenderCore` | 2 | preview/export contracts, render orchestration | AVFoundation, CoreMedia, CoreImage |
| `STSSmartFillCore` | 2 | SmartFill engine and contracts | AVFoundation, CoreImage, CoreMedia |
| `STSAudioCore` | 2 | audio bus models, route policies, VO contracts | AVFoundation, AudioToolbox |
| `STSVisionCore` | 2 | framing analysis, segmentation, pose abstractions | Vision, Foundation |
| `STSPlatformAdapters` | 3 | Photos, file, AppKit/UIKit/watch connectivity bridges | UIKit, AppKit, Photos, WatchConnectivity, etc. |
| `STSUIFoundation` | 3 | design tokens and low-level shared UI primitives | SwiftUI, platform UI where needed |

## 9. Package Dependency Law

Use a layered dependency rule.

### Layer 0

- `STSDomain`

May depend on:

- Foundation only

### Layer 1

- `STSPersistence`
- `STSSecurity`
- `STSCloud`

May depend on:

- Layer 0

### Layer 2

- `STSScriptCore`
- `STSRealtime`
- `STSMediaGraph`
- `STSRenderCore`
- `STSSmartFillCore`
- `STSAudioCore`
- `STSVisionCore`

May depend on:

- Layer 0
- Layer 1 where explicitly needed

### Layer 3

- `STSPlatformAdapters`
- `STSUIFoundation`

May depend on:

- Layer 0
- Layer 1
- Layer 2

### Layer 4

- app targets

May depend on:

- any package

App targets may not depend on each other.

Packages may never depend on app target code.

## 10. Target-to-Package Mapping

## 10.1 `STSCapture`

Should depend on:

- `STSDomain`
- `STSPersistence`
- `STSSecurity`
- `STSCloud`
- `STSScriptCore`
- `STSRealtime`
- `STSMediaGraph`
- `STSRenderCore`
- `STSSmartFillCore`
- `STSAudioCore`
- `STSVisionCore`
- `STSPlatformAdapters`
- `STSUIFoundation`

## 10.2 `STSWatchRemote`

Should depend on:

- `STSDomain`
- `STSRealtime`
- `STSSecurity`
- `STSPlatformAdapters`
- `STSUIFoundation`

Should not depend on:

- `STSPersistence`
- `STSRenderCore`
- `STSSmartFillCore`

## 10.3 `STSDirector`

Should depend on:

- `STSDomain`
- `STSPersistence`
- `STSSecurity`
- `STSCloud`
- `STSScriptCore`
- `STSRealtime`
- `STSMediaGraph`
- `STSRenderCore`
- `STSSmartFillCore`
- `STSAudioCore`
- `STSVisionCore`
- `STSPlatformAdapters`
- `STSUIFoundation`

## 10.4 `SmartFillUtility`

Should depend on:

- `STSDomain`
- `STSSecurity`
- `STSMediaGraph`
- `STSRenderCore`
- `STSSmartFillCore`
- `STSPlatformAdapters`
- `STSUIFoundation`

## 11. App Groups, Containers, and Data Boundaries

## 11.1 CloudKit container strategy

Recommended starting point:

- one primary CloudKit container for product/user metadata

Example only:

- `iCloud.com.itfactor.sts`

Do not decide the final identifier until Phase 0 naming freeze.

Use CloudKit for:

- user metadata
- sync metadata
- admin records
- approval records where appropriate
- account-scoped cross-device state

Do not use CloudKit for:

- realtime media transport
- millisecond-grade live command routing

## 11.2 App Group strategy

Recommended app groups:

- `group.com.itfactor.sts.capture.shared`
- `group.com.itfactor.sts.smartfill.shared`

Possible uses:

- SmartFill share-extension inbox
- shared temp handoff manifests
- tightly scoped shared caches where required

Do not overuse app groups.

## 11.3 Local data boundaries

`STSCapture` local storage should own:

- primary project/session/take database
- capture-side caches
- local document references

`STSDirector` local storage should own:

- macOS editing projects
- macOS media cache/proxy storage
- VO/reel working files
- Director-side UI state

Shared cloud identity does not mean shared local database files.

## 12. Signing and Entitlements Strategy

## 12.1 Separate entitlements by role

`STSCapture` likely needs:

- camera
- microphone
- photos
- notifications
- background modes as required
- iCloud/CloudKit
- app groups if used

`STSDirector` likely needs:

- microphone
- file access and security-scoped bookmarks
- iCloud/CloudKit
- hardened runtime/notarization posture

`SmartFillUtility` likely needs:

- photos
- file import
- background processing if justified
- app groups

## 12.2 Do not share entitlements casually

Every target should have the minimum entitlements needed for its job.

## 13. Build Configurations and Environment Strategy

Recommended configurations:

- `Debug`
- `Release`

Recommended environment lanes:

- `LocalDev`
- `InternalQA`
- `Production`

Prefer environment injection through config files and build settings, not hand-edited source constants.

## 14. CI and Build Matrix

The workspace should be built and tested by matrix, not by a single mega job.

### Required CI build lanes

- packages only
- STSCapture build
- STSCapture unit tests
- STSCapture UI tests
- STSWatchRemote build
- STSDirector build
- STSDirector unit tests
- STSDirector UI tests
- SmartFillUtility build

### Required validation categories

- package contract tests
- persistence tests
- realtime serialization tests
- render golden tests
- target shell smoke tests
- device-specific capture validation
- macOS editor/export validation

## 15. Migration Rules from the Existing STS Repo

The existing STS repo should be treated as:

- archaeology donor
- behavior reference
- source of reusable logic

It should not be treated as:

- the permanent structure of the new ecosystem

### Extraction law

When implementation begins:

- extract or re-author packages intentionally
- preserve behavioral evidence where needed
- avoid copy-pasting entire app screens into the new workspace

### Adapter law

If legacy code must be reused temporarily:

- place it behind adapters
- define the clean contract first
- isolate the bridge so it can be removed later

## 16. What Gets Shared and What Does Not

### Share

- domain models
- persistence contracts
- security models
- script model
- realtime protocol
- media graph
- render/export contracts
- SmartFill engine
- AI service abstractions
- design tokens

### Do not share

- main app navigation
- major screen flows
- platform-specific input surfaces
- pro editor chrome
- desktop windowing policy

## 17. Anti-Patterns to Reject

Reject these early:

1. "Let the Mac just use the iPad UI for now."
2. "Let watchOS read the same heavy package graph as the full app."
3. "We can use CloudKit for live control at first."
4. "We can just copy the old SmartFill code and clean it later."
5. "One target is simpler."
6. "We can decide package boundaries once the code exists."

## 18. First Implementation Skeleton

When actual implementation begins, the first skeleton should contain:

- workspace shell
- empty app targets
- empty package graph
- one minimal window/view per app shell
- buildable tests
- placeholder config files
- placeholder entitlements
- placeholder app icons/names

The first skeleton should not contain:

- imported legacy feature screens
- provisional business logic
- rushed network code

## 19. Open Decisions Still To Freeze

For repo-local Phase 1 scaffolding, these items are now frozen by the canonical
planning set:

- workspace and target names
- initial package product names, including `STSCloud`
- placeholder bundle ID strings from
  `STS_Bundle_IDs_Signing_and_App_Record_Matrix_v1.md`

The remaining open items that still need later planning or a future dedicated
lane are:

1. final App Store display naming and commercial posture details
2. external Apple Developer and App Store Connect record-creation timing
3. final CloudKit container provisioning and capability enablement
4. Sign in with Apple grouping and associated-domain rollout
5. exact realtime backend/signaling vendor or custom service strategy
6. exact VO audio-plugin and post pipeline strategy
7. exact visionOS product role
8. exact social graph/service topology

## 20. Recommended Next Planning Document

Create next:

- `04_Realtime/STS_Realtime_Session_Protocol_Spec.md`

Reason:

- the realtime authority model is the hardest product-defining seam after workspace topology
- it influences pairing, trust, Mac reader behavior, iPad authority UX, and backend planning

End of document.
