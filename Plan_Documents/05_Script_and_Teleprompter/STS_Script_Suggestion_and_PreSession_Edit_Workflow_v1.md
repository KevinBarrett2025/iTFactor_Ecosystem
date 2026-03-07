# STS Script Suggestion and Pre-Session Edit Workflow

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how script suggestions, pre-session edits, and session-readiness review should work across the STS ecosystem before a script version is bound to a live rehearsal, coached session, or active recording flow.

It answers:

1. How a script moves from imported or previously ready content into a session-ready version
2. How owner edits, coach suggestions, and future AI suggestions should be represented
3. When a suggestion creates a new script version versus a presentation-only adjustment
4. How actor and coach can preview the result before a live session starts
5. How session binding and recording freeze should interact with pre-session editing
6. How the system can support strong collaboration later without breaking live determinism now

This is a product and systems-boundary spec.
It is not a text-editor implementation ticket list.

## 2. Core Decision

Recommendation:

- Treat all pre-session script mutation as a governed preparation workflow, not as casual live text editing.
- Represent every proposed change as a suggestion or draft edit record until it is explicitly accepted into a candidate result.
- Use one clear review flow that turns accepted changes into either:
  - a new immutable script version, or
  - a bounded presentation preset change when text and anchor truth are unchanged
- Require script preview and readiness confirmation before a version is bound to a live session.
- Freeze content and anchor mutation during active recording.

This is the correct Apple-grade foundation:

- live sessions stay deterministic
- suggestions stay collaborative without becoming chaotic
- actors are not surprised by late text drift
- future AI and teamwork can layer in safely

## 3. Why This Matters

Without a formal pre-session edit workflow, the script system will drift into the worst mixed-mode behavior:

- a coach changes lines while the actor thinks the script is already locked
- a remote suggestion silently alters anchor structure
- imported cleanup edits and intentional creative edits get mixed together
- the actor previews one script but records against another
- AI cleanup or formatting rewrites become hard to audit
- reconnect and live follow become unreliable because the script changed underneath them

The right model is:

