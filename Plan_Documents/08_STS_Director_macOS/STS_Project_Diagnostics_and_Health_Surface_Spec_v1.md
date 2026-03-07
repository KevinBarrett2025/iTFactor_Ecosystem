# STS Project Diagnostics and Health Surface Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `STSDirector` should present project health,
diagnostics, issue summaries, export warnings, archive diagnostics, and repair
actions across the Mac app.

It answers:

1. Where project health should appear in the `STSDirector` shell
2. How blocking, degraded, and informative issues should differ visually
3. Which workspaces need inline status versus deeper diagnostics panels
4. How export, archive, and repair issues should surface without collapsing into
   admin UI noise
5. How inspectors, centers, badges, and issue panels should work together
6. How the Mac can remain calm and premium while still being explicit about
   problems

This is the interaction and product-surface spec for diagnostics.
It is not a logging backend document.

## 2. Core Decision

Recommendation:

- Treat diagnostics as layered product surfaces rather than one hidden console or
  one noisy alert stream.
- Show project health at a glance in every major workspace, but keep detail and
  repair actions in context-sensitive inspectors, drawers, and centers.
- Distinguish three presentation levels clearly:
  - passive status
  - actionable issue
  - blocking failure
- Keep export, archive, missing-media, and recording-health truth visible in the
  spaces where users make decisions, not only in admin or support views.
- Preserve a premium, restrained Mac surface by using badges, summaries, and
  progressive disclosure rather than constant modal interruption.

This is the correct Apple-grade foundation:

- users stay oriented
- serious failures are unmistakable
- routine diagnostics do not become sludge
- support and later admin layers can stand on the same truth

## 3. Why This Matters

Without a dedicated diagnostics surface spec, the Mac product will split into
two bad options:

- important failures stay buried in hidden logs or inspector trivia
- every warning becomes a loud global interruption

That failure mode looks like:

- exports fail and the user cannot tell why
- archive restore stays degraded without a visible summary
- missing media hides behind stale thumbnails
- Voice Over technical warnings compete with core recording controls
- Home and Project Browser show no meaningful health context
- support workflows later need a second diagnostics model

The right model is:

