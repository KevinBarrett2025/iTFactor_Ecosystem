# STS Script Versioning and Remote Request Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how script documents should be versioned across the STS ecosystem and how remote script-related requests must target that versioned truth during live sessions.

It answers:

1. How a script document should identify versions and revisions
2. Which script state is bound to a live session
3. When a live session may switch script versions
4. How remote coach or reader requests must target script truth safely
5. How the system should handle stale versions, missing anchors, and incompatible requests
6. How future editing and collaboration can grow without breaking live-session determinism

This is a product and systems-boundary spec.
It is not a text-editor implementation file.

## 2. Core Decision

Recommendation:

- Treat every script as a stable document family with explicit immutable versions.
- Bind each live session to one active script version at a time, owned by the authority device.
- Require all remote script requests to target the currently bound version and known anchor context, not just a script ID or vague line position.
- Disallow arbitrary script-content mutation during active recording.
- Resolve version mismatch through explicit rebind, rejection, or safe fallback, never hidden interpretation.

This is the correct Apple-grade foundation:

- live reading stays deterministic
- coach and actor stay aligned
- version drift is visible instead of spooky
- future collaboration can layer on top without breaking live truth

## 3. Why This Matters

Without explicit versioning and request targeting, the live script system will drift into predictable failure modes:

- a coach requests an anchor that only exists in an older revision
- the actor sees a different script ordering than the Mac thinks is active
- line edits during rehearsal bleed into recording unexpectedly
- reconnect restores a script ID but not the actual version in use
- a remote request appears valid but targets the wrong anchor map

The right model is:

