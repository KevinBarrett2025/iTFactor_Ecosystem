# STS Script and Doc Presentation Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how scripts, teleprompter content, and supporting documents should be presented inside `STSCapture` on iPhone and iPad.

It answers:

1. How script-domain truth should appear on the authority device during preparation, live capture, and review
2. How actor teleprompter presentation differs from supporting document presentation
3. How iPhone and iPad should differ while still using one shared model
4. How remote coach or reader requests should interact with visible script state
5. How reading surfaces should behave across session states
6. How documents can stay useful without destabilizing the recording experience

This is a product and systems-boundary spec.
It is not a UI mockup or a script-data schema file.

## 2. Core Decision

Recommendation:

- Treat capture-time reading as a presentation system layered over the shared script domain, not as raw text painted onto the camera screen.
- Separate three surface classes:
  - actor teleprompter surface
  - script context surface
  - supporting document surface
- Keep one dominant reading surface on iPhone during capture.
- Allow denser side-by-side context on iPad while preserving the same authority rules and anchor truth.
- Require all remote script-related requests to resolve through authority-owned presentation state, not direct Mac rendering assumptions.

This is the correct Apple-grade posture:

- one document truth
- multiple role-aware renderings
- actor-first focus during performance
- documents available without turning capture into a cluttered workstation

## 3. Why This Matters

If script and document presentation is not explicitly designed, the capture app will drift into one of two bad modes:

- a thin teleprompter overlay that cannot support real coached workflows
- a dense document browser that steals attention from the actor and camera

The wrong model looks like:

- overlapping panes
- arbitrary sheet stacks
- too many reading surfaces active at once
- reader and actor needs mixed together
- remote script commands that shift the actor’s view unpredictably

The right model is:

