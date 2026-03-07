# STS Project Asset Inspector and Batch Action Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how selection, inspector depth, and batch-safe actions
should work inside the `STSDirector` project asset browser across source,
review attachments, supporting documents, and derived artifacts.

It answers:

1. How nothing selected, single selection, and multi-selection should behave
2. Which inspector sections and actions should differ by asset class
3. Which actions are safe, meaning-changing, or risky in project asset context
4. How promotion, detach, insert, reveal, and review actions should be grouped
5. Which batch actions should exist first and which should be deferred
6. How the project asset browser can stay powerful without becoming a dangerous
   bulk-edit surface

This is the interaction contract for project asset selection and action depth.
It is not a command-handler or implementation task file.

## 2. Core Decision

Recommendation:

- Make single selection the primary project-asset interaction mode.
- Use the shared inspector grammar, but specialize actions and emphasis by asset
  class.
- Keep multi-selection limited to safe, low-ambiguity actions in the first
  serious version.
- Separate `insert`, `reveal`, `promote`, `detach`, `review`, and `regenerate`
  actions by safety tier and asset class.
- Never let mixed-class batch actions imply a hidden class conversion or project
  meaning change.
- Keep dangerous operations explicit, context-rich, and easy to back out of
  where possible.

This is the correct Apple-grade foundation:

- single-item work is rich and predictable
- batch behavior is safe and honest
- project meaning does not change accidentally
- the inspector stays useful rather than chaotic

## 3. Why This Matters

Without a dedicated project-asset action model, the browser will drift into one
of two bad shapes:

- a thin browser with inconsistent ad hoc context menus and little inspector
  value
- an overloaded bulk-action surface that lets users promote, detach, or insert
  the wrong things without clear consequences

That failure mode creates:

- mixed-class ambiguity
- accidental source-class changes
- unsafe review promotion
- weak inspector muscle memory

The right model is:

- one primary single-selection path
- limited safe batch actions first
- asset-class-aware action rules
- clear safety separation

## 4. Product Role in the Ecosystem

This document sits between:

- `08_STS_Director_macOS/STS_Project_Detail_Inspector_Grammar_v1.md`
- `08_STS_Director_macOS/STS_Project_Asset_Browser_and_Source_Organization_Spec_v1.md`
- `03_Media_Library/STS_Project_Ingest_Defaults_and_Promotion_Rules_v1.md`
- `08_STS_Director_macOS/STS_Editor_Timeline_and_Tooling_Spec_v1.md`
- `08_STS_Director_macOS/STS_Project_Diagnostics_and_Health_Surface_Spec_v1.md`

It turns browser organization into concrete interaction behavior:

- what selection means
- what the inspector emphasizes
- what actions are allowed
- how batch behavior stays safe

## 5. Foundational Vocabulary

## 5.1 Asset selection state

The current selection mode for the project asset browser.

Recommended first states:

- `noneSelected`
- `singleSelected`
- `multiSelected`

## 5.2 Shared safe action

An action that can be applied consistently across a homogeneous or compatible
multi-selection without changing project meaning dangerously.

## 5.3 Meaning-changing action

An action that changes asset class, workflow role, or project meaning.

## 5.4 Risky action

An action that removes, detaches, or otherwise changes project availability in a
way that needs stronger confirmation.

## 5.5 Mixed-class selection

A selection containing more than one project asset class or materially different
action capabilities.

## 6. Product Laws

## Law 1: Single selection is the default power path

The best asset detail and action experience should be built around one selected
item at a time.

## Law 2: Nothing selected still needs a useful inspector

The user should see project-section context and suggested next steps instead of
an empty sidebar.

## Law 3: Mixed-class selection should narrow batch power

When the selected set mixes source, review, documents, or derived items, the
allowed actions should contract rather than guess at meaning.

## Law 4: Promotion and detach are never casual batch defaults

Meaning-changing and risky actions require clearer context than simple safe
batch commands.

## Law 5: Inspector actions must reinforce asset class

