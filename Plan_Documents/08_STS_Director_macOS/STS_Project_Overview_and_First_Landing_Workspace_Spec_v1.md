# STS Project Overview and First Landing Workspace Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the first in-project experience in `STSDirector`: the
newly created project overview and the first landing workspace the user sees
after project creation or first open.

It answers:

1. What the first in-project workspace is for
2. What a new project overview should show immediately
3. How seeded source, review context, template scaffolds, and health should
   appear
4. How users should branch from overview into Edit, Voice Over, review, export,
   or other deeper workspaces
5. How first landing should differ by project type without fragmenting the app
6. How the first in-project experience can feel prepared rather than empty or
   overwhelming

This is the interaction contract for the first project workspace.
It is not a view-model or implementation ticket file.

## 2. Core Decision

Recommendation:

- Default new projects to a `Project Overview` first landing workspace.
- Treat that overview as the calm orchestration surface between project
  creation and deeper mode-specific work.
- Show identity, seeded inputs, current health, immediate next actions, and
  recent outputs before dropping the user into a dense editing workspace.
- Let project type shape which cards and actions are emphasized, but keep one
  shared shell and grammar.
- Make deeper mode entry explicit through focused action cards or primary
  actions such as `Start Editing`, `Open Voice Over`, `Review Notes`, or `Go to
  Export`.
- Reserve direct-to-mode landing for future advanced shortcuts, not as the
  first default.

This is the correct Apple-grade foundation:

- new projects feel intentional immediately
- seeded context is visible
- health and next steps are obvious
- mode handoff stays coherent

## 3. Why This Matters

Without a dedicated first-landing model, newly created projects will collapse
into one of two weak shapes:

- an empty shell that tells the user nothing useful about what was just created
- an immediate drop into a dense editor or mode workspace with no orientation

That failure mode creates:

- uncertainty about whether seeded media arrived correctly
- confusion about what template actually configured
- poor visibility into diagnostics or missing prerequisites
- mode hopping without a stable project center

The right model is:

