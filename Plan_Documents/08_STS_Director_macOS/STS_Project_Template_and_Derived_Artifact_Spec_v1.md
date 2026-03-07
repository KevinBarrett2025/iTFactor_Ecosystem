# STS Project Template and Derived Artifact Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `STSDirector` should handle:

- project templates
- default project scaffolds
- derived artifacts
- proxies, previews, exports, and archives
- artifact lineage and retention
- the difference between regenerable cache and retained output

It answers:

1. How new Mac projects should start
2. Why templates should be first-class
3. What kinds of derived artifacts the system should create
4. How derived artifacts should be stored, labeled, and cleaned up
5. How templates and artifacts should align with the media graph and project model
6. How the system can grow without creating media chaos

This is a product and systems-boundary spec.
It is not an implementation ticket list.

## 2. Core Decision

Recommendation:

- Make project templates a first-class part of `STSDirector`.
- Default new projects to template-driven starts instead of blank generic shells.
- Treat derived artifacts as explicit, typed, lineage-aware outputs of projects and render intents.
- Separate transient cache, working derivatives, review artifacts, delivery exports, and archives.
- Keep every derived artifact tied back to project, source asset, graph state, and output intent.

This is the correct way to keep the Mac product fast, professional, and trustworthy.

## 3. Why This Matters

Without templates:

- every new project starts from scratch
- users rebuild the same scaffolding manually
- project quality drifts
- onboarding is slower than it should be

Without a clear derived-artifact model:

- proxies mix with exports
- caches become mistaken for final outputs
- SmartFill outputs become detached from project truth
- preview and export trust collapses
- cleanup becomes destructive or unsafe

The right foundation is:

- template-guided starts
- typed artifact classes
- deterministic lineage
- explicit retention rules

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Project_and_Asset_Management_Spec_v1.md`
- `STS_Editor_Timeline_and_Tooling_Spec_v1.md`
- `STS_Media_Graph_and_Render_Contract_v1.md`
- `STS_SmartFill_Canonical_Extraction_Plan_v1.md`
- `STS_Voice_Over_Mode_Functional_Spec_v1.md`

It defines the operational middle layer:

- how a project begins
- how the project grows
- what artifacts the project emits
- which of those artifacts are temporary versus retained

## 5. Foundational Vocabulary

These terms should be locked now.

## 5.1 Project Template

A project template is a named starting blueprint for a new project.

It may define:

- project type
- workspace layout defaults
- graph scaffold
- default tracks
- output profiles
- tags
- checklist items
- review or export expectations

## 5.2 Template Preset

A template preset is a variation within a template family.

Examples:

- audition portrait
- audition horizontal
- short reel
- voice-over commercial read

## 5.3 Project Scaffold

A project scaffold is the initial structural state created from a template.

It may include:

- track layout
- marker lanes
- asset slots
- notes placeholders
- export profile assignments

## 5.4 Derived Artifact

A derived artifact is any non-source item created from project state, source assets, or graph operations.

Examples:

- thumbnail
- waveform
- review proxy
- SmartFill output
- PiP output
- preview render
- export render
- archive package
- transcript

## 5.5 Artifact Retention Class

An artifact retention class defines whether an artifact is:

- transient
- regenerable working output
- retained review output
- retained delivery output
- archive-critical

## 5.6 Artifact Recipe

An artifact recipe is the intent definition that can generate an artifact.

It references:

- source inputs
- graph state
- output profile
- render intent
- generation parameters

## 6. Product Laws

## Law 1: Templates beat blank starts

Blank projects may exist, but they should not be the default recommendation for most users.

## Law 2: A derived artifact is not a source asset

Generated outputs must never be confused with original media.

## Law 3: Every artifact needs lineage

Every artifact should be traceable back to:

- project
- source input(s)
- graph or project state version
- output intent
- generating tool or subsystem

## Law 4: Regenerable cache and retained output are different things

Do not store caches and user-meaningful deliverables under one vague category.

## Law 5: Templates should encode workflow, not just style

A good template should accelerate a real job, not only change the opening look of the UI.

## Law 6: Template choice must remain reversible where practical

Users should be able to evolve a project after creation without the template becoming a trap.

## Law 7: Artifact visibility should match user intent

Users should see meaningful outputs by default, not every temporary render helper the system creates.

## 7. Why Template-First Is Correct for STSDirector

The Mac product is not a generic empty-canvas editor.

Its core jobs are focused:

- audition assembly
- reel construction
- voice-over production
- coaching-session follow-up
- SmartFill finishing

Those workflows repeat.
That means the system should start prepared for them.

Template-first design improves:

- speed
- consistency
- onboarding
- export correctness
- future automation

## 8. Recommended Template Families

The first serious Mac foundation should support several template families.

## 8.1 Audition Template

Purpose:

- fast self-tape assembly and delivery

Recommended defaults:

- audition-oriented project tags
- source take bin
- slate slot
- simple primary video track scaffold
- optional SmartFill track readiness
- review proxy preset
- audition export presets

## 8.2 Reel Template

Purpose:

- sequence-based clip assembly for polished reel output

Recommended defaults:

- multiple clip-ready timeline scaffold
- title or card slot
- export preset family for reel deliverables
- notes area for selects and sequence rationale

## 8.3 Voice-Over Template

Purpose:

- VO recording, comping, and delivery

Recommended defaults:

- audio-forward track layout
- script panel expectation
- take comp bins
- waveform and transcript readiness
- delivery presets by audition type

## 8.4 Coaching Session Follow-Up Template

Purpose:

- convert a reviewed or coached session into a retained working project

Recommended defaults:

- session notes and markers import
- review proxy linkage
- quick retake or follow-up checklist area
- advisory comments preserved

## 8.5 SmartFill Job Template

Purpose:

- focused SmartFill work with clear before/after lineage

Recommended defaults:

- source slot
- output comparison view readiness
- style and render preset defaults
- export and share targets for SmartFill results

## 8.6 Advanced Blank Template

Purpose:

- give power users a low-opinion starting point

This should exist, but it should not be the first recommendation for most users.

## 9. Template Composition Model

Each template should be composed from reusable ingredients.

Recommended template ingredients:

- project type
- initial tag set
- workspace mode defaults
- graph scaffold
- default track inventory
- expected asset slots
- default output profiles
- review profile defaults
- note sections
- checklist prompts
- optional guide copy

This keeps templates maintainable instead of hard-coded as giant bespoke bundles.

## 10. Template Creation Flow

Recommended new-project flow:

1. choose template family
2. choose preset variant if relevant
3. name project
4. confirm source intake path
5. create scaffold

Optional advanced controls:

- output orientation
- aspect family
- delivery profile
- initial asset import

The goal should be fast but not opaque.

## 11. Template Application to Existing Projects

Recommendation:

- allow limited template-derived upgrades to existing projects
- do not promise arbitrary full template re-application in v1

Good safe examples:

- add missing export preset bundle
- add notes sections
- add standard marker lanes
- add optional track scaffold

Unsafe examples to avoid in v1:

- full destructive reshaping of an active complex project

## 12. Derived Artifact Taxonomy

The system should distinguish artifact families clearly.

## 12.1 Transient visual cache

Examples:

- thumbnails
- poster frames
- preview images
- scrub thumbnails

Properties:

- regenerable
- not user-meaningful on their own
- should be hidden from normal output views

## 12.2 Working derivatives

Examples:

- edit proxies
- waveform data
- conformed audio
- preview renders
- SmartFill comparison previews

Properties:

- often regenerable
- operationally important
- may be surfaced in diagnostics or project utilities

## 12.3 Retained review artifacts

Examples:

- review proxy clips
- review thumbnails
- shared comment packages later

Properties:

- user-meaningful
- share-scope aware
- retained longer than transient cache

## 12.4 Retained creative outputs

Examples:

- SmartFill chosen output
- PiP chosen output
- voice-over comp output
- approved still or title graphic derivatives

Properties:

- often meaningful within the project
- may become new selectable ingredients in the edit workflow

## 12.5 Delivery exports

Examples:

- audition delivery export
- reel export
- VO delivery export
- share copy

Properties:

- user-facing deliverables
- explicitly versioned and preserved

## 12.6 Archive artifacts

Examples:

- project archive bundle
- manifest package
- restore aid artifacts

Properties:

- preservation-oriented
- not casual browse media

## 13. Derived Artifact Identity Model

Every artifact should include at minimum:

- `artifactID`
- `artifactKind`
- `projectID`
- `sourceAssetRefs`
- `sourceGraphVersion`
- `renderIntent`
- `outputProfileID`
- `generatorKind`
- `retentionClass`
- `visibilityClass`
- `createdAt`
- `checksum`
- `storageRef`
- `status`

Recommended statuses:

- `queued`
- `generating`
- `ready`
- `stale`
- `failed`
- `purged`

Recommended generator kinds:

- `thumbnailer`
- `proxyGenerator`
- `smartFillRenderer`
- `pipRenderer`
- `editorExporter`
- `voiceOverExporter`
- future `analysisPipeline`

## 14. Artifact Lineage Rules

Every artifact should answer:

- which source assets produced this
- which project produced this
- which template family the project started from
- which graph version or recipe produced this
- whether it can be regenerated
- whether it has been superseded

This is mandatory for trust and cleanup.

## 15. Artifact Invalidation Rules

Artifacts should become `stale` when material inputs change.

Examples:

- source asset changed or was replaced
- graph edit changed
- export profile changed
- SmartFill style parameters changed
- voice-over comp changed

Not every stale artifact must be deleted immediately.
But the system must know that it is stale.

## 16. Storage and Visibility Rules

Recommendation:

- transient cache lives in app-controlled cache storage
- working derivatives live in managed project support storage
- retained review artifacts live in share-aware retained storage
- delivery exports live in export destinations with project linkage
- archive artifacts live in explicit archive storage

Users should normally browse:

- source assets
- meaningful retained outputs
- exports

Users should not normally browse:

- raw cache directories
- intermediate helpers
- transient thumbnails as if they were media choices

## 17. UI Recommendations in STSDirector

The Mac app should expose templates and artifacts intentionally.

Recommended template surfaces:

- Home quick-start cards
- New Project sheet
- project-type-specific creation flows

Recommended artifact surfaces:

- source vs derived toggle in asset browser
- output panel for exports and retained creative outputs
- diagnostics or utilities pane for caches and stale derivatives

## 18. Smart Defaults by Template Family

Templates should preload the right artifact expectations.

Examples:

### Audition template

- review proxy preset
- standard thumbnail set
- audition export presets
- optional SmartFill preview artifact rules

### Reel template

- higher-fidelity preview policy
- title-card derivative readiness
- reel export preset family

### Voice-over template

- waveform and transcript generation readiness
- audio delivery presets
- comp review outputs

### Coaching follow-up template

- shared review linkage
- notes and advisory import
- quick retained review proxy

### SmartFill template

- side-by-side preview derivatives
- selectable final retained output

## 19. Preview, Export, and Trust

This spec must obey the media-graph contract.

That means:

- derived preview artifacts should be tied to explicit render intents
- export artifacts should use explicit output profiles
- retained creative outputs should reference the graph state that made them

If a preview artifact and an export artifact disagree materially, the issue is in graph or recipe truth, not in whether the artifact model exists.

## 20. Cleanup and Purge Policy

The system should support targeted cleanup actions:

- purge transient cache
- rebuild working derivatives
- remove stale review artifacts after retention windows
- keep delivery exports unless explicitly removed
- preserve archive-critical artifacts until archive deletion

Do not present one vague cleanup command that risks user-meaningful media.

## 21. Sharing and Permission Implications

Artifact sharing should remain explicit.

Rules:

- review artifacts may be share-scoped
- delivery exports may be externalized
- transient cache should never be treated as share content
- retained creative outputs may stay owner-private unless explicitly shared

Importantly:

- promoting a retained review artifact into a project does not automatically make all later derived outputs shared

## 22. Future Seams

This model should leave room for future additions such as:

- transcript artifacts
- AI-generated note summaries
- auto-select suggestions
- caption packages
- social-preview derivatives for future network products
- spatial or 3D preview artifacts later

Do not build those now.
Do build the artifact taxonomy so they fit later.

## 23. Phase Recommendation

## Phase PT0. Template law and artifact taxonomy

Deliver:

- template family definitions
- artifact class definitions
- retention and visibility rules

## Phase PT1. Practical template-driven project creation

Deliver:

- New Project template chooser
- scaffold generation
- core built-in templates

## Phase PT2. Artifact lineage and utilities

Deliver:

- stale detection
- artifact browser distinctions
- purge and regenerate utilities

## Phase PT3. Richer template and automation support

Deliver:

- template variants
- smarter preset bundles
- future AI-assisted project starts later

## 24. Decisions To Lock Now

1. `STSDirector` should be template-first for most new projects.
2. Derived artifacts must be typed, lineage-aware, and distinct from source assets.
3. Regenerable cache, retained review output, retained creative output, delivery export, and archive artifacts are separate classes.
4. Template composition should be modular, not hard-coded as giant bespoke project blobs.
5. Users should browse meaningful outputs by default, not raw cache internals.
6. Artifact invalidation and stale state are first-class concepts.
7. Cleanup must be targeted and safe, never vague and destructive.
8. Future AI or social-facing derivatives should plug into this taxonomy later instead of inventing a parallel artifact model.

## 25. Recommended Next Documents

After this spec, the highest-value adjacent documents are:

1. `04_Realtime/STS_Session_Invite_and_Presence_Model.md`
2. `11_Test_Strategy/STS_Realtime_Session_Test_Harness_Plan.md`
3. `08_STS_Director_macOS/STS_Import_and_Reference_Media_Mode_Spec.md`

