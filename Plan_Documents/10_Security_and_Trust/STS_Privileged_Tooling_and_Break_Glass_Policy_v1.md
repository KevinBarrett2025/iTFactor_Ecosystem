# STS Privileged Tooling and Break-Glass Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the policy for privileged internal tooling and break-glass access across the STS ecosystem.

It answers:

1. Which privileged tooling surfaces should exist
2. How privileged tooling should be separated by risk and purpose
3. Which actions require step-up auth, extra approval, or break-glass treatment
4. How privileged tooling sessions should be bounded, audited, and closed
5. How break-glass access should differ from normal support or incident access
6. What policy rules must exist before enterprise-grade operator tooling can scale safely

This is a security and operations-boundary spec.
It is not an infrastructure runbook or staffing policy.

## 2. Core Decision

Recommendation:

- Build privileged tooling as a separate governed plane composed of distinct consoles and action families, not one broad internal super-admin app.
- Separate metadata read, diagnostics read, policy write, containment action, export action, and break-glass action into explicit risk tiers.
- Require strong auth, time-bounded sessions, explicit case or incident linkage, and durable audit for every privileged tooling session.
- Make break-glass a distinct emergency mode with its own UX, approval path, timer, and post-event review.
- Design the normal operator experience so that most work never needs break-glass.

This is the correct Apple-grade foundation:

- internal tooling remains powerful
- privacy boundaries stay real
- operator actions stay explainable
- emergencies are possible without becoming routine

## 3. Why This Matters

If privileged tooling is not explicitly separated by purpose and risk, it will drift into the worst operational shape:

- one internal app with effectively unlimited read and write power
- operators reaching for the strongest tool because it is easier
- break-glass treated as a convenience path
- raw exports used instead of linked evidence
- no clear difference between support work, incident work, and emergency containment

The right model is:

- separate tools or distinct tool modes
- explicit action families
- action-class-based approvals
- clear escalation path
- strong audit and expiration rules

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Support_Access_and_Incident_Response_Model_v1.md`
- `STS_Security_Trust_and_Attestation_Plan_v1.md`
- `STS_Audit_Retention_and_Privacy_Policy_v1.md`
- `STS_Admin_and_Audit_Event_Taxonomy_v1.md`

It turns the support and incident lane model into actual privileged-tool policy:

- what the tools are
- what powers they carry
- what approvals they need
- how emergency tooling differs

## 5. Product Laws

## Law 1: No universal internal superuser

STS should not normalize a single internal tool or role that can do everything by default.

## Law 2: Tool purpose must match access power

Support tooling, trust tooling, incident tooling, policy tooling, and break-glass tooling must not silently inherit one another’s full capabilities.

## Law 3: Read and write are different powers

Viewing data, exporting data, changing policy, revoking access, and invoking containment are separate privileged powers and should be modeled separately.

## Law 4: Break-glass is not a shortcut

Break-glass access exists only for urgent situations where normal scoped tooling is insufficient.

## Law 5: Step-up auth should scale with risk

Higher-risk tools and actions require stronger or fresher authentication, shorter session duration, and stronger review.

## Law 6: Every privileged session and action must be auditable

Opening a privileged console, elevating scope, exporting data, changing policy, invoking containment, entering break-glass, and closing break-glass must all emit first-class audit events.

## Law 7: Tooling should minimize data by design

Privileged UIs should default to the least sensitive representation that is useful for the operator’s task.

## Law 8: Elevated power must expire cleanly

When a session, approval, or emergency window ends, elevated power should disappear automatically and visibly.

## 6. Tooling Families

STS should plan for distinct privileged tooling families.

## 6.1 Support console

Purpose:

- case-scoped support and technical troubleshooting

Typical capabilities:

- metadata read
- case view
- bounded diagnostics

## 6.2 Trust and abuse console

Purpose:

- suspicious-session review
- enforcement actions
- abuse investigations

Typical capabilities:

- security-relevant audit review
- trust-event correlation
- bounded containment actions

## 6.3 Incident console

Purpose:

- service or platform incident response

Typical capabilities:

- incident-scoped operational views
- aggregated impact views
- incident-linked mitigation actions

## 6.4 Policy admin console

Purpose:

- update risk rules
- manage allowlists or deny rules
- configure policy thresholds and templates

Typical capabilities:

- policy read and write
- rollout state visibility

## 6.5 Audit and evidence console

Purpose:

- trace operator actions
- inspect case-linked and incident-linked evidence

Typical capabilities:

- structured audit search
- evidence-link browse
- hold and retention status visibility within policy

## 6.6 Break-glass console or mode

Purpose:

- urgent emergency-only elevated operations

Typical capabilities:

- narrowly approved emergency read or containment powers
- timer-bound elevated access
- strongest audit and review requirements

Break-glass should be a distinct product surface or clearly distinct mode, not a hidden checkbox in another console.

## 7. Privileged Action Classes

The policy should explicitly separate action classes.

## 7.1 Metadata read

Examples:

- account summary lookup
- session state lookup
- project state lookup

## 7.2 Diagnostic read

Examples:

- transfer trace review
- signaling trace review
- state-transition history review

## 7.3 Sensitive or restricted read

Examples:

- restricted security signal review
- higher-sensitivity abuse indicators
- privileged audit views

## 7.4 Policy write

Examples:

- update risk threshold
- change enforcement rule
- modify internal allowlist

## 7.5 Containment action

Examples:

- revoke participant access
- disable invite family
- invalidate session continuation path
- freeze a policy path during incident response

## 7.6 Export action

Examples:

- generate scoped evidence export
- produce incident package
- produce enterprise audit report later

## 7.7 Hold and disposition action

Examples:

- place investigation hold
- release hold
- approve evidence retention exception

## 7.8 Emergency-only action

Examples:

- break-glass scoped read
- urgent emergency containment
- emergency temporary override that normal policy blocks

## 8. Risk Tiers

Recommended risk tiers:

- `routinePrivileged`
- `elevatedPrivileged`
- `emergencyPrivileged`

## 8.1 `routinePrivileged`

Use for:

- ordinary support metadata read
- bounded diagnostics inside policy

Controls:

- authenticated session
- operator role check
- case or incident linkage

## 8.2 `elevatedPrivileged`

Use for:

- restricted security read
- policy write
- scoped export
- containment actions

Controls:

- step-up auth
- shorter TTL
- sometimes secondary approval
- stronger audit detail

## 8.3 `emergencyPrivileged`

Use for:

- break-glass mode
- extreme-risk containment
- urgent access that bypasses normal flow within policy

Controls:

- strongest auth
- explicit justification
- shortest TTL
- named approver or emergency policy authority
- mandatory post-event review

## 9. Authentication and Session Rules

Privileged tooling should require stronger session posture than ordinary user apps.

Recommended rules:

- strong operator identity
- managed or trusted device posture later where appropriate
- recent re-authentication for elevated actions
- session TTL based on risk tier
- environment scoping

Recommended posture by tier:

| Tier | Step-up required | Suggested max session posture |
| --- | --- | --- |
| routinePrivileged | sometimes | standard bounded operator session |
| elevatedPrivileged | yes | short elevated session |
| emergencyPrivileged | always | very short timed session |

## 10. Approval Model

Not every action needs the same approval shape.

Recommended rules:

## 10.1 No-approval but case-linked

Use for:

- low-risk metadata read by approved operator roles

Requirements:

- valid case or incident
- appropriate role
- routine audit

## 10.2 Single-operator with step-up

Use for:

- higher-risk read
- scoped diagnostics
- limited containment actions

Requirements:

- recent re-auth
- explicit reason
- short TTL

## 10.3 Secondary approval

Use for:

- policy writes with broad blast radius
- scoped exports of sensitive data
- some hold actions
- some strong containment actions

Requirements:

- approver identity
- reason
- bounded scope

## 10.4 Break-glass approval

Use for:

- emergency privileged sessions

Requirements:

- named operator
- named approver or explicit pre-authorized emergency rule
- mandatory case or incident linkage
- post-event review requirement

## 11. Break-Glass Trigger Conditions

Break-glass should be allowed only when all of these are materially true:

- the issue is urgent
- delay materially increases security, privacy, or availability risk
- normal scoped tooling cannot safely resolve the issue fast enough
- the requested elevated power is bounded and necessary

Typical examples:

- urgent containment during active abuse or account compromise wave
- emergency mitigation during severe service-security incident
- urgent privileged read needed to verify a severe production corruption or trust event

Break-glass should not be used for:

- convenience
- routine debugging
- ordinary support impatience
- broad data exploration

## 12. Break-Glass UX Rules

Break-glass should look and feel different from normal tooling.

Recommended UX rules:

- clearly labeled emergency mode
- persistent elevated-state banner
- countdown timer
- visible scope summary
- visible approver or authority reference
- forced exit when TTL expires

The operator should never be unsure whether they are inside emergency privilege.

## 13. Session Lifecycle for Break-Glass

Recommended break-glass session lifecycle:

1. declare emergency reason
2. link case or incident
3. perform strong re-auth
4. capture approver or emergency-policy authority
5. open timed elevated session
6. perform the minimum necessary actions
7. auto-expire or close session
8. complete mandatory review and disposition

This should be faster than normal approval, but never invisible.

## 14. Data Access Boundaries

Privileged tooling should still honor data minimization.

Recommended boundaries:

- default to metadata and summaries
- reveal restricted data only when role, tier, and purpose allow
- do not surface private iCloud backup roots as ordinary tool data
- do not normalize raw source-media browsing in privileged tools
- use linked evidence references instead of broad copied bundles whenever possible

## 15. Privileged Write and Containment Rules

Privileged writes should be explicit and classed.

Recommended categories:

- reversible scoped containment
- policy mutation
- enforcement mutation
- retention or hold mutation

Rules:

- show predicted blast radius where possible
- show resource scope before execution
- require explicit confirmation for dangerous actions
- log both attempt and outcome

## 16. Export and Evidence Rules

Export is a privileged act, not a side effect of viewing data.

Recommended rules:

- export requires explicit action class
- export scope must be smaller than ordinary search scope
- restricted data exports require elevated or emergency posture
- every export must emit audit events and evidence references
- exports should expire or be governed by evidence-retention policy

## 17. Audit Requirements

The audit taxonomy should cover privileged tooling with first-class event families.

Recommended events:

- privileged_session.open.allowed
- privileged_session.close.completed
- privileged_session.step_up.allowed
- privileged_session.scope_change.allowed
- privileged_action.export.completed
- privileged_action.policy_write.applied
- privileged_action.containment.applied
- break_glass.session.enter.allowed
- break_glass.session.extend.allowed_or_denied
- break_glass.session.exit.completed
- break_glass.review.completed

These names are examples; the event family discipline matters more than exact strings here.

## 18. Environment Separation

Privileged tooling must respect environment boundaries.

Rules:

- production tooling remains distinct from staging and dev tooling
- no casual replay of production-restricted data into lower environments
- break-glass in one environment must not silently open equivalent access elsewhere

## 19. Review and Closure

Every elevated session should end with recorded disposition.

For elevated and emergency sessions, require:

- action summary
- resources touched
- evidence references
- whether follow-up is needed

For break-glass sessions, also require:

- why ordinary tooling was insufficient
- what should change to reduce future break-glass need
- approving authority or rule used

## 20. Tooling Design Principles

Privileged tooling should be designed to reduce misuse.

Recommended principles:

- obvious scope
- obvious risk
- obvious timer
- obvious environment
- obvious auditability
- hard-to-miss elevated state

The UI should make unsafe action feel weighty, not casual.

## 21. Phased Delivery

## Phase 1

Lock action classes, risk tiers, and audit requirements.

Deliver:

- tooling family boundaries
- privileged session classes
- break-glass trigger policy
- action-to-tier mapping

## Phase 2

Add policy-driven privileged consoles.

Deliver:

- role-scoped console access
- step-up flows
- export gates
- explicit containment confirmation

## Phase 3

Add mature emergency handling.

Deliver:

- distinct break-glass UX
- timed elevated sessions
- automated post-event review workflow

## 22. Final Recommendation

Lock privileged tooling around:

- separate consoles or modes by purpose
- explicit action classes
- risk-tiered approvals
- visible and time-bounded elevated sessions
- a distinct, rare break-glass mode

Do not let internal tooling drift into:

- one super-admin console
- invisible standing privilege
- casual exports
- break-glass as convenience

Build the operator plane so it stays defensible:

- scoped by default
- elevated only when justified
- emergency only when necessary
- auditable always