A source item, review attachment, document, and derived artifact should not
offer the same action stack by default.

## Law 6: Insert-style actions belong only where workflow meaning is honest

If an item is not timeline-ready or mode-appropriate, the inspector should say
that plainly instead of pretending all items are insertable.

## Law 7: Batch actions should preserve project truth

Grouping actions must not hide whether selected items are adopted source,
attachments, supporting docs, or derivatives.

## Law 8: Diagnostics and action should cooperate

If a selected item is degraded or blocked, the inspector must explain why and
route toward the correct repair, promotion, or reveal path.

## 7. Selection States

The browser should behave predictably across three stable selection modes.

## 7.1 Nothing selected

Recommended inspector contents:

- current project-section summary
- visible filter or organization summary
- project health summary if relevant
- common safe next actions

Examples:

- `Source` section summary
- current count of review attachments
- quick import or attach actions where appropriate

Important rule:

- no-selection inspector should summarize the current browser context, not the
  whole project overview again

## 7.2 Single selection

This is the primary intended mode.

Recommended behavior:

- full inspector grammar available
- asset-class-specific actions visible
- provenance and diagnostics available
- strongest next-action guidance

## 7.3 Multi-selection

Recommended early behavior:

- compact batch summary
- count by class where useful
- safe shared actions only
- explicit contraction of risky or ambiguous actions

Do not:

- expose freeform mixed-metadata editing
- allow silent class conversion for selected sets
- offer complex mixed promotion in the first serious version

## 8. Shared Inspector Section Order in Asset Context

Project-asset selection should still follow the shared inspector grammar:

1. identity
2. status
3. context
4. controls when lawful
5. provenance
6. health or diagnostics
7. actions

Important rule:

- the section order stays stable even when the content depth changes by asset
  class

## 9. Asset-Class Inspector Emphasis

## 9.1 Source

Emphasize:

- identity and media family
- project readiness and usage
- provenance and import lane
- safe insert or reveal actions

Typical actions:

- `Insert to Timeline`
- `Reveal in Project`
- `Open in Editor`
- `Open in Voice Over` where relevant

## 9.2 Review attachment

Emphasize:

- review scope
- project relationship
- note or marker context
- promotion path

Typical actions:

- `Open Review Detail`
- `Reveal Linked Context`
- `Promote to Editable Source`
- `Detach from Project` later

## 9.3 Supporting document

Emphasize:

- document class
- related workflow role
- attachment context
- visibility into attached script or cue relevance

Typical actions:

- `Open`
- `Reveal Related Asset`
- `Use in Workspace`
- `Duplicate` later

## 9.4 Derived artifact

Emphasize:

- lineage
- generation state
- permitted usage
- source relationship

Typical actions:

- `Preview`
- `Reveal Source`
- `Regenerate` where lawful
- `Use Result` where product rules allow

## 10. Safety Tiers for Project Asset Actions

The project asset browser should use stable safety groupings.

## 10.1 `primarySafe`

Examples:

- preview
- open
- reveal in project
- open in editor
- open in Voice Over
- reveal source

## 10.2 `secondarySafe`

Examples:

- favorite or tag later
- copy summary
- reveal related context
- open review detail

## 10.3 `meaningChanging`

Examples:

- promote to editable source
- regenerate a derived working result when it changes current working state
- use a result in a deeper workflow when it changes workflow meaning

## 10.4 `destructiveOrRisky`

Examples:

- detach from project
- remove from project later
- discard generated result where not easily recoverable

Important rule:

- `meaningChanging` and `destructiveOrRisky` actions should never appear as the
  most prominent batch command in the first serious version

## 11. Single-Selection Action Model

Single selection should expose the richest action set.

Recommended rules:

- one dominant primary-safe action at most
- one or two supporting safe actions nearby
- meaning-changing actions separated visually
- risky actions isolated and confirmation-backed

Examples:

- source item: primary action `Insert to Timeline`
- review attachment: primary action `Open Review Detail`
- document: primary action `Open`
- derived artifact: primary action `Preview`

