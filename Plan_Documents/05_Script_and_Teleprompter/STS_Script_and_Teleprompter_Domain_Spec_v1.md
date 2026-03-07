# STS Script and Teleprompter Domain Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the shared script and teleprompter domain for the STS ecosystem.

It is the contract for:

- script data modeling
- teleprompter rendering truth
- actor/reader role tagging
- anchor and tracking semantics
- highlight behavior
- authority and remote control interaction
- migration from the current STS slate-prompt model

This is a domain spec, not a screen spec.

## 2. Problem Statement

Current STS teleprompter behavior is rooted in session-scoped text fields and slate-prompt logic.

That is too narrow for the product direction because the future system must support:

- live actor teleprompter on iPhone and iPad
- remote reader/coach operation from macOS
- role-aware script emphasis
- smart anchor progression
- manual override and confidence-aware fallback
- structured documents that can survive across capture, rehearsal, and edit contexts

The core problem is not "how should the teleprompter scroll."
The problem is "what is a script in STS, and who owns its live truth."

## 3. Core Decision

Recommendation:

- Replace the current session-text-only model with a first-class shared script document model in `STSScriptCore`.
- Keep the authority device as the owner of live tracking and anchor mutation during live sessions.
- Treat teleprompter rendering as a view of script state, not the script state itself.

## 4. Domain Goals

The script domain must support:

1. stable script identity
2. structured segments with role tags
3. role-aware highlighting
4. anchor-based progression
5. automatic tracking when available
6. manual fallback without loss of position
7. cross-device rendering without dual-write truth
8. persistence independent of any single view
9. migration from legacy slate prompt fields

## 5. Non-Goals for v1

The v1 script domain does not need to fully solve:

- collaborative live co-editing of script text
- cloud-first canonical script editing
- arbitrary screenplay formatting parity
- multilingual tracking out of the gate
- AI-authored script mutation without review

## 6. Design Laws

## Law 1: Script truth is not a scroll offset

The system should never use raw UI offset as the authoritative state.

The authoritative progression model must be:

- script ID
- segment ID
- anchor ID
- tracking mode
- optional confidence and manual override context

## Law 2: One canonical script, many renderings

The same script should render differently by platform and role, but remain one document.

Examples:

- actor emphasis on iPhone/iPad
- reader emphasis on macOS
- neutral review mode in edit contexts

## Law 3: Authority owns live mutation

During `LiveCoachingSession`:

- iPhone/iPad authority owns anchor mutation and tracking truth
- macOS may request movement or override
- authority applies and republishes resulting state

## Law 4: Tracking is optional, not foundational

The script system must remain correct if:

- speech recognition is unavailable
- confidence is too low
- permissions are denied
- the user chooses manual control only

## Law 5: Script documents outlive capture sessions

A script should not be defined only by a single live recording session.

The domain must support reuse across:

- capture
- rehearsal
- coaching
- edit/review
- future collaboration

## 7. Domain Overview

Recommended high-level shape:

```text
ScriptDocument
  contains ordered ScriptSections
  contains ordered ScriptSegments
  contains ScriptRoles
  contains Anchors
  contains Metadata

TeleprompterState
  references ScriptDocument
  references current Anchor
  references tracking mode
  references highlight preferences
  references rendering preferences

TrackingEngine
  consumes speech provider output
  evaluates anchor progression
  outputs TrackingState updates
```

## 8. Core Domain Types

## 8.1 `ScriptDocument`

Canonical script container.

Required fields:

- `scriptID`
- `version`
- `title`
- `sourceType`
- `languageCode`
- `roles`
- `sections`
- `segments`
- `anchors`
- `metadata`

## 8.2 `ScriptRole`

Represents the role context for a segment.

Examples:

- `actor`
- `reader`
- `direction`
- `stageNote`
- `sceneHeading`
- `custom(name)`

Required fields:

- `roleID`
- `displayName`
- `roleType`
- `sortOrder`

## 8.3 `ScriptSection`

Optional higher-order grouping.

Examples:

- scene
- beat
- page grouping
- coach note grouping

Required fields:

- `sectionID`
- `title`
- `startSegmentID`
- `endSegmentID`

## 8.4 `ScriptSegment`

The fundamental line unit for rendering, highlighting, and tracking.

Required fields:

- `segmentID`
- `sectionID`
- `roleID`
- `ordinal`
- `canonicalText`
- `normalizedText`
- `tokens`
- `cueMetadata`

## 8.5 `ScriptAnchor`

The progression and navigation unit.

Anchors are how the system remembers "where we are."

Required fields:

- `anchorID`
- `segmentID`
- `tokenRange`
- `anchorKind`
- `ordinal`

Anchor kinds may include:

- `segmentStart`
- `segmentMidpoint`
- `segmentEnd`
- `manualBookmark`
- `cuePoint`

## 8.6 `HighlightPreferences`

Defines how the script is emphasized for a given surface.

Required fields:

