# STS Script and Document Library Interaction Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how `Scripts` and `Documents` should behave as resource
surfaces inside `STSDirector` `Library` mode.

It answers:

1. What the `Scripts` destination is for versus what the `Documents`
   destination is for
2. How canonical script truth differs from supporting-document truth
3. How these surfaces differ from project attachments, inbox items, and package
   payloads
4. Which rows, filters, inspectors, and actions they need first
5. How resources should hand off into project, session, package, and review
   workflows
6. How these surfaces can scale without becoming Finder-style file browsers or
   dumping grounds for every text artifact

This is the interaction contract for script and document resource surfaces.
It is not a storage-engine schema or editor implementation spec.

## 2. Core Decision

Recommendation:

- Build `Scripts` and `Documents` as separate typed destinations inside
  `Library` mode.
- Treat `Scripts` as the home of canonical, versioned script resources.
- Treat `Documents` as the home of typed supporting companions such as prep
  docs, cue sheets, note bundles, and reference documents.
- Keep project attachment explicit and lineage-preserving.
- Keep package arrival explicit about scope and intent instead of silently
  materializing package contents as new canonical library truth.
- Let both surfaces preview, inspect, and attach resources without pretending
  they are raw local files.

This is the correct Apple-grade foundation:

- script truth stays stable
- supporting documents stay useful but bounded
- package imports remain honest
- project work gains reusable resources without losing provenance

## 3. Why This Matters

Without a typed contract here, the Mac app will drift toward one confusing
resource blob:

- scripts, sides, notes, cue sheets, handoff bundles, and random imports all
  shown as generic files
- project attachments mistaken for reusable canonical resources
- package payloads landing as silent replacements for working documents
- script editing rules weakened because the browser cannot tell what is
  live-significant

That failure mode creates:

- broken line between canonical script truth and companion material
- unclear project provenance
- ambiguous search results
- weak attachment and package behavior

The right model is:

- one script surface for versioned script truth
- one document surface for typed companion truth
- explicit attachment and handoff rules between them

## 4. Product Role in the Ecosystem

This document sits between:

- `05_Script_and_Teleprompter/STS_Script_and_Teleprompter_Domain_Spec_v1.md`
- `05_Script_and_Teleprompter/STS_Script_Packaging_and_Distribution_Policy_v1.md`
- `09_STS_Capture_iOS_iPadOS/STS_Script_and_Doc_Presentation_Spec_v1.md`
- `08_STS_Director_macOS/STS_Library_Mode_Information_Architecture_v1.md`
- `08_STS_Director_macOS/STS_Home_and_Project_Browser_Interaction_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Detail_Inspector_Grammar_v1.md`
- `08_STS_Director_macOS/STS_Project_and_Asset_Management_Spec_v1.md`
- `03_Media_Library/STS_Review_Artifact_Retention_and_Project_Handoff_Policy_v1.md`

It turns those domain and policy rules into concrete resource-surface behavior:

- what each destination lists
- what each selection means
- how resources attach into projects and sessions
- how package-sourced material is represented honestly

## 5. Foundational Vocabulary

## 5.1 Script resource

A canonical script record with stable identity and version lineage.

## 5.2 Document resource

A non-script supporting resource with typed purpose and explicit relation to
project, session, review, or package workflows.

## 5.3 Companion document

A typed supporting document that travels with or beside a script package without
silently changing script text.

Examples:

- `prepDoc`
- `sessionDoc`
- `cueSheet`
- `coachNoteBundle`
- `presentationPreset`

## 5.4 Resource attachment

An explicit relationship that binds a script or document resource to a project,
session, review scope, or package.

## 5.5 Project-local derivative

A working copy, draft, or attached artifact used inside a project while
retaining lineage to the source resource or package.

## 5.6 Package-sourced resource

A script or document that arrived through a session, handoff, or delivery
package and carries package scope plus historical lineage.

## 6. Product Laws

## Law 1: Script truth and document truth stay separate

Scripts drive line progression and bound-session identity.
Documents provide reference, notes, or companion context.

## Law 2: Scripts and Documents are not generic files

Both surfaces should present typed metadata, version, scope, and relationships
rather than raw path-first browsing.

## Law 3: Attachment must preserve lineage

Attaching a script or document to a project or session should not erase where it
came from or what version was used.

## Law 4: Package arrival does not silently become canonical truth

Imported package material must remain explicit about its originating package,
scope, and staleness.

## Law 5: Live-significant script mutation stays governed

Browsing or previewing scripts from `Library` mode must not quietly rewrite
active session truth.

## Law 6: Supporting documents remain bounded companions

Documents may aid prep, review, recording, and delivery, but they do not become
the line-driving truth model.

## Law 7: Search and row grammar stay type-aware

Users should always be able to tell whether they are looking at a script, a
supporting document, a project-local derivative, or a package-sourced artifact.

## Law 8: Resource discovery and resource execution are different jobs

`Library` mode helps the user find and attach resources.
Editing, recording, live presentation, and package execution still happen in the
correct deeper surface.

## 7. Scripts Destination

## 7.1 Primary job

The `Scripts` destination should let the user answer:

- what canonical scripts exist
- which revision is current
- where a script is in use
- whether it is ready for attachment, packaging, or session binding

## 7.2 What the list should show

Recommended row fields:

- script title
- family or role context
- current visible revision
- primary status or readiness chip
- optional usage or package-supporting chip
- last updated metadata

Recommended first script statuses:

- `Ready`
- `Needs Review`
- `Bound`
- `Archived`

Local supporting labels later may include:

