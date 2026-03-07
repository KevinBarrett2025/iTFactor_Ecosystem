# STS Security Operator Event Family Map

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the canonical event families that must exist for privileged operator activity across STS support, trust and safety, incident response, policy administration, audit access, and break-glass workflows.

It answers:

1. Which operator event families must exist beyond the generic audit taxonomy
2. How support, trust, incident, policy, evidence, and emergency actions should be grouped
3. Which event sequences are mandatory for operator access sessions
4. How operator events should correlate to cases, incidents, approvals, and affected resources
5. Which families are required for least-privilege review, abuse investigation, and post-incident analysis
6. How this family map should constrain future tooling and backend implementation

This is a security and operations-boundary spec.
It is not an implementation schema file.

## 2. Core Decision

Recommendation:

- Build operator audit coverage around a small set of stable event families that map directly to the operator lanes and privileged tooling families already defined in STS planning.
- Require every privileged operator workflow to emit a predictable chain of family events for session start, scope acquisition, sensitive reads, write or containment actions, evidence handling, and session closure.
- Keep operator event families separate from end-user product events even when both are recorded in the same audit system.
- Make case linkage, incident linkage, approval lineage, and affected-resource lineage first-class fields in every operator-significant family.
- Treat break-glass as its own event family cluster with stronger review expectations than normal operator activity.

This is the correct Apple-grade foundation:

- operators stay accountable
- investigations stay reconstructable
- privileged tooling cannot become a blind spot
- support, trust, and incident lanes remain distinguishable in audit

## 3. Why This Matters

Without an operator-specific family map, STS will end up with:

- too many vague "admin.action" style records
- poor differentiation between read, export, containment, and emergency activity
- weak case and incident correlation
- difficult after-action review
- support and incident tooling that behave differently but look identical in audit

The right model is:

- stable operator families
- explicit lifecycle events
- consistent correlation fields
- predictable review surfaces
- stronger scrutiny for stronger power

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Admin_and_Audit_Event_Taxonomy_v1.md`
- `STS_Support_Access_and_Incident_Response_Model_v1.md`
- `STS_Privileged_Tooling_and_Break_Glass_Policy_v1.md`
- `STS_Audit_Retention_and_Privacy_Policy_v1.md`
- `STS_Live_Session_Trust_Abuse_Scenarios_v1.md`

It turns the broad audit taxonomy into an operator-oriented event map that product, services, support tooling, and review tooling must share.

## 5. Product Laws

## Law 1: Every privileged operator workflow must map to a named family

No privileged operator action should land in audit as an unclassified generic blob.

## Law 2: Session, scope, read, write, export, and emergency are different families

Opening a console, gaining scope, reading sensitive data, changing policy, exporting evidence, and entering break-glass are not the same kind of event.

## Law 3: Operator events must carry case or incident lineage when applicable

If the operator action is justified by support, abuse review, or incident response, that linkage must be explicit in the event.

## Law 4: Stronger power means stronger family coverage

The higher the privilege tier, the more lifecycle events should be emitted and reviewed.

## Law 5: Closure is mandatory

Privileged sessions, temporary approvals, holds, and break-glass windows must emit explicit close, expire, revoke, or release events.

## Law 6: Evidence access and evidence creation are not the same family

Viewing an evidence item, generating an export, and attaching a note to a case must remain separately auditable.

## Law 7: Operator events must be human-reviewable

Family names and required fields should support incident review, compliance review, and support oversight without needing bespoke interpretation every time.

## Law 8: Family coverage should drive tooling design

If a proposed tool action cannot be mapped cleanly to the family model, the tool or the action boundary is probably wrong.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Operator event family

A stable group of related privileged audit events representing one class of operator behavior.

## 6.2 Operator access session

A time-bounded privileged interaction window in which an operator is allowed to use one or more internal tools for a declared purpose.

## 6.3 Scope grant

A bounded permission expansion that allows an operator session to view or act on a specific case, incident, account, session, project, or evidence set.

## 6.4 Reviewable action

A privileged action that should be visible in oversight workflows without reconstructing it from low-level traces.

## 6.5 Family sequence

The expected start, progress, decision, and closure events for one operator workflow.

## 6.6 Oversight view

A support, trust, incident, or compliance-facing surface that consumes grouped operator event families for review.

## 7. Required Correlation Fields

Every operator-family event should include the normal audit core plus these operator fields when applicable:

- `operatorID`
- `operatorRole`
- `operatorSessionID`
- `toolFamily`
- `caseID`
- `incidentID`
- `approvalID`
- `scopeRef`
- `targetRef`
- `linkedEvidenceRef`
- `riskTier`
- `reviewRequirement`

Important rule:

- fields may be `null` when genuinely inapplicable
- they must not be silently omitted from the schema

## 8. Operator Event Families

STS should start with ten canonical operator event families.

## 8.1 `operator.session`

Purpose:

- track privileged session lifecycle

Use for:

- session requested
- session granted
- session elevated
- session suspended
- session expired
- session closed

Required review value:

- proves who had privileged access and when

## 8.2 `operator.scope`

Purpose:

- track which bounded objects or domains an operator session gained or lost access to

Use for:

- case scope granted
- incident scope attached
- account scope added
- project scope removed
- evidence scope revoked

Required review value:

- proves least-privilege boundaries and changes

## 8.3 `operator.read`

Purpose:

- track privileged metadata, diagnostics, or sensitive views performed by operators

Use for:

- account metadata opened
- session diagnostic trace viewed
- restricted trust record viewed

Rules:

- separate read class or sensitivity in fields
- do not merge all reads into one undifferentiated event

## 8.4 `operator.action`

Purpose:

- track operator-triggered non-policy writes and bounded administrative actions

Use for:

- revoke participant access
- disable session invite path
- release stuck transfer job
- initiate customer-visible support action later

Rules:

- outcome is mandatory
- target resource is mandatory

## 8.5 `operator.policy`

Purpose:

- track configuration and policy changes made through internal tooling

Use for:

- threshold changed
- allowlist updated
- denial rule activated
- rollout state changed

Rules:

- before and after policy references should be preserved through version IDs or snapshots

## 8.6 `operator.evidence`

Purpose:

- track evidence access, attachment, generation, retention hold, and disposition

Use for:

- linked evidence viewed
- evidence export generated
- note attached to incident
- hold placed on evidence set
- hold released

Rules:

- evidence access and evidence export should remain separately classifiable within this family

## 8.7 `operator.approval`

Purpose:

- track approvals, denials, second-party confirmations, and emergency authorizations tied to privileged actions

Use for:

- secondary approval granted
- emergency approval denied
- risk-tier elevation approved

Rules:

- approval lineage must be linkable to the operator session and target action

## 8.8 `operator.break_glass`

Purpose:

- track emergency-only access and containment lifecycle

Use for:

- break-glass requested
- break-glass entered
- emergency scope granted
- emergency action taken
- emergency session expired
- post-event review opened

Rules:

- stronger review requirement than normal operator families
- always correlated to an incident or emergency rationale

## 8.9 `operator.review`

Purpose:

- track oversight, after-action review, and mandatory follow-up on privileged behavior

Use for:

- case audit review completed
- break-glass review opened
- periodic access review decision recorded
- exception accepted or rejected

Rules:

- this family is about review of operator behavior, not user content review

## 8.10 `operator.governance`

Purpose:

- track background governance activities over operator permissions and control health

Use for:

- role assignment changed
- operator certification expired
- tool entitlement removed
- scheduled access review triggered

Rules:

- these events are essential for proving the operator plane itself is governed

## 9. Mapping Families to Operator Lanes

Each operator lane should emphasize a different subset of families.

## 9.1 Customer support lane

Primary families:

- `operator.session`
- `operator.scope`
- `operator.read`
- `operator.action`

Secondary families:

- `operator.approval`
- `operator.review`

## 9.2 Technical support escalation lane

Primary families:

- `operator.session`
- `operator.scope`
- `operator.read`
- `operator.evidence`
- `operator.action`

## 9.3 Trust and safety lane

Primary families:

- `operator.session`
- `operator.scope`
- `operator.read`
- `operator.action`
- `operator.evidence`
- `operator.review`

## 9.4 Platform incident response lane

Primary families:

- `operator.session`
- `operator.scope`
- `operator.read`
- `operator.action`
- `operator.policy`
- `operator.evidence`
- `operator.approval`
- `operator.review`

## 9.5 Break-glass emergency lane

Primary families:

- `operator.session`
- `operator.approval`
- `operator.break_glass`
- `operator.scope`
- `operator.action`
- `operator.review`

## 10. Mapping Families to Tooling Families

Tooling should emit the same operator families consistently.

## 10.1 Support console

Emits primarily:

- `operator.session`
- `operator.scope`
- `operator.read`
- `operator.action`

## 10.2 Trust and abuse console

Emits primarily:

- `operator.session`
- `operator.scope`
- `operator.read`
- `operator.action`
- `operator.evidence`
- `operator.review`

## 10.3 Incident console

Emits primarily:

- `operator.session`
- `operator.scope`
- `operator.read`
- `operator.action`
- `operator.policy`
- `operator.approval`

## 10.4 Policy admin console

Emits primarily:

- `operator.session`
- `operator.scope`
- `operator.policy`
- `operator.approval`
- `operator.review`

## 10.5 Audit and evidence console

Emits primarily:

- `operator.session`
- `operator.scope`
- `operator.read`
- `operator.evidence`
- `operator.review`

## 10.6 Break-glass console or mode

Emits primarily:

- `operator.session`
- `operator.approval`
- `operator.break_glass`
- `operator.scope`
- `operator.action`
- `operator.review`

## 11. Minimum Family Sequences

Certain operator workflows should always produce predictable family sequences.

## 11.1 Standard case-scoped support access

Recommended family chain:

1. `operator.session.requested`
2. `operator.session.granted`
3. `operator.scope.granted`
4. `operator.read.viewed` or `operator.action.attempted`
5. `operator.session.closed`

## 11.2 Sensitive read with step-up

Recommended family chain:

1. `operator.session.granted`
2. `operator.approval.granted`
3. `operator.scope.elevated`
4. `operator.read.viewed`
5. `operator.review.required`
6. `operator.session.closed`

## 11.3 Policy change

Recommended family chain:

1. `operator.session.granted`
2. `operator.scope.granted`
3. `operator.approval.granted` when required
4. `operator.policy.changed`
5. `operator.review.logged`

## 11.4 Break-glass entry

Recommended family chain:

1. `operator.break_glass.requested`
2. `operator.approval.granted`
3. `operator.break_glass.entered`
4. `operator.scope.granted`
5. `operator.action.applied`
6. `operator.break_glass.exited` or `expired`
7. `operator.review.opened`
8. `operator.review.closed`

## 11.5 Evidence export

Recommended family chain:

1. `operator.scope.granted`
2. `operator.evidence.export_requested`
3. `operator.approval.granted` when required
4. `operator.evidence.export_generated`
5. `operator.review.required` when policy says so

## 12. Required Sensitivity Flags by Family

Family grouping is not enough by itself.
Each operator-family event should also declare:

- `sensitivityClass`
- `reviewRequirement`
- `approvalRequirement`
- `caseOrIncidentRequirement`

Recommended defaults:

- `operator.session`: low to medium sensitivity, review on anomaly or elevation
- `operator.scope`: medium sensitivity, review when elevated or broad
- `operator.read`: medium to high sensitivity depending on data class
- `operator.action`: medium to critical depending on target and outcome
- `operator.policy`: high sensitivity, always reviewable
- `operator.evidence`: high sensitivity when exports or holds are involved
- `operator.approval`: high sensitivity, always preserved with lineage
- `operator.break_glass`: critical sensitivity, mandatory review
- `operator.review`: medium to high sensitivity
- `operator.governance`: medium to high sensitivity

## 13. Naming Guidance

Event names should remain predictable.

Recommended pattern:

`operator.<family>.<verb>`

Examples:

- `operator.session.granted`
- `operator.scope.revoked`
- `operator.read.viewed`
- `operator.action.denied`
- `operator.policy.changed`
- `operator.evidence.export_generated`
- `operator.approval.granted`
- `operator.break_glass.entered`
- `operator.review.opened`
- `operator.governance.role_removed`

Important rule:

- verbs should represent the true outcome, not just button clicks

## 14. Oversight and Review Uses

This family map should directly support:

- daily operator oversight views
- trust and abuse escalations
- incident after-action review
- quarterly access review later
- break-glass postmortems

If a family is missing, these workflows become expensive and error-prone.

## 15. Phased Delivery

## Phase 1

- canonical operator families
- required operator correlation fields
- minimum family sequences for support, policy, and break-glass

## Phase 2

- family-specific review rules
- oversight dashboards grouped by family
- stronger sensitivity and approval metadata

## Phase 3

- automated anomaly detection over family sequences
- enterprise audit exports grouped by operator family
- richer operator-governance workflows

## 16. Final Recommendation

Lock this now:

- STS should not rely on generic audit names for privileged operator behavior
- operator work needs a stable family map spanning session, scope, read, action, policy, evidence, approval, break-glass, review, and governance
- every privileged tool should emit those families consistently
- stronger powers should produce denser family coverage and stronger review
- break-glass must be auditable as a distinct emergency cluster, not just another admin event

If STS gets this boundary right now, the internal operator plane will stay reviewable, governable, and enterprise-worthy as support, trust, and incident tooling become more capable.
