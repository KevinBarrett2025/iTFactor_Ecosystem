# STS Project Creation Entry and Template Selection Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `STSDirector` should create new projects from Home,
owner intake, Project Browser, and other entry points, and how template choice,
naming, and first-workspace landing should behave.

It answers:

1. Which entry points should lead into project creation
2. How template family and preset selection should be presented
3. How the app should prefill project type, name, and source context
4. When blank starts should appear versus template-first recommendations
5. What should happen immediately after project creation succeeds
6. How creation can feel fast and calm without becoming opaque or over-automated

This is the interaction contract for project creation entry.
It is not a persistence-schema or window-layout implementation plan.

## 2. Core Decision

Recommendation:

- Treat project creation as one shared entry flow with context-aware prefills,
  not as separate bespoke dialogs per surface.
- Start from template family first, then refine with a preset or advanced
  controls only where needed.
- Let Home, intake, and Project Browser all open the same core creation model
  while carrying different context into it.
- Make project type suggestion and naming helpful but overridable.
- Land the user into a meaningful first workspace immediately after creation,
  especially when source media or review context already exists.
- Keep an advanced blank option available, but never as the primary default.

This is the correct Apple-grade foundation:

- templates remain first-class
- entry feels coherent across the app
- context is preserved
- new projects open with intent instead of emptiness

## 3. Why This Matters

Without a shared creation-entry contract, the Mac app will fracture into several
inconsistent starts:

- Home creates one kind of project
- intake uses another flow
- Project Browser offers a generic blank dialog
- templates appear only in some places

That failure mode creates:

- project types chosen too late or inconsistently
- weak template usage
- naming drift
- confusing first landings after creation

The right model is:

- one creation language
- context-aware defaults
- explicit template choice
- predictable post-create landing

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Project_Template_and_Derived_Artifact_Spec_v1.md`
- `08_STS_Director_macOS/STS_Owner_Library_to_Project_Intake_Transitions_Spec_v1.md`
- `08_STS_Director_macOS/STS_Home_and_Project_Browser_Interaction_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Detail_Inspector_Grammar_v1.md`

It turns template and project laws into a user-visible beginning:

- how creation starts
- how context influences defaults
- what the user chooses explicitly
- where the user lands after creation

## 5. Foundational Vocabulary

## 5.1 Creation entry point

The surface from which a project-creation flow begins.

Recommended first entry points:

- `Home`
- `Project Browser`
- `Ready for Project`
- `Shared Review` later where justified

## 5.2 Creation context

The preexisting information that should shape defaults.

Examples:

- selected project-ready intake items
- review attachment context
- recent session metadata
- chosen project type shortcut from Home

## 5.3 Template family

The top-level workflow-oriented project blueprint.

Examples:

- `Audition`
- `Reel`
- `Voice Over`
- `Coaching Follow-Up`
- `SmartFill Job`

## 5.4 Template preset

A more specific variation inside a template family.

## 5.5 First workspace landing

The first meaningful project surface opened immediately after creation.

## 6. Product Laws

## Law 1: Project creation is one product flow

Context may differ, but the core creation model should not fragment by entry
surface.

## Law 2: Template-first remains the default posture

Blank starts may exist for advanced users, but they should not displace template
recommendations for common workflows.

## Law 3: Context should prefill, not silently decide

The app may suggest project type, name, and template, but the user should still
understand what is being created.

## Law 4: Creation should respect the initiating job

A project created from project-ready media should feel different from a project
created from an empty Home shortcut because the initial context is different.

## Law 5: First landing should be useful immediately

The user should arrive in a workspace that makes sense for the created project
and its available assets.

## Law 6: Project type suggestion should be helpful, not rigid

The app may infer likely types from context, but users must be able to override
them when the guess is wrong.

## Law 7: Naming should preserve clarity and momentum

Creation should offer a strong default name when context exists, without forcing
generic clutter like `Untitled Project 7`.

## Law 8: Creation is not ingest

If source media is not yet project-ready, creation should not pretend otherwise
or bypass intake truth.

## 7. Recommended Entry Points

The first serious Mac foundation should support these entry points.

## 7.1 Home

Use when:

- user wants to start new work intentionally
- user chooses a template shortcut
- user starts from a suggestion or pinned action later

Recommended Home actions:

- `New Project`
- template-family quick starts later

## 7.2 Project Browser

Use when:

- user wants a durable creation entry from project navigation
- user is already operating in project-management mode

Recommended action:

- `Create Project`

## 7.3 Ready for Project

Use when:

- one or more intake items are fully materialized
- user is ready to organize them into active work

Recommended action:

- `Create Project`

Important rule:

- this is the strongest context-aware creation entry because project-ready media
  already exists

## 7.4 Shared Review later

Use only when:

- review attachment is serious enough to warrant a new project shell
- review context should seed a follow-up workflow

This should remain secondary to intake and Home in the first serious version.

## 8. Shared Core Flow

The first serious creation flow should use a stable structure:

1. choose or confirm project type
2. choose template family
3. choose preset if relevant
4. review prefills and optional source context
5. confirm name
6. create project
7. land in the first meaningful workspace

Important rule:

- the flow may compress when defaults are obvious, but the underlying structure
  should remain consistent

## 9. Context-Aware Prefill Rules

Creation should carry context forward, not force the user to restate what the
app already knows.

Recommended prefills:

- project type suggestion from selected media or review context
- initial template family suggestion
- suggested name from session, role, take set, or source date
- source count and summary
- default landing mode

Examples:

- audition takes selected in intake suggest `Audition`
- VO-ready assets suggest `Voice Over`
- a retained coached session may suggest `Coaching Follow-Up`

Important rule:

- suggestions must remain editable

## 10. Template Family and Preset Selection

The user should understand workflow intent before they choose fine detail.

Recommended first family list:

- `Audition`
- `Reel`
- `Voice Over`
- `Coaching Follow-Up`
- `SmartFill Job`
- `Advanced Blank`

Recommended preset behavior:

- presets appear only when they help meaningfully
- preset labels should describe workflow outcome, not internal implementation
- preset choice should preview what kind of scaffold will be created

Examples:

- `Audition Portrait`
- `Audition Horizontal`
- `Commercial VO Read`
- `Short Reel Assembly`

## 11. Naming Model

Naming should feel fast and intentional.

Recommended default naming inputs:

- session title
- role or script reference
- selected take or collection label
- date where useful

Recommended rules:

- prefill a name when context is strong
- avoid generic meaningless untitled names by default
- allow instant rename before or after creation
- preserve source-derived context without making names overly long

## 12. Source Context Presentation

When creation starts from project-ready items, the flow should show what will be
seeded into the new project.

Recommended visible summary:

- number of items
- source family summary
- originating session or set when meaningful
- landing class as `projectManagedSource`

Do not:

- hide seeded source context behind an advanced disclosure
- imply that non-ready items are entering the project

## 13. First Workspace Landing

Post-create landing should match project intent and available context.

Recommended first landings:

- `Audition`: project overview or edit-ready source workspace
- `Reel`: project overview or sequence-focused workspace
- `Voice Over`: VO session-ready workspace
- `Coaching Follow-Up`: notes/review-aware project overview
- `SmartFill Job`: SmartFill-focused workspace

Recommended rule:

- if the project was seeded from project-ready media, the first landing should
  make those seeded items visible immediately

## 14. Relationship to Home and Project Browser

These surfaces should start creation differently, but not define different kinds
of projects.

Recommended rules:

- Home may offer faster template-first starts
- Project Browser may offer a more operational `Create Project` entry
- both should converge into the same core creation flow
- completed creation should return the user into the created project, not back
  into the launcher surface unless they cancel

## 15. Relationship to Intake

Intake is the strongest context-rich creation path.

Recommended rules:

- project-ready items should prefill template suggestions and naming
- batch-created projects should preserve per-item lineage
- existing-project assignment remains separate from create-new
- creation from intake should immediately resolve those items as adopted

Important rule:

- creation should only be offered when the relevant intake items are truly
  project-ready

## 16. Advanced Blank Path

Power users may need a low-opinion path, but it should stay secondary.

Recommended rules:

- `Advanced Blank` remains visible but de-emphasized
- blank creation should still require explicit project type
- blank projects still land in a meaningful initial workspace

Important rule:

- blank should not become the accidental default because it is easier to
  implement

## 17. Empty, Cancel, and Recovery States

Creation should fail gracefully without leaving confusing residue.

Recommended rules:

- cancel returns to the initiating surface cleanly
- partial creation should not leave ghost projects
- if source context changes before confirmation, the user should see that clearly
- if project creation fails technically later, the message should explain whether
  the template, naming, or seeded media step was affected

## 18. Phase Delivery

## Phase 1

- freeze shared creation flow structure
- freeze entry-point behavior for Home, Projects, and intake
- freeze template-family-first posture
- freeze first-workspace landing expectations

## Phase 2

- add smarter suggestions and richer preset previews
- add deeper source-aware naming help
- add stronger follow-up project recommendations

## Phase 3

- add richer multi-step creation for advanced workflows later
- add more adaptive template guidance later
- add collaborative or delegated creation paths later

## 19. Final Recommendation

Lock this now:

- project creation is one shared flow across entry points
- templates remain first-class
- context-aware prefills help but do not silently decide
- intake-created projects preserve seeded source context
- first landing must feel immediately useful
- advanced blank remains secondary

If `STSDirector` gets this right now, new projects can start quickly without
becoming vague, inconsistent, or template-averse.

## 20. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Project_Overview_and_First_Landing_Workspace_Spec_v1.md`

Reason:

- project creation entry is now defined, so the next unresolved seam is the
  first in-project experience itself: what the newly created project overview
  should show, how seeded media and status should appear, and how the user
  should branch into edit, review, Voice Over, or export work from that first
  landing

End of document.