- one shared script truth
- role-aware rendering
- state-based presentation density
- explicit transitions between reading modes
- camera stability always winning during performance

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Script_and_Teleprompter_Domain_Spec_v1.md`
- `STS_Capture_Functional_Spec_v1.md`
- `STS_Capture_Overlay_and_Remote_Approval_Spec_v1.md`
- `STS_Live_Control_Surface_Command_Map_v1.md`
- `STS_Remote_Coach_Console_Interaction_Spec_v1.md`

It turns the shared script domain into concrete actor-facing presentation behavior on the authority device.

## 5. Product Laws

## Law 1: The script is not the overlay

The shared script document is canonical truth.
Teleprompter and document surfaces are renderings of that truth.

## Law 2: The actor gets one primary reading surface during live capture

At any moment during active recording, the actor should have one dominant reading view, not several competing ones.

## Law 3: Documents support capture, they do not become the main workspace

Supporting documents may be referenced quickly and intentionally, but they must not take over the live capture surface by default.

## Law 4: iPhone and iPad differ in density, not in meaning

The same script anchor, focus mode, and document context should mean the same thing across both devices even if iPad can show more at once.

## Law 5: Remote requests may influence presentation, but authority owns the visible result

If a coach requests an anchor jump or script-follow change, the authority device decides what the actor actually sees.

## Law 6: Recording shrinks document complexity

During recording, nonessential document chrome, deep browsing, and complex reference layouts must contract or disappear.

## Law 7: Presentation state must be restorable

If the session degrades, disconnects, or the actor toggles surfaces quickly, the system should restore the prior reading context predictably.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Actor teleprompter surface

The primary reading presentation used by the actor during live capture.

## 6.2 Script context surface

A secondary script view showing nearby anchors, role context, or broader script position without replacing the primary teleprompter.

## 6.3 Supporting document surface

A bounded document presentation surface for sides, notes, shot references, coaching docs, or production references.

## 6.4 Presentation mode

The high-level visual mode currently used to render script or document content.

## 6.5 Focus mode

A policy indicating what should dominate the reading experience in the current session state.

## 6.6 Follow state

The presentation-level interpretation of whether the UI is following authority anchor truth automatically, paused, or manually offset.

## 6.7 Doc quick peek

A short-lived supporting-document reveal designed for fast reference rather than sustained multitasking.

## 7. Surface Classes

`STSCapture` should support three reading surface classes.

## 7.1 Actor teleprompter surface

Purpose:

- help the actor perform with minimal distraction

Primary characteristics:

- role-aware
- visually dominant when active
- optimized for legibility and timing
- tied closely to anchor and follow truth

## 7.2 Script context surface

Purpose:

- provide orientation beyond the exact teleprompter window

Primary characteristics:

- broader script awareness
- adjacent lines, anchor list, or section context
- stronger on iPad than iPhone during live work

## 7.3 Supporting document surface

Purpose:

- provide non-script reference material

Examples:

- sides or annotated notes
- session-specific instructions
- production reference stills
- coach or director notes prepared in advance

Primary characteristics:

- bounded and optional
- quick access
- not the source of live script truth

## 8. Content Types

The presentation layer should explicitly handle these content types.

## 8.1 Script content

Canonical structured script data from `STSScriptCore`.

## 8.2 Teleprompter rendering

A presentation of script content tuned for live actor reading.

## 8.3 Script context list or strip

A non-primary contextual view of nearby segments, anchors, or sections.

## 8.4 Supporting documents

Structured docs or imported references that help session preparation or live work.

## 8.5 Document-derived note cards later

Future bounded summary or quick-reference cards extracted from larger docs.

## 9. Presentation Modes

The authority device should define a small set of stable presentation modes.

Recommended modes:

- `teleprompterPrimary`
- `scriptContextPrimary`
- `docPeek`
- `docFocused`
- `minimalCapture`

## 9.1 `teleprompterPrimary`

Use when:

- actor is reading live during rehearsal or capture

Behavior:

- teleprompter dominates reading area
- script context stays secondary or hidden
- supporting docs are collapsed to entry points

## 9.2 `scriptContextPrimary`

Use when:

- actor is preparing
- rehearsal needs broader script navigation
- iPad authority user wants more surrounding context before recording

Behavior:

- broader context view becomes primary
- teleprompter may remain visible as preview or compact mode

## 9.3 `docPeek`

Use when:

- actor needs a quick reference to a doc during prep or natural pause

Behavior:

- short-lived overlay or panel
- easy close or return path
- no deep navigation commitment

## 9.4 `docFocused`

Use when:

- actor intentionally needs sustained document review outside the tightest live-capture moment

Behavior:

- document becomes the primary non-camera reading surface
- teleprompter or script context is retained in background state

This mode should be rare during active recording.

## 9.5 `minimalCapture`

Use when:

- recording is active
- actor needs the cleanest, safest presentation

Behavior:

- only essential reading surface remains
- document chrome collapses
- script context compresses or disappears

## 10. Focus Modes

Separate focus mode from content type.

Recommended focus modes:

- `actorReading`
- `prepNavigation`
- `docReference`
- `reviewReference`

## 10.1 `actorReading`

Camera and teleprompter legibility dominate.

## 10.2 `prepNavigation`

Browsing anchors, sections, and related materials is encouraged.

## 10.3 `docReference`

Supporting document is temporarily foregrounded.

## 10.4 `reviewReference`

After a take, the user may reference script and docs while reviewing performance or coach notes.

## 11. Session-State Behavior

Presentation must contract and expand with session state.

## 11.1 Local Only

Allowed:

- all normal prep and rehearsal presentation modes
- full doc reference behavior
- broader iPad context layouts

## 11.2 Remote Request Pending

Behavior:

- do not destabilize the current reading surface
- approval UI should sit above or beside it according to the overlay rules

## 11.3 Live Ready

Behavior:

- allow actor teleprompter plus bounded context
- allow doc quick peek
- allow coach requests that affect anchors or follow state within policy

## 11.4 Recording

Behavior:

- collapse into `minimalCapture` or `teleprompterPrimary`
- hide or compress deep doc controls
- keep the actor’s eyeline clean
- preserve fast return to the active reading anchor if any transient interruption occurs

## 11.5 Post-Take Review

Behavior:

- allow broader script context
- allow doc reference again
- allow review-linked note presentation

## 11.6 Degraded or Reconnecting

Behavior:

- preserve local reading continuity
- do not let remote uncertainty forcibly change actor-visible script presentation
- show degraded state in status, not by tearing down the reading surface

## 12. iPhone Presentation Strategy

The iPhone should bias toward one dominant reading plane.

Recommended rules:

- one primary reading surface at a time
- document access through compact entry points and quick peeks
- script context secondary and brief
- during recording, teleprompter or minimal capture only

The iPhone should feel:

- direct
- uncluttered
- performance-oriented

## 13. iPad Presentation Strategy

The iPad may sustain more context, but should still obey the same authority model.

Recommended rules:

- one dominant reading surface plus one supporting context surface when safe
- side panel or docked script context allowed
- document panel may remain persistent during prep
- recording still contracts to the minimum safe actor-reading configuration

The iPad should feel:

- more expansive
- more operator-friendly
- still actor-safe

## 14. Teleprompter Presentation Rules

Teleprompter presentation should expose:

- current anchor region
- follow state
- speed bias
- display mode
- role emphasis

Recommended rules:

- anchor-following truth comes from authority script state
- manual local adjustments are allowed but should be legible to the actor
- remote-requested changes should reflect through the same visible controls and feedback model defined in the live command map

## 15. Script Context Rules

Script context should provide orientation without becoming visual noise.

Recommended context elements:

- nearby anchors
- section title
- active role emphasis
- next and previous prepared jump points

On iPhone:

- context should usually be compact, collapsible, or momentary

On iPad:

- context may remain docked when not recording

## 16. Supporting Document Rules

Supporting documents should be explicitly bounded.

Recommended allowed document behaviors:

- quick peek
- explicit open and close
- remember last position per doc
- preserve return path back to script or teleprompter

Recommended disallowed default behaviors:

- multiple unrelated docs floating at once
- document mode silently replacing the active teleprompter without user awareness
- deep document navigation covering the actor during recording

## 17. Return and Restore Behavior

If the actor leaves the primary reading surface briefly, the system should be able to restore cleanly.

Recommended restoration memory:

- last active presentation mode
- last active anchor
- last selected doc
- last doc scroll position
- whether follow state was active

This should allow fast recovery after:

- quick doc peek
- remote approval prompt
- degraded network banner
- temporary review check

## 18. Remote Coach Interaction

The remote coach should be able to influence script flow only through bounded authority-owned presentation changes.

Recommended allowed remote effects:

- anchor jump request
- follow state request
- teleprompter speed or bias request where policy allows

Recommended disallowed remote effects:

- arbitrarily opening unrelated local documents on the actor device
- forcing a dense document mode during active recording
- bypassing the actor’s visible reading mode choices

## 19. Visual Hierarchy

The capture surface should preserve this reading hierarchy:

1. camera preview and essential capture state
2. active primary reading surface
3. remote presence and command feedback
4. supporting context or documents

This hierarchy should remain stable across states.

## 20. Accessibility and Legibility

The reading system should support:

- large text without layout collapse
- high-contrast presentation options
- reduced visual motion where possible
- predictable touch targets for reading controls
- stable restore after accidental dismissal

Accessibility should be treated as part of the reading model, not as an afterthought.

## 21. Phased Delivery

## Phase 1

Lock the presentation grammar.

Deliver:

- actor teleprompter surface
- compact script context
- doc quick peek
- state-based contraction during recording

## Phase 2

Add stronger iPad depth and document continuity.

Deliver:

- richer docked context on iPad
- persistent doc panel during prep
- stronger restore behavior

## Phase 3

Add advanced reading intelligence.

Deliver:

- smarter context suggestions
- doc note cards
- richer adaptive layouts

## 22. Final Recommendation

Lock `STSCapture` reading behavior around:

- one shared script truth
- one primary actor reading surface at a time
- bounded script context
- bounded supporting document access
- stronger density on iPad without changing authority

Do not let script and doc presentation drift into:

- stacked floating panes
- uncontrolled document browsing during recording
- remote-driven visual surprises
- teleprompter and doc surfaces fighting for attention

Build the reading experience so it stays trustworthy:

- actor-first
- anchor-aware
- state-based
- recoverable