- calm at-a-glance status
- obvious issue hierarchy
- contextual action surfaces
- durable issue history where it matters

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Director_Functional_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Missing_Media_and_Repair_Policy_v1.md`
- `08_STS_Director_macOS/STS_Delivery_Export_History_and_External_Handoff_Policy_v1.md`
- `08_STS_Director_macOS/STS_Project_Archive_and_Restore_Policy_v1.md`
- `08_STS_Director_macOS/STS_Voice_Over_Mode_Functional_Spec_v1.md`
- `08_STS_Director_macOS/STS_Remote_Coach_Console_Interaction_Spec_v1.md`
- `08_STS_Director_macOS/STS_Owner_Library_Browser_and_Inbox_Spec_v1.md`

It turns diagnostics truth into product behavior:

- what is always visible
- what is summarized
- what gets a dedicated panel
- what blocks user actions
- what stays background information

## 5. Product Laws

## Law 1: Health should be visible at a glance

Every serious workspace should expose enough status to answer whether work is
healthy, degraded, or blocked.

## Law 2: Status and diagnostics are not the same thing

Badges and banners summarize current state. Diagnostics panels explain cause,
scope, and action.

## Law 3: Blocking issues must name the blocked action

"Something went wrong" is not acceptable. The user should know what cannot
proceed.

## Law 4: Diagnostics belong near the affected workflow

Missing media belongs near the project and asset surfaces.
Export failures belong in export surfaces.
Archive restore issues belong in archive surfaces.

## Law 5: Progressive disclosure is required

Most users need summary first, details second, and raw technical facts only when
necessary.

## Law 6: Health surfaces must remain calm

The app should not flash or modal-spam for every recoverable issue.

## Law 7: Diagnostics must preserve typed meaning

Export warnings, restore degradation, missing source, and review-artifact loss
must remain visually and semantically distinct.

## Law 8: Support and admin depth should extend the same model

Future admin or support views should deepen existing product truth, not replace
it with a separate diagnostics universe.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Health badge

A compact always-visible summary of current state for a project, session, or
workflow surface.

## 6.2 Issue summary

A concise explanation of one or more active problems with clear consequence.

## 6.3 Diagnostics panel

A contextual surface that explains the cause, scope, and next actions for an
issue family.

## 6.4 Blocking banner

A prominent inline warning that names the action currently prevented.

## 6.5 Repair action row

A UI row or card that pairs one issue with one or more safe next actions.

## 6.6 Health center

A future aggregate view that summarizes multiple issue families across projects
or workspaces.

## 6.7 Issue family

A stable product grouping such as export, archive restore, missing media,
connectivity, recording health, or permissions.

## 6.8 Calm surface

A product surface that communicates state clearly without unnecessary motion,
modals, or alert fatigue.

## 7. Presentation Levels

The first serious product foundation should use three stable presentation
levels.

## 7.1 Passive status

Use for:

- healthy or informative state
- background progress
- known non-blocking conditions

Examples:

- export queued
- delivery bytes externalized but ledger preserved
- waveform regenerating

Recommended surfaces:

- badges
- chips
- subtle toolbar or inspector status text

## 7.2 Actionable issue

Use for:

- degraded state that merits attention
- repair opportunity
- user choice required soon

Examples:

- retained review artifact missing
- archive restore degraded
- delivery output missing locally but can be regenerated

Recommended surfaces:

- issue rows
- inspector sections
- contextual drawers
- center summary cards

## 7.3 Blocking failure

Use for:

- workflow cannot proceed safely
- user must act before continuing

Examples:

- required managed source missing
- archive restore failed validation
- Voice Over cannot record because input route is unavailable

Recommended surfaces:

- blocking banner in the affected workspace
- disabled action with explicit reason
- actionable diagnostics panel

## 8. Core Surface Model

Diagnostics should appear in a layered Mac-native pattern.

Recommended surface stack:

- health badge in list and workspace chrome
- issue summary in local context
- diagnostics panel or inspector section for explanation
- center-level view for export and archive families

Important rule:

- do not force the user into a global diagnostics dashboard for ordinary project
  repair

## 9. Shell-Level Health Visibility

The app shell should expose enough information before the user opens a project.

Recommended shell surfaces:

- Home cards show unresolved exports, restores, or blocked projects
- Project Browser rows show project health badge
- Export and Archive Center show queue or restore health summary
- Voice Over and Live workspaces show mode-specific status bars

Recommended top-level health badge states:

- `healthy`
- `degraded`
- `blocked`

Badge text should be explicit:

- `Ready`
- `Needs Attention`
- `Blocked`

Do not rely on color alone.

## 10. Home and Project Browser Behavior

Home and Project Browser should help triage, not overwhelm.

Recommended Home behaviors:

- show unfinished exports
- show degraded restores
- show blocked projects near the top
- keep informational issues secondary

Recommended Project Browser behaviors:

- project row health badge
- optional issue count
- filters by status later
- quick action to reveal diagnostics

Do not:

- expand every issue inline in the main browser list
- turn the browser into a log viewer

## 11. Project Workspace Health Surfaces

Inside a project, diagnostics should be contextual and inspectable.

Recommended project surfaces:

- top bar project health badge
- right inspector health section when a relevant item is selected
- project-level issue drawer or side panel
- inline blockers near disabled export, archive, or repair actions

Project issue drawer should answer:

- what is wrong
- what workflows are affected
- what can be repaired now
- what is merely informative

## 12. Asset Browser and Inspector Rules

Asset-level health should stay discoverable without polluting the whole
workspace.

Recommended asset browser cues:

- item-level badge or marker
- source mode chip where relevant
- explicit status text on hover or selection

Recommended inspector content:

- item health state
- provenance or lineage summary
- why the issue matters
- repair actions if safe

Examples:

- `Managed Source Missing`
- `Preview Rebuilding`
- `Review Artifact Omitted From Archive`
- future `Linked Source Needs Relink`

## 13. Export and Archive Center

`STSDirector` should use the center model for export and archive families
because they are cross-project and queue-like.

## 13.1 Export Center

Should show:

- queued jobs
- succeeded exports
- failed exports
- missing-byte warnings for historically preserved outputs
- resend or regenerate actions where allowed

Each export row should answer:

- what was exported
- status
- profile used
- whether local bytes are present
- what action is available

## 13.2 Archive Center

Should show:

- created archives
- restore points
- restore completeness
- validation failures
- degraded restores needing repair

Each archive row should answer:

- archive identity
- original project
- current restore state if any
- whether repair or retry is possible

## 14. Missing Media and Repair Panel

The missing-media policy needs a dedicated product surface.

Recommended panel behavior:

- grouped by issue family and severity
- clear distinction between `regenerating`, `degraded`, and `blocked`
- visible safe next actions
- item count plus affected workflow summary

Sections may include:

- source missing
- derivatives rebuilding
- retained artifacts unavailable
- archive omissions
- delivery bytes externalized

Important rule:

- panels should explain consequence, not dump raw file paths by default

## 15. Voice Over Health Surfaces

Voice Over mode needs stronger inline technical feedback than ordinary project
browsing.

Recommended Voice Over surfaces:

- top transport and session status bar
- record status banner for blocking or risky states
- cue or take-level technical warnings in the takes pane
- inspector health section for device, monitoring, and export state

Use inline warnings for:

- no input device
- echo-risk monitoring condition
- waveform generation lag or failure
- export failure for the current session

Do not bury recording-health failures in a separate diagnostics center during an
active session.

## 16. Live Remote Session Status

The live coach console already uses status badges and degraded-state rules. The
same product discipline should apply here.

Recommended live diagnostics surfaces:

- session status bar
- participant and connection badges
- artifact-status area for post-take review availability
- clear degraded banner when network or media truth is partial

Important rule:

- session-state badges must explain what degraded, not just that something is
  wrong

## 17. Copy and Messaging Rules

Diagnostics copy should be factual and action-oriented.

Recommended message structure:

- state
- consequence
- next action

Examples:

- `Source Missing. Export is blocked until the original clip is restored or reacquired.`
- `Archive Restored With Omissions. Review artifacts are missing, but edit source is available.`
- `Delivery File Not Local. History is preserved. Regenerate or reveal the current export location.`

Avoid:

- vague alarmist wording
- raw system jargon first
- color-only meaning

## 18. Interaction Rules

Diagnostics surfaces should respect user flow.

Recommended rules:

- clicking a health badge opens the nearest relevant summary
- clicking an issue row reveals its contextual panel or inspector
- repair actions remain inline where they are safe
- destructive or meaning-changing actions escalate into confirmation flows

Do not:

- interrupt every degraded state with a modal
- auto-navigate away from the current work area without request

## 19. Accessibility Requirements

Diagnostics surfaces must remain understandable under assistive use.

Required rules:

- status never conveyed by color alone
- badges have explicit text labels
- issue ordering follows severity
- repair actions are keyboard reachable
- VoiceOver announcements focus on consequence and next action

## 20. Support and Admin Extension Model

Later admin and support tools may go deeper, but the product surface should stay
the canonical first layer.

Recommended extension model:

- ordinary users see contextual health surfaces and repair actions
- advanced users later may open richer diagnostics sheets
- admin tools later may inspect deeper environment health and audit snippets

Important rule:

- future admin depth should extend the same issue families, not redefine them

## 21. Future Seams

This policy should leave room for:

- project health center later
- richer cross-project filters
- support-facing diagnostics drill-down
- aggregate environment health views
- better predictive repair suggestions later

Do not build those now.
Do build the surface grammar so they fit later.

## 22. Phased Delivery

## Phase 1

- freeze health badge grammar
- freeze passive versus actionable versus blocking presentation levels
- freeze project, export, and archive center diagnostics posture
- freeze contextual repair-action placement

## Phase 2

- add richer project issue drawers
- add stronger archive and export summaries
- add cross-project filters for degraded or blocked work

## Phase 3

- add health center later
- add deeper support-oriented diagnostics later
- add predictive issue grouping later

## 23. Final Recommendation

Lock this now:

- `STSDirector` diagnostics are layered product surfaces, not hidden logs or
  constant modals
- every major workspace exposes calm at-a-glance health
- actionable detail lives in contextual panels, inspectors, and centers
- export, archive, missing-media, and recording-health issues remain distinct
- support and admin depth later must extend the same surface model

If STS gets this boundary right now, the Mac app can feel premium and composed
while still being explicit about problems, repairs, and blocked work.

## 24. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Project_Browser_and_Workspace_Status_Model_v1.md`

Reason:

- health and diagnostics surfaces are now governed, so the next unresolved seam
  is the broader status grammar for project rows, workspace chrome, mode
  switching, badges, and summary chips across Home, Project Browser, Edit,
  Voice Over, and System spaces

End of document.