## 12. Batch Action Model

The first serious version should keep batch actions intentionally narrow.

Recommended safe batch actions:

- reveal selected in browser context later
- add tags or favorites later
- assign to lightweight collections later
- bulk open or preview only when the behavior is obvious

Recommended deferred or limited batch actions:

- promote multiple review attachments to source
- detach mixed review attachments
- regenerate large mixed derived selections
- insert mixed selections directly into timeline

Important rule:

- batch actions should be enabled only when the selected items share compatible
  semantics

## 13. Mixed-Class Selection Rules

The browser should contract action power when selection becomes semantically
unclear.

Recommended behavior:

- show compact summary such as `3 source items, 1 document`
- expose safe shared actions only
- explain why stronger actions are unavailable

Do not:

- silently ignore incompatible selected items
- pretend the selection is homogeneous when it is not

## 14. Promotion and Detach Rules

These are the most important meaning-changing and risky actions in project asset
context.

Recommended rules:

- promotion should be single-selection first
- promotion must explain source lineage and resulting class change
- detach should name what project context will be lost
- batch promotion or detach should remain deferred unless the set is obviously
  homogeneous and policy-safe

Important rule:

- review attachment promotion must still obey the ingest defaults and promotion
  rules already defined elsewhere

## 15. Insert and Use-in-Workflow Rules

Not every project asset belongs in every deeper workspace.

Recommended rules:

- source media may insert into timeline where compatible
- VO-compatible audio may open into Voice Over context
- documents may route into reading or support surfaces instead of timeline
- review attachments may route into review or promotion flows, not direct edit by
  default
- derived artifacts may preview or reveal source before any deeper use

## 16. Diagnostics and Disabled Actions

The inspector should explain unavailable actions clearly.

Recommended examples:

- `Cannot insert: review attachment is not project source`
- `Cannot promote: backing source unavailable`
- `Cannot detach: item required by active workflow` later where justified

Important rule:

- disabled actions must carry reason text, not silent inert controls

## 17. Relationship to Preview and Timeline Selection

The browser should cooperate with deeper workspaces without merging into them.

Recommended rules:

- browser selection may reveal preview context
- timeline selection should not silently overwrite browser selection meaning
- asset inspector should remain about project asset truth, not clip-instance
  timeline state, unless the user is explicitly in an editor clip-selection
  context

## 18. Empty-State and Section-Level Actions

Section-level actions should stay honest and low-risk.

Recommended examples:

- `Import Source`
- `Attach Document`
- `Reveal Review Attachments`
- `Generate Missing Preview` later

Important rule:

- section-level empty-state actions should align with the section’s asset class

## 19. Phase Delivery

## Phase 1

- freeze selection-state behavior
- freeze asset-class-specific action stacks
- freeze limited safe batch posture
- freeze promotion and detach as explicit non-default actions

## Phase 2

- add better homogeneous batch actions
- add richer preview and context-reveal actions
- add stronger batch summaries and compatible-action reasoning

## Phase 3

- add more advanced batch operations later
- add power-user keyboard batch flows later
- add richer mixed-selection compare flows later

## 20. Final Recommendation

Lock this now:

- single selection is the primary power path
- multi-selection is safe and constrained at first
- inspector depth differs by asset class while preserving shared grammar
- promotion, detach, and insert obey asset truth
- disabled or risky actions explain themselves clearly

If `STSDirector` gets this right now, the in-project asset browser can feel
precise and trustworthy without becoming either timid or dangerous.

## 21. Recommended Next Planning Document

Create next:

- `08_STS_Director_macOS/STS_Project_Mode_Handoff_and_Context_Routing_Spec_v1.md`

Reason:

- the project overview, asset browser, and asset action model are now defined,
  so the next unresolved seam is the project’s cross-workspace routing itself:
  how context moves between overview, asset browser, Edit, Voice Over, review,
  diagnostics, and export surfaces without losing project meaning

End of document.