- one calm project overview
- clear next actions
- visible seeded inputs and status
- explicit branch into deeper work

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Project_Creation_Entry_and_Template_Selection_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Template_and_Derived_Artifact_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Browser_and_Workspace_Status_Model_v1.md`
- `08_STS_Director_macOS/STS_Project_Diagnostics_and_Health_Surface_Spec_v1.md`
- `08_STS_Director_macOS/STS_Editor_Timeline_and_Tooling_Spec_v1.md`
- `08_STS_Director_macOS/STS_Voice_Over_Mode_Functional_Spec_v1.md`

It turns project creation and project identity into the first workspace the user
inhabits:

- what is shown first
- how the project explains itself
- how seeded work becomes visible
- where deeper work begins

## 5. Foundational Vocabulary

## 5.1 Project Overview

The first in-project workspace that summarizes project identity, seeded inputs,
health, recent activity, and primary next actions.

## 5.2 First landing workspace

The initial project surface shown after creation or initial entry into a newly
relevant project.

## 5.3 Seeded context

The inputs or context already attached to the project at first open.

Examples:

- project-ready media adopted from intake
- review notes or attachments
- template-defined scaffold
- script or document resources

## 5.4 Primary next action

The most relevant mode handoff or workflow action the user should take next.

## 5.5 Workspace handoff

The transition from overview into a deeper mode-specific workspace such as Edit,
Voice Over, review detail, or export.

## 6. Product Laws

## Law 1: The first landing must orient before it deepens

Users should understand what the project is, what is already attached, and what
is most useful next before they enter a dense workflow surface.

## Law 2: Overview is the project center, not a redundant dashboard

It should summarize the current project and launch work, not restate the entire
Home screen.

## Law 3: Seeded context must be visible immediately

If creation adopted media, review context, or template scaffolding, the first
landing should show that clearly.

## Law 4: Health belongs near the top

Blocking or degraded project truth should be visible in the overview instead of
waiting for the user to discover it in a later mode.

## Law 5: Project type may emphasize different cards, but not different shells

Audition, Reel, Voice Over, Coaching Follow-Up, and SmartFill projects may
prioritize different next actions while still using one shared overview grammar.

## Law 6: The first landing should lead to work, not stall it

The overview should present clear mode entry and next steps instead of becoming
an informational dead end.

## Law 7: Direct-to-mode shortcuts are secondary

Future power-user shortcuts may skip overview intentionally, but the default
post-create landing should remain the prepared project overview.

## Law 8: Overview must preserve project truth, not guess it

If a seeded asset is missing, a script is unattached, or a VO session is not
ready, the overview should state that honestly.

## 7. Role of the First Landing Workspace

The first project workspace should help the user answer:

- what project is this
- what came in with it
- what state is it in
- what should I do next
- which deeper workspace should I enter now

It should not be:

- a generic Home clone
- a hidden diagnostics panel
- a blank editor shell with no explanation

## 8. Shared Overview Structure

The first serious overview should use one stable card-and-summary structure.

Recommended structure:

1. project identity header
2. health and status summary
3. primary work card or cards
4. seeded inputs summary
5. recent outputs or activity
6. secondary context sections

Recommended top-of-workspace grammar:

- project title
- project type
- primary status chip
- supporting activity chip where useful
- concise one-line summary

## 9. Header and Status Area

The header should summarize identity and current consequence quickly.

Recommended contents:

- project name
- project type
- template family or preset reference where useful
- primary status chip
- optional supporting chip
- optional current activity text

Examples:

- `Audition Project` + `Ready`
- `Voice Over Project` + `Needs Attention`
- `Reel Project` + `In Progress`

Important rule:

- header status must map to the shared status grammar, not invent a new
  per-project dialect

## 10. Primary Work Card

The overview should include one dominant card or action cluster that answers
what to do next.

Recommended examples:

- `Start Editing`
- `Open Voice Over Workspace`
- `Review Imported Takes`
- `Resolve Missing Source`
- `Continue Export Prep`

The dominant card should change with project type and current state.

Important rule:

- the primary work card should be derived from truthful project state, not only
  template type

## 11. Seeded Inputs Summary

The first landing must show what the project already contains.

Recommended seeded summary contents:

- adopted media count
- key source families
- attached scripts or supporting docs
- retained review attachments where relevant
- template scaffold summary

Examples:

- `4 adopted audition takes`
- `Script attached`
- `Review notes imported`
- `Slate slot empty`

Important rule:

- absence should be honest and actionable, not hidden behind an empty panel

## 12. Recent Outputs and Activity

Even new projects may have meaningful derived context.

Recommended contents:

- recent export or preview status later
- recent archive or restore status where relevant
- recent session or note activity for follow-up projects
- latest derived artifact summary if meaningful

Important rule:

- new empty projects should not fake activity; this section may compress when
  there is no history yet

## 13. Health and Diagnostics Summary

Overview should surface project health before the user commits to deeper work.

Recommended health presentation:

- one summary row near the top
- blocking banner when required
- short issue cards for actionable but non-blocking conditions

Examples:

- missing media required before edit
- VO input not configured
- review attachment expiring soon
- export profile incomplete

Important rule:

- health summaries should link to the relevant deeper panel or workspace, not
  attempt to explain every cause inline

## 14. Project-Type Emphasis Rules

Each project type should emphasize different overview cards while preserving the
same shell.

## 14.1 Audition

Emphasize:

- adopted take summary
- slate or opening structure readiness
- primary edit start action
- export readiness later

## 14.2 Reel

Emphasize:

- source sequence readiness
- clip grouping or sequence scaffold
- `Start Editing` as the likely primary action

## 14.3 Voice Over

Emphasize:

- attached script and cue readiness
- recording-route or session readiness
- `Open Voice Over Workspace` as the likely primary action

## 14.4 Coaching Follow-Up

Emphasize:

- retained notes and review summary
- follow-up media or retake context
- next step into review-aware project work

## 14.5 SmartFill Job

Emphasize:

- source and target readiness
- style or preset summary
- primary SmartFill job action

## 15. Handoff to Deeper Workspaces

The overview must act as a launch surface into real work.

Recommended handoff targets:

- Edit workspace
- Voice Over workspace
- review detail or attachment surfaces
- Export and Archive Center
- diagnostics or repair surfaces

Important rule:

- overview launches should feel like entering the next mode of the same project,
  not leaving the project behind

## 16. Relationship to Project Browser and Home

Home and Project Browser help the user choose a project.
Project Overview helps the user inhabit it.

Recommended rules:

- opening a project from Home or Project Browser lands in overview by default
- a newly created project should not bounce back to its launcher surface
- project overview should feel more specific and more actionable than either
  Home or Project Browser

## 17. Empty and Early-State Projects

Some projects will begin with little or no seeded material.

Recommended behavior:

- show template and type clearly
- show missing prerequisites honestly
- present one or two strong next actions
- avoid large empty grids or dead panels

Recommended examples:

- `No source media yet`
- `Attach a script to begin`
- `Import your first clip`

## 18. Inspector Relationship

The project overview may still use the shared right-side inspector, but the
center of the screen should carry the core orientation burden.

Recommended inspector role:

- deeper metadata
- provenance
- secondary actions
- structured diagnostics detail

Important rule:

- the overview body, not just the inspector, must explain first landing context

## 19. Phase Delivery

## Phase 1

- freeze project overview as the default first landing
- freeze shared overview structure and top-of-workspace grammar
- freeze project-type emphasis rules
- freeze mode handoff posture from overview

## Phase 2

- add richer recent-activity summaries
- add stronger suggestions for next action
- add more adaptive cards by project maturity

## Phase 3

- add power-user direct-to-mode shortcuts later
- add richer cross-workspace continuity later
- add deeper collaborative overview sections later

## 20. Final Recommendation

Lock this now:

- new projects land in a shared project overview by default
- overview shows identity, seeded context, health, and next actions
- project type changes emphasis, not shell identity
- deeper work starts through explicit handoff cards
- empty or degraded projects remain honest and actionable

If `STSDirector` gets this right now, the first in-project experience can feel
premium, prepared, and trustworthy instead of abrupt or vacant.

## 21. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Project_Asset_Browser_and_Source_Organization_Spec_v1.md`

Reason:

- the project entry and first landing are now defined, so the next unresolved
  seam is the in-project source browser itself: how adopted media, supporting
  docs, review attachments, and derived artifacts should be organized once the
  user enters serious project work

End of document.