- `preferredRoleFocus`
- `highlightMode`
- `contrastStyle`
- `showReaderLines`
- `showDirectionLines`

## 8.7 `TeleprompterPreferences`

Rendering preferences, not truth state.

Required fields:

- `fontSize`
- `lineHeight`
- `backgroundOpacity`
- `speedBias`
- `windowHeightFraction`
- `textAlignment`
- `themeStyle`

## 8.8 `TrackingState`

The live interpretation of script progression.

Required fields:

- `mode`
- `currentAnchorID`
- `currentSegmentID`
- `confidence`
- `isManualOverrideActive`
- `lastUpdateSource`

Tracking modes:

- `manual`
- `holding`
- `advancing`
- `lost`
- `paused`

## 8.9 `SpeechTrackingProvider`

Provider abstraction for speech input.

It must expose:

- availability
- partial results
- timestamps
- confidence
- error states

## 8.10 `ManualOverrideReason`

Reasons matter for auditability and UX.

Examples:

- `remoteJump`
- `localJump`
- `confidenceDrop`
- `trackingDisabled`
- `userPaused`

## 9. Identity and Persistence Rules

## 9.1 Script identity

Every script needs a stable `scriptID`.

That `scriptID` must survive:

- app relaunch
- remote attach
- session reconnect
- layout changes

## 9.2 Versioning

Scripts must be versioned.

At minimum:

- document version integer
- updated timestamp
- optional content hash

## 9.3 Persistence model

Script data should persist independently of live teleprompter scroll state.

Store separately:

- script document
- teleprompter rendering preferences
- live or last-known anchor state
- session-specific overrides

## 9.4 Session relationship

`ProjectSession` should reference a script by identity.

It should not own the entire script as raw text forever.

Preferred future shape:

- `session.scriptRef`
- `session.scriptMode`
- `session.scriptOverridePolicy`

## 10. Legacy STS Migration Strategy

## 10.1 What exists today

Current STS uses session-scoped slate-prompt fields and custom override behavior.

That existing system should be treated as:

- legacy source input
- migration adapter input
- compatibility surface

It should not remain the long-term canonical model.

## 10.2 Migration law

Do not break the current STS capture flow while migrating.

Instead:

1. define the new `ScriptDocument` model
2. create legacy adapters
3. map current slate prompt into the new model
4. gradually move UI surfaces to the new truth

## 10.3 Legacy adapter concept

Example adapter:

```swift
struct LegacySlatePromptAdapter {
    func makeScriptDocument(
        autoPrompt: String,
        customPrompt: String?,
        mode: LegacyPromptMode
    ) -> ScriptDocument
}
```

This allows today’s prompt fields to populate tomorrow’s script model without immediate UI disruption.

## 10.4 Migration stages

### Stage S1

- new script model exists
- legacy prompt fields still drive most UI

### Stage S2

- teleprompter reads from `ScriptDocument`
- legacy prompt editor writes through adapter

### Stage S3

- live tracking, anchors, and remote control all use script model

### Stage S4

- legacy fields become compatibility-only

## 11. Rendering Surface Rules

## 11.1 iPhone actor surface

Default behavior:

- emphasize actor lines
- keep reader lines visible but subordinate
- minimize distraction
- allow rapid manual control fallback

## 11.2 iPad authority surface

Default behavior:

- same script truth as iPhone
- more visible side controls
- richer document docking
- optional wider reader cues

## 11.3 macOS reader/coach surface

Default behavior:

- emphasize reader lines
- show actor context clearly
- allow quick jump and hold controls
- expose richer document and note context

## 11.4 Watch surface

Scope:

- no full script rendering requirement in v1
- only lightweight command/status integration if needed later

## 12. Highlighting Model

## 12.1 Highlight modes

Required modes:

- `off`
- `actorFocus`
- `readerFocus`
- `balanced`

## 12.2 Role emphasis rules

Role emphasis is a rendering decision, not a document mutation.

The same segment should not be rewritten to appear emphasized.

## 12.3 Accessibility

Highlighting must remain legible with:

- large text
- reduced transparency
- high contrast preferences

## 13. Tracking and Alignment Model

## 13.1 Tracking engine role

The alignment engine should:

- consume partial transcript hypotheses
- compare them against nearby anchors
- move only when confidence supports movement
- avoid false jumps from improvised speech or reader audio bleed

## 13.2 Tracking window

Tracking should use a bounded look-ahead window from the current anchor.

The engine should not search the entire script on every partial result.

## 13.3 Hysteresis

The engine should require consistency across multiple partials before advancing on borderline cases.

## 13.4 Low confidence behavior

If confidence drops:

- hold current anchor
- do not silently jump
- surface state as `holding` or `lost`
- allow manual recovery

## 13.5 Remote playback contamination rule

Reader audio and playback audio must not advance actor tracking.

This is a hard rule.

## 14. Command and Snapshot Integration

The script domain must work cleanly with the realtime protocol.