- `Session Package Current`
- `Project Draft Exists`
- `Stale Package`

## 7.3 Recommended first filters

- status
- family or role
- bound versus unbound
- recently used

Reserve later:

- project usage count
- package readiness
- language

## 7.4 Script actions

Recommended default actions:

- preview
- inspect revision history
- compare versions later
- attach to project
- prepare package
- reveal related sessions or projects later

Important rules:

- `Create Draft` or other editing actions must be explicit
- no silent overwrite of canonical current revision
- live-bound script changes must respect governed editing rules from the script
  domain spec

## 7.5 Script inspector

The inspector should emphasize:

- identity
- current revision and lineage
- current usage context
- package validity or staleness where relevant
- safe next actions

It should not become:

- a full text editor
- a live-session command rail
- a generic metadata dump

## 8. Documents Destination

## 8.1 Primary job

The `Documents` destination should let the user answer:

- which supporting resources exist
- what class each one is
- where it is attached
- whether it is reusable, package-scoped, or project-local

## 8.2 Document classes

Recommended first serious document classes:

- `prepDoc`
- `sessionDoc`
- `cueSheet`
- `coachNoteBundle`
- `referenceDoc`
- `presentationPreset`

Future classes may expand, but each document should declare a type instead of
pretending all supporting material is equivalent.

## 8.3 What the list should show

Recommended row fields:

- document title
- document class
- scope or relation summary
- attachment or usage state
- last updated metadata
- optional package or project chip

Recommended first document states:

- `Reusable`
- `Attached`
- `Package Scoped`
- `Archived`

## 8.4 Recommended first filters

- document class
- attachment state
- project-related versus reusable
- recently updated

Reserve later:

- package source
- reviewer visibility
- author

## 8.5 Document actions

Recommended default actions:

- preview
- attach to project
- include in package
- reveal related script or project
- duplicate as project-local derivative

Important rules:

- attaching a document should not silently change its reusable source record
- package-scoped documents should remain visibly package-scoped until explicitly
  adopted elsewhere
- document actions must preserve type identity

## 8.6 Document inspector

The inspector should emphasize:

- identity
- document class
- relationship to script, session, project, or package
- visibility scope where relevant
- next actions

It should not become:

- an arbitrary local file browser
- a hidden permissions console
- a substitute for project-local notes editing

## 9. Relationship to Projects

Project work uses scripts and documents, but projects should not erase their
stronger resource identities.

Recommended rules:

- attaching a script to a project should preserve `scriptID` and version lineage
- project-local working copies must remain visibly derivative
- attaching a document should preserve its class and source relationship
- project views may expose attached resources, but `Library` should remain the
  reusable cross-project discovery surface

Important rule:

- a project attachment is a relationship, not a new anonymous file by default

## 10. Relationship to Packages

Packages may contain scripts and documents, but resource surfaces should present
their package origin honestly.

Recommended rules:

- package-sourced scripts should show package lineage and validity state
- package-sourced documents should remain typed companions, not generic imports
- handoff packages should land as project documents or review attachments first
  when policy says so
- package staleness should be visible when current binding or companion truth
  has moved on

Do not:

- auto-promote package payloads into canonical current script truth
- hide whether a document is package-scoped or reusable

## 11. Relationship to Shared Review and Permissions

Shared review can expose scripts and documents selectively, but the review
surface should not equal the full resource library.

Recommended rules:

- external review access remains scoped and revocable
- reviewer-visible resources should show review scope, not imply full library
  authority
- review attachment and project attachment remain different relationships
- private reusable resources may exist without ever being review-visible

## 12. Search, Selection, and Empty States

These surfaces should stay calm and type-aware even when sparse.

Recommended rules:

- search is scoped by destination first
- rows use distinct script and document grammar
- empty states should explain what kind of resource belongs here
- selection should open family-appropriate inspector content, not one generic
  panel

Recommended empty-state examples:

- `No scripts yet`
- `Create or import a script resource`
- `No supporting documents yet`
- `Prep docs, cue sheets, and note bundles will appear here`

## 13. Editing and Mutation Safety

`Library` mode may lead into editing flows, but it should not blur browsing and
mutation.

Recommended rules:

- resource editing actions are explicit
- current live-significant script revisions should warn or defer when editing is
  unsafe
- document duplication should be preferred over silent in-place mutation when
  project-specific divergence is intended
- drafts and derivatives should declare their relationship to source truth

## 14. Phase Delivery

## Phase 1

- freeze Scripts and Documents as separate destinations
- freeze row grammar, filters, and inspector posture
- freeze attachment and package-origin rules

## Phase 2

- add richer usage summaries
- add compare and version-history depth
- add better grouped package and review visibility

## Phase 3

- add smarter relationships and suggestions later
- add deeper edit handoff cues later
- add richer reusable-resource governance later

## 15. Final Recommendation

Lock this now:

- `Scripts` and `Documents` are separate typed resource surfaces
- scripts carry stronger canonical version truth
- documents carry typed companion or reference truth
- project and review attachment preserve lineage
- package-sourced material stays explicit about origin and staleness
- `Library` mode discovery must not weaken governed editing and binding rules

If `STSDirector` gets this right now, reusable writing and reference resources
can become powerful without turning into ambiguous files or destabilizing live
script truth.

## 16. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Shared_Review_Browser_and_Attachment_Spec_v1.md`

Reason:

- the `Library` shell and resource surfaces are now defined, so the next
  unresolved seam is the `Shared Review` destination: how review artifacts are
  browsed, scoped, attached, and escalated into project work without blurring
  owner source truth or project source truth

End of document.