- one script family
- explicit immutable versions
- one live-bound version
- explicit rebinding rules
- request envelopes that carry version context

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Script_and_Teleprompter_Domain_Spec_v1.md`
- `STS_Live_Script_Follow_and_Anchor_Behavior_v1.md`
- `STS_Realtime_Session_Protocol_Spec_v1.md`
- `STS_Command_Ack_and_Stale_Command_Policy_v1.md`
- `STS_Script_and_Doc_Presentation_Spec_v1.md`

It turns script identity and live follow into a safe request model:

- which revision is live
- which anchors are valid
- which requests may be honored
- when rebinding is safe

## 5. Product Laws

## Law 1: Script family and script version are different things

`scriptID` identifies the enduring document family.
`scriptVersionID` identifies one immutable revision within that family.

## Law 2: Live sessions bind to one version at a time

At any moment, a live capture session should have one active bound `scriptVersionID`.

## Law 3: Versioned truth outranks local text assumptions

Remote clients must not assume that because they know a script family they know the live revision.

## Law 4: Recording locks text mutation

During active recording, live script text and anchor structure should not mutate.

## Law 5: Remote script requests must be version-aware

Anchor jumps, follow changes, and related requests must include version context or be rejected as unsafe.

## Law 6: Rebind is explicit

Switching a session to a different script version is a real session event, not a silent text refresh.

## Law 7: Follow and versioning are separate concerns

Changing follow state is not the same as changing script revision.

## Law 8: Future collaboration cannot break live determinism

Even if STS later supports broader script editing or suggestions, live authority still needs a clear bound version and explicit rebind rules.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Script family

The enduring logical script identity represented by `scriptID`.

## 6.2 Script version

An immutable revision of a script family represented by `scriptVersionID`.

## 6.3 Version lineage

The parent or ancestry relationship connecting versions within the same script family.

## 6.4 Live binding

The authority-owned association between a session and one active script version.

## 6.5 Rebind

The explicit act of changing the live session from one bound script version to another.

## 6.6 Request target context

The version and anchor information a remote request must reference to be evaluated safely.

## 6.7 Compatible request

A request whose targeted script version and anchor references are valid relative to current session truth.

## 6.8 Stale script request

A request whose script version or anchor assumptions no longer match the live binding.

## 7. Script Version Model

Each `ScriptDocument` should have a family identity and immutable versions.

Recommended family fields:

- `scriptID`
- `currentVersionID` outside live session truth
- `documentTitle`
- `sourceType`
- `languageCode`

Recommended version fields:

- `scriptVersionID`
- `scriptID`
- `versionOrdinal`
- `parentVersionID`
- `contentHash`
- `anchorMapHash`
- `createdAt`
- `createdBy`
- `changeSummary`
- `changeType`

Important rule:

- changing text, segment order, roles, or anchor map creates a new version

## 8. Recommended Change Types

Version metadata should classify what changed.

Recommended `changeType` values:

- `contentEdit`
- `structureEdit`
- `anchorMapEdit`
- `metadataOnly`
- `presentationPresetOnly`

Suggested interpretation:

- `contentEdit`, `structureEdit`, and `anchorMapEdit` are live-significant
- `metadataOnly` may not require rebind in all future contexts
- `presentationPresetOnly` should not pretend to be content change

## 9. Live Binding Model

Live sessions should not point vaguely at "the script."

Recommended binding fields:

- `sessionID`
- `boundScriptID`
- `boundScriptVersionID`
- `bindingEpoch`
- `boundAt`
- `boundBy`
- `anchorMapHashSeen`
- `followState`
- `activeAnchorID`

Important rule:

- the bound version is session truth
- any client reconnecting to the session must reconcile to this binding before remote script power returns

## 10. Version States

The product should distinguish document lifecycle from live binding.

Recommended version states:

- `draft`
- `ready`
- `liveBound`
- `superseded`
- `archived`

## 10.1 `draft`

May still change and is not yet preferred for live binding.

## 10.2 `ready`

Considered stable enough to bind to a live session.

## 10.3 `liveBound`

Currently bound to one or more live sessions.

Important:

- this is a usage state, not mutability permission

## 10.4 `superseded`

A newer version exists, but older live sessions may still point here until explicitly rebound.

## 10.5 `archived`

Retained historically but not a normal live target.

## 11. Live Rebind Rules

Rebinding should be explicit and bounded.

## 11.1 Allowed during prep

During prep or live-ready state:

- authority may bind a newer `ready` version
- remote clients reconcile after a binding event
- active anchor may map to a chosen start or carried-forward compatible anchor

## 11.2 Strongly constrained during recording

During recording:

- do not allow full text or anchor-map rebinds
- if absolutely necessary in the future, require explicit stop or restart semantics

Default rule:

- recording freezes live script version

## 11.3 Post-take rebind

After recording:

- authority may rebind before next take
- remote requests targeting the old version must then reject until updated

## 12. Anchor Compatibility Rules

Anchors are version-specific unless explicitly mapped.

Recommended rules:

- same `anchorID` is only trustworthy within the exact bound version unless compatibility metadata says otherwise
- if a new version preserves anchor identity and map hash semantics, compatible carry-forward may be allowed later
- absent explicit compatibility, requests across versions should reject rather than guess

This is the safe default.

## 13. Remote Request Envelope Requirements

Every remote script-related request should include version target context.

Recommended fields:

- `scriptIDSeen`
- `scriptVersionIDSeen`
- `bindingEpochSeen`
- `anchorIDSeen` when relevant
- `anchorMapHashSeen` when relevant
- `requestType`
- `requestPayload`
- `createdAt`
- `freshUntil`

This sits on top of the broader command envelope contract.

## 14. Remote Request Families

V1 remote script requests should stay narrow.

Recommended families:

- `requestAnchorJump`
- `requestAnchorStep`
- `requestPauseFollow`
- `requestResumeFollow`
- `requestCueFocus`
- future `requestVersionRebind`

Important rule:

- these are request families, not direct script edits

## 14.1 Not allowed in V1

Do not allow remote clients to:

- edit live script text
- reorder script segments
- retag roles live
- silently upload a new version and make it active

If a coach wants script edits later, that should be a separate suggestion or editorial workflow.

## 15. Request Evaluation Rules

Authority should evaluate script-related remote requests in this order:

1. session and participant trust still valid
2. request TTL still valid
3. `bindingEpochSeen` matches current binding epoch
4. `scriptIDSeen` matches current script family
5. `scriptVersionIDSeen` matches current bound version
6. referenced anchor exists in current version
7. current session state permits the request

If any of these fail, reject deterministically with a reason code.

## 16. Recommended Rejection Reasons

Recommended reasons:

- `scriptFamilyMismatch`
- `scriptVersionMismatch`
- `bindingEpochMismatch`
- `anchorMissingInBoundVersion`
- `anchorCompatibilityUnknown`
- `liveRebindForbiddenDuringRecording`
- `remoteScriptEditNotPermitted`
- `requestExpired`
- `participantNotAuthorized`
- `sessionStateDisallowsRequest`

These reasons should be stable enough for UI and audit.

## 17. Reconnect and Resync Rules

Reconnect should restore script truth before remote script power.

Recommended order:

1. authority republishes current live binding
2. remote client reconciles local rendered version
3. remote pending script requests targeting older version contexts are dropped or rejected
4. fresh request power returns only after updated binding is acknowledged client-side

Important rule:

- reconnect must not replay stale script requests blindly

## 18. Presentation Implications

Versioning should remain mostly invisible to the actor until it matters.

Recommended UI behavior:

- actor sees stable script presentation
- authority gets explicit version-rebind controls during safe states
- macOS coach sees when local view is stale versus reconciled
- if a request fails due to version mismatch, the coach sees that the session moved to a newer or different bound revision

## 19. Future Editorial and Collaboration Seam

This policy should leave room for later features without weakening live authority.

Future possible additions:

- suggested edits from coach or director
- alternate versions or line variants
- script comments and markups
- collaborative pre-session editing

Those features should create:

- new versions
- explicit suggestions
- explicit approval or publish flows

They should not mutate the live-bound version invisibly.

## 20. Phased Delivery

## Phase 1

- immutable `scriptVersionID`
- live binding model
- version-aware request envelopes
- deterministic mismatch rejection
- recording-time live rebind lock

## Phase 2

- explicit compatibility metadata for anchor carry-forward
- authority-safe rebind UX during prep and post-take
- richer coach stale-view indicators

## Phase 3

- suggestion workflows
- alternate version sets
- structured pre-session editorial collaboration under the same version contract

## 21. Final Recommendation

Lock this now:

- STS live sessions should bind to one explicit script version at a time
- remote script requests must carry version and anchor target context
- recording should freeze script-content revision changes
- version mismatch should reject or require rebind, never guess
- future collaboration should produce explicit new versions or suggestions, not hidden live mutation

If STS gets this boundary right now, the script system will stay trustworthy across rehearsal, remote coaching, reconnect, and future collaborative growth.