- suggestions first
- review before binding
- preview before performance
- explicit readiness state
- no live-recording mutation

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Script_and_Teleprompter_Domain_Spec_v1.md`
- `STS_Script_Versioning_and_Remote_Request_Policy_v1.md`
- `STS_Live_Script_Follow_and_Anchor_Behavior_v1.md`
- `STS_Script_and_Doc_Presentation_Spec_v1.md`
- `STS_Remote_Coach_Console_Interaction_Spec_v1.md`

It turns the shared script domain into a preparation workflow:

- how a draft is proposed
- how it is reviewed
- how it becomes ready
- how it becomes live-bound safely

## 5. Product Laws

## Law 1: Suggestions are not live truth

No owner edit, coach suggestion, import cleanup, or future AI proposal becomes live session truth until explicitly accepted into a ready result.

## Law 2: Text, anchor, and presentation changes are different classes

The product must distinguish:

- text or structure mutation
- anchor-map mutation
- presentation-only adjustments

These changes do not share the same risk or versioning consequence.

## Law 3: Pre-session editing has a clear stop point

There must be an explicit moment when the chosen result becomes session-ready and no longer behaves like a casual draft.

## Law 4: Preview comes before bind

The actor and session owner should be able to preview how the candidate script renders before the version is bound to a live session.

## Law 5: Live recording freezes script mutation

During active recording, text edits, structural changes, and anchor-map changes are forbidden.

## Law 6: Coach collaboration is proposal-driven

The remote coach may suggest, comment, and request changes in prep flows, but the authority owner decides what becomes session-ready truth.

## Law 7: AI may assist, never silently author live truth

Future AI cleanup, tagging, reflow, or summary suggestions must remain proposal-based and attributable.

## Law 8: Every accepted change needs lineage

The system must preserve who suggested what, what was accepted, what produced the final candidate, and which live version was ultimately bound.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Base version

The existing immutable script version from which pre-session work begins.

## 6.2 Working draft

A mutable preparation context that accumulates accepted or pending changes before a session-ready result is emitted.

## 6.3 Suggestion

A bounded proposed change with source, type, status, and rationale that is not yet live truth.

## 6.4 Suggestion source

The origin of a proposal.

Recommended values:

- `owner`
- `coach`
- `importNormalization`
- future `aiAssistant`

## 6.5 Candidate result

The reviewed outcome of a working draft that is ready for preview and possible session binding.

## 6.6 Session-ready

A readiness state meaning the candidate has passed review, preview, and consistency checks needed for live use.

## 6.7 Bind

The explicit action that makes one session-ready version the active live script for a session.

## 6.8 Freeze

The session state in which script mutation is locked because recording is active or equivalent policy demands it.

## 7. Change Classes

The product should classify proposed script changes before review.

Recommended change classes:

- `textEdit`
- `structureEdit`
- `anchorMapEdit`
- `roleTagEdit`
- `presentationPresetEdit`
- `cutOrHideEdit`
- `metadataEdit`

## 7.1 `textEdit`

Examples:

- corrected wording
- punctuation cleanup
- typo fixes
- line insertions or deletions

Typical consequence:

- new script version if accepted

## 7.2 `structureEdit`

Examples:

- segment split or merge
- reordered sections
- section insertion or removal

Typical consequence:

- new script version
- usually new anchor-map generation

## 7.3 `anchorMapEdit`

Examples:

- anchor placement refinement
- additional recovery anchors
- corrected anchor range boundaries

Typical consequence:

- new script version or at minimum new live-significant version artifact

## 7.4 `roleTagEdit`

Examples:

- a line changes from `reader` to `actor`
- stage note classification is corrected

Typical consequence:

- usually new script version because it affects role-aware rendering and tracking interpretation

## 7.5 `presentationPresetEdit`

Examples:

- emphasis style
- teleprompter pacing hints
- preferred font size bucket
- actor highlight color mapping

Typical consequence:

- may remain a presentation-layer revision if text and anchors are unchanged

## 7.6 `cutOrHideEdit`

Examples:

- omit a block for this session
- temporarily hide reader-side notes
- trim the live-reading subset without destroying the source family

Typical consequence:

- if content or anchor truth changes for live use, emit a new version

## 7.7 `metadataEdit`

Examples:

- display title tweak
- scene label cleanup
- prep note updates

Typical consequence:

- may stay outside live-significant versioning when text and anchor truth are unchanged

## 8. Suggestion Model

Every proposal should have stable fields and lifecycle.

Recommended suggestion fields:

- `suggestionID`
- `scriptID`
- `baseScriptVersionID`
- `suggestionSource`
- `changeClass`
- `status`
- `proposedBy`
- `proposedAt`
- `rationale`
- `confidenceClass` when applicable
- `targetSegmentIDs` or `targetAnchorIDs`
- `proposedPayload`
- `reviewOutcome`
- `acceptedIntoDraftRevisionID` when applicable

Recommended statuses:

- `proposed`
- `underReview`
- `accepted`
- `rejected`
- `withdrawn`
- `superseded`

Important rule:

- accepted suggestions still are not live truth by themselves
- they only become live-capable once incorporated into a candidate result and marked session-ready

## 9. Pre-Session Workflow

The first serious workflow should be clear and linear.

## Phase 1: Select base version

The owner chooses:

- an existing ready version
- or a newly imported script normalized into a first base version

The workflow should display:

- version identity
- last change summary
- whether the version is currently live-bound elsewhere

## Phase 2: Open preparation workspace

The system creates a working draft context above the base version.

This is where:

- owner edits are staged
- coach suggestions can accumulate
- future AI suggestions can be reviewed
- preview and readiness checks occur

Important rule:

- the working draft is not itself the live session version

## Phase 3: Collect suggestions

Suggestions may arrive from:

- owner direct edits
- coach requested changes
- import cleanup passes
- future AI assistance

The product should keep these distinguishable instead of flattening them into anonymous edits.

## Phase 4: Review and resolve

The owner or designated session authority reviews each proposal.

Recommended actions:

- accept
- reject
- edit before accept
- defer
- group-accept compatible low-risk fixes

Suggested UI law:

- structural or anchor-affecting changes should be visually stronger than presentation-only suggestions

## Phase 5: Regenerate and validate

When accepted changes alter text, structure, roles, or anchors, the system should:

- regenerate affected normalized text
- rebuild anchor maps where needed
- rerun role and segment consistency checks
- recalculate preview metadata

The product must not pretend an old anchor map is still valid after meaningful text change.

## Phase 6: Preview candidate result

Before binding, the system should allow preview in:

- actor teleprompter mode
- script context mode
- reader or coach mode where relevant

Preview should make visible:

- role emphasis
- omitted or hidden regions
- anchor progression shape
- major deltas from the base version

## Phase 7: Mark session-ready

A candidate may become `sessionReady` only when:

- review is complete enough for intended use
- validation passes
- preview is accepted
- required warnings are resolved or explicitly overridden

## Phase 8: Bind to session

The authority owner binds the chosen session-ready result to the session.

This emits:

- a live binding event
- the bound `scriptVersionID`
- binding epoch and timestamp

## 10. Ready-State Model

The workflow should use a small set of readiness states.

Recommended states:

- `drafting`
- `reviewPending`
- `previewReady`
- `sessionReady`
- `liveBound`
- `recordingFrozen`

## 10.1 `drafting`

The working draft is still being shaped and is not yet safe for live binding.

## 10.2 `reviewPending`

Suggestions or validations remain unresolved.

## 10.3 `previewReady`

The candidate is coherent enough to preview, but not yet explicitly approved for live use.

## 10.4 `sessionReady`

The candidate may be bound to a live session.

## 10.5 `liveBound`

The version is actively bound to a session but not necessarily recording yet.

Important:

- rebinding may still be allowed when the session is not recording, subject to policy and confirmation

## 10.6 `recordingFrozen`

The session is recording and script mutation is locked.

## 11. Role Boundaries

## 11.1 Owner

May:

- create edits
- review all suggestion sources
- accept or reject proposals
- mark session-ready
- bind to session

## 11.2 Coach or reader

May:

- propose content or pacing suggestions
- request cuts, emphasis, or anchor targets
- comment on prep versions

May not by default:

- silently mutate live truth
- bind versions on behalf of the owner
- change recording-frozen script state

## 11.3 Future AI assistant

May:

- propose OCR cleanup
- suggest role tags
- suggest anchor density or recovery anchors
- suggest readable teleprompter cuts or formatting

May not:

- auto-accept live-significant changes
- bypass owner review
- mutate live-bound recording state

## 12. Preview Rules

Preview is where trust is earned.

The first serious workflow should support:

- side-by-side base versus candidate diff summary
- actor teleprompter preview
- coach or reader preview
- anchor and section jump sanity checks
- visibility of hidden or cut content

Recommended warnings:

- anchor map changed materially
- actor-visible text changed since last ready version
- coach suggestions remain unresolved
- presentation preset changed without actor preview

## 13. Binding and Freeze Rules

The live-session boundary must stay strict.

## 13.1 Before session bind

Allowed:

- full pre-session review flow
- content edits
- structural edits
- anchor adjustments
- suggestion resolution

## 13.2 After bind but before recording

Allowed with caution:

- explicit rebind to another session-ready version
- presentation-only adjustments where policy permits
- non-live-significant prep notes

Not allowed silently:

- content edits against the bound version

## 13.3 During active recording

Forbidden:

- text changes
- segment reordering
- role reassignment
- anchor-map mutation
- hidden rebind to a different version

Allowed:

- follow-state changes under existing live contract
- authority-owned manual hold or recenter
- bounded presentation toggles that do not change content truth

## 14. Lineage and Audit Requirements

The workflow must preserve:

- base version used
- every suggestion source
- who reviewed or accepted each proposal
- candidate result emitted
- readiness transition history
- session bind event
- any rebind event before recording

Minimum serious event families:

- suggestion proposed
- suggestion reviewed
- suggestion accepted
- suggestion rejected
- candidate generated
- preview completed
- session-ready marked
- session-bound
- rebind requested
- recording freeze entered

## 15. Phased Delivery

## Phase 1

Support:

- owner edits
- coach suggestions
- explicit review queue
- candidate preview
- session-ready marking
- bind and recording freeze

## Phase 2

Add:

- grouped low-risk acceptance
- richer diff tools
- role-aware reader preview improvements
- stronger warning heuristics for anchor-impacting changes

## Phase 3

Add:

- future AI suggestion lanes
- collaborative suggestion threads
- suggestion quality scoring and batch triage

## 16. Final Recommendation

Lock the script preparation system around one durable truth:

- suggestions are proposals
- review happens before bind
- preview happens before performance
- recording freezes mutation
- every accepted change preserves lineage

That gives STS a disciplined script-prep foundation strong enough for remote coaching, future AI assistance, and enterprise-grade live reliability.