## 14.1 Remote command interaction

Remote clients may request:

- jump to anchor
- pause tracking
- resume tracking
- adjust speed bias
- change highlight mode
- change script view

Remote clients may not:

- directly replace script truth
- directly mutate anchor state without authority acceptance

## 14.2 Snapshot fields required

The realtime snapshot should include script-relevant fields:

- `scriptID`
- `scriptVersion`
- `currentAnchorID`
- `currentSegmentID`
- `trackingMode`
- `trackingConfidence`
- `highlightMode`
- `selectedDocumentRef`

## 15. Import and Source Types

The script system should be able to ingest multiple source types over time.

Initial source types:

- legacy slate prompt text
- plain text import
- pasted text
- future parsed PDF/script imports

Deferred sources:

- screenplay-native format parsing
- cloud-shared script documents

## 16. Document and Script Relationship

Scripts and side documents should not be the same thing.

Recommended distinction:

- script document drives line progression
- side/breakdown/notes documents provide reference context

The system may link them, but should not merge their truth models.

## 17. Editing Rules

## 17.1 Who can edit script text

V1 recommendation:

- authority device or explicit local editing surfaces only

Mac remote coach in live session should not quietly rewrite script truth.

## 17.2 Unsaved or draft behavior

Draft edits should be explicit and versioned.

Do not let hidden autosave silently destroy the previous script version during critical live sessions.

## 17.3 Live-session safety

Editing text during active recording should be either:

- blocked
- constrained
- or clearly separated into a safe path

## 18. AI and Intelligence Integration

AI should support the script system, not own it.

Good uses:

- summarize a script
- generate rehearsal notes
- suggest segment tags
- derive cue metadata suggestions
- improve search

Not good as silent authority:

- auto-rewriting canonical live script text
- auto-jumping anchors without confidence guardrails

## 19. Localization and Language Roadmap

V1 default:

- English-first

Why:

- the tracking engine and quality thresholds are easier to validate
- the current product direction already assumes English-first live speech tracking

Future:

- script `languageCode`
- per-language tokenization rules
- provider-dependent tracking capabilities

## 20. Security and Privacy Rules

Scripts may contain sensitive audition content.

Rules:

- store locally first
- sync intentionally
- audit remote access
- keep session sharing scoped

No remote participant should receive more script/document scope than the session requires.

## 21. Testing Matrix

### Domain tests

- stable IDs
- versioning
- role-tag persistence
- anchor ordering

### Rendering-policy tests

- actor focus rules
- reader focus rules
- highlight off mode

### Tracking tests

- correct advancement
- hold on low confidence
- lost state behavior
- manual jump and resume

### Realtime integration tests

- remote jump request
- authority apply and snapshot reflect
- remote cannot force state without ack

### Migration tests

- legacy slate prompt converts into valid `ScriptDocument`
- old prompt mode maps cleanly
- existing session behavior is preserved during migration

## 22. Rollout Phases

## Phase T0. Domain contract

Deliverables:

- types
- serialization
- migration adapter concept

## Phase T1. Legacy adapter integration

Deliverables:

- current STS prompt flows mapped into `ScriptDocument`

## Phase T2. Teleprompter render migration

Deliverables:

- iPhone/iPad teleprompter renders from new truth model

## Phase T3. Tracking engine integration

Deliverables:

- speech provider abstraction
- alignment engine
- confidence-aware state

## Phase T4. Realtime binding

Deliverables:

- Mac remote command and snapshot compatibility

## Phase T5. Editing and richer import

Deliverables:

- stronger script editing surfaces
- richer ingest sources

## 23. Open Decisions To Resolve Later

Still open:

1. final storage representation for script docs in SQLite
2. exact cue metadata taxonomy
3. exact screenplay/PDF import parser strategy
4. exact edit permissions during active live sessions
5. exact cross-device draft reconciliation behavior

## 24. Final Recommendation

Lock these decisions now:

1. build `STSScriptCore` as a first-class shared package
2. use script documents, not scroll offset, as truth
3. separate script truth from teleprompter rendering preferences
4. separate script truth from side-document truth
5. keep authority device as owner of live tracking mutations
6. make tracking optional and confidence-aware
7. migrate current slate-prompt behavior through adapters, not rewrites

## 25. Sources Consulted

Primary sources used for this planning recommendation:

- Apple Speech framework documentation
- Apple machine-learning powered APIs overview
- Apple Intelligence resources and update guidance

Representative links:

- https://developer.apple.com/documentation/speech
- https://developer.apple.com/machine-learning/api/
- https://developer.apple.com/apple-intelligence/resources/
- https://developer.apple.com/apple-intelligence/whats-new/

## 26. Recommended Next Planning Document

Create next:

- `06_Media_Graph/STS_Media_Graph_and_Render_Contract.md`

Reason:

- script truth and realtime truth are now defined enough to support the shared media graph
- SmartFill, PiP, editing, preview, and export all depend on this next contract

End of document.
