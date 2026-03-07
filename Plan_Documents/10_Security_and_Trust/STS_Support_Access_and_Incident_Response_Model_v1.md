# STS Support Access and Incident Response Model

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how STS support access and incident response should work across the product ecosystem.

It answers:

1. What kinds of support and incident work exist
2. Which operators may access which classes of production data
3. How case-based access should differ from incident-based access
4. How abuse investigation, technical support, service incidents, and break-glass response should be separated
5. How evidence, audit, privacy, and customer visibility should fit together
6. What control rules must exist before enterprise-grade support tooling is safe to scale

This is a security and operations-boundary spec.
It is not a staffing plan, SLA contract, or repo ticket list.

## 2. Core Decision

Recommendation:

- Build STS support and incident handling around case-scoped, time-bounded, least-privilege operator access.
- Separate normal customer support, trust and safety investigation, platform incident response, and emergency break-glass access into distinct lanes.
- Require an explicit reason, scope, role, and audit trail for every privileged access session.
- Make support access narrower than product access and narrower still than security incident access.
- Keep evidence linked to cases and incidents through stable references rather than broad raw-data exports.

This is the correct Apple-grade foundation:

- support can help
- privacy boundaries stay intact
- investigations remain auditable
- emergencies are possible without becoming the default mode

## 3. Why This Matters

Without a formal model, support will eventually become the path of least resistance for unsafe production access.

That failure mode looks like:

- broad shared admin accounts
- operators browsing customer data without tight scoping
- unclear differences between a bug, an abuse case, and a security incident
- raw exports copied around to solve one urgent problem
- no durable proof of who saw what and why

The right model is:

- clear lanes
- explicit scope
- explicit approvals
- auditable access sessions
- privacy-respecting evidence handling

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Security_Trust_and_Attestation_Plan_v1.md`
- `STS_Admin_and_Audit_Event_Taxonomy_v1.md`
- `STS_Audit_Retention_and_Privacy_Policy_v1.md`
- `STS_Live_Session_Trust_Abuse_Scenarios_v1.md`
- future support tooling and policy consoles

It turns the security, audit, and trust rules into an operator model that humans can work within safely.

## 5. Product Laws

## Law 1: Support access is not product-owner access

Operators do not get unrestricted production visibility just because a customer opened a ticket.

## Law 2: Every privileged read needs purpose and scope

No privileged support or incident access session should begin without:

- operator identity
- case or incident identifier
- declared reason
- bounded data scope
- bounded duration

## Law 3: Access lanes must stay separate

Customer support, trust and safety, SRE or platform response, and break-glass access are different powers and must not collapse into one generic admin role.

## Law 4: Privacy-class rules still apply during support

Support urgency does not automatically permit unrestricted `restrictedSecurity` or sensitive customer content access.

## Law 5: Break-glass is exceptional

Emergency access must exist, but it must be rare, explicit, time-boxed, heavily audited, and reviewable after the fact.

## Law 6: Evidence should be linked, not copied casually

Cases and incidents should reference canonical audit records and approved evidence stores, not spawn loose raw-data bundles unless policy explicitly requires it.

## Law 7: Customer-visible support should bias toward user-approved access

For ordinary product-support issues, the safest path is scoped access tied to the customer’s case and, when appropriate, customer-visible approval or support-session grant.

## Law 8: Incident response must fail closed back to normal

When an incident ends, elevated access must expire, evidence disposition must be tracked, and open exceptions must not silently persist.

## 6. Support and Incident Lanes

STS should start with five explicit operational lanes.

## 6.1 Customer support lane

Use for:

- account help
- onboarding problems
- transfer and sync issues
- project or workflow questions
- non-hostile live-session troubleshooting

Primary posture:

- narrow case-scoped read access
- user-facing metadata first
- no unrestricted security data access

## 6.2 Technical support escalation lane

Use for:

- reproducible product failures
- data consistency issues
- transfer failures needing deeper trace context
- complex capture or Mac ingest problems

Primary posture:

- case-scoped deeper diagnostics
- still narrower than trust and safety or platform-incident authority

## 6.3 Trust and safety lane

Use for:

- suspicious live-session joins
- invite abuse
- revoked participant re-entry attempts
- fraud or misuse patterns

Primary posture:

- access to security-relevant audit data
- tighter operator pool
- stricter evidence and hold rules

## 6.4 Platform incident response lane

Use for:

- service outage
- elevated error rate
- data corruption risk
- auth or signaling degradation
- security incident affecting product availability or trust

Primary posture:

- incident command structure
- cross-case aggregation where justified
- stronger service telemetry and security visibility

## 6.5 Break-glass emergency lane

Use for:

- immediate containment need
- severe production risk when normal controls are insufficient
- urgent security response requiring narrow elevated capability

Primary posture:

- explicit named approval or pre-authorized emergency rule
- shortest possible session duration
- post-incident mandatory review

## 7. Foundational Vocabulary

These terms should be locked now.

## 7.1 Support case

A bounded customer or operator issue record concerning one user problem, workflow issue, or product defect symptom.

## 7.2 Incident

A broader operational event affecting service trust, reliability, or security that may span multiple customers, services, or cases.

## 7.3 Abuse investigation

A trust-and-safety or security review focused on suspicious behavior, misuse, or policy violation.

## 7.4 Operator access session

A time-bounded privileged interaction in which an operator is granted scoped visibility or action rights for a declared purpose.

## 7.5 Support-session grant

A future product-visible customer grant that allows bounded support access to specific account, session, or project context where appropriate.

## 7.6 Break-glass

An explicitly elevated emergency access mode used only when ordinary support or incident roles cannot safely resolve the urgent problem in time.

## 7.7 Evidence bundle

A case-linked or incident-linked set of references to logs, audit records, screenshots, metrics, traces, or notes gathered under policy.

## 7.8 Incident commander

The named owner of an active incident response effort who coordinates scope, approvals, and closure decisions.

## 8. Recommended Role Model

STS should separate operator roles from product-user roles.

Recommended initial operator roles:

- `supportAgent`
- `supportEngineer`
- `trustAnalyst`
- `incidentResponder`
- `incidentCommander`
- `securityLead`
- reserved `breakGlassOperator`

## 8.1 `supportAgent`

Purpose:

- ordinary customer issue handling

May access:

- bounded `minimal`
- approved subsets of `sensitiveMetadata`

May not access by default:

- `restrictedSecurity`
- raw investigation evidence
- broad production search across unrelated users

## 8.2 `supportEngineer`

Purpose:

- deeper technical escalation for product bugs or dataflow issues

May access:

- broader diagnostics for the scoped case
- relevant `sensitiveMetadata`

May not access by default:

- broad abuse signals
- unrestricted security data

## 8.3 `trustAnalyst`

Purpose:

- abuse, fraud, and trust review

May access:

- `minimal`
- `sensitiveMetadata`
- approved `restrictedSecurity`

Rules:

- case or investigation ID required
- export and hold actions tightly bounded

## 8.4 `incidentResponder`

Purpose:

- reliability and service incident investigation

May access:

- platform telemetry
- incident-scoped diagnostics
- relevant audit data for the incident scope

Rules:

- broader than single-case support
- still bounded to the incident

## 8.5 `incidentCommander`

Purpose:

- owns active incident coordination

May:

- approve incident-scope data access changes
- authorize temporary expansions within policy
- require evidence capture and closure review

## 8.6 `securityLead`

Purpose:

- senior security and trust authority

May:

- approve highest-sensitivity access under policy
- approve or review break-glass use
- place or release security-relevant holds where policy allows

## 8.7 Reserved `breakGlassOperator`

Purpose:

- emergency use only

Rules:

- not used for ordinary support
- additional auth required
- strongest audit scrutiny

## 9. Access Modes

Operators should not get one giant admin console with full power.

Recommended access modes:

## 9.1 Metadata-only case view

Use for:

- most first-line support

Shows:

- account or session identifiers
- coarse state
- recent relevant audit summaries
- product-visible errors

## 9.2 Scoped diagnostic view

Use for:

- technical escalations

Shows:

- deeper event timelines
- transfer or session traces
- bounded diagnostic state

## 9.3 Investigation view

Use for:

- trust or abuse work

Shows:

- correlated audit records
- risk indicators
- enforcement history
- evidence links

## 9.4 Incident view

Use for:

- multi-case or service-level failures

Shows:

- service scope
- correlated metrics
- affected components
- approved customer-impact slices

## 9.5 Emergency elevated mode

Use for:

- true break-glass response only

Rules:

- distinct UX
- explicit timer
- explicit justification
- automatic expiration

## 10. Case Model

Support and incident work should be case-driven, not tab-driven.

Recommended support-case fields:

- `caseID`
- `caseType`
- `openedBy`
- `customerRefs`
- `resourceRefs`
- `severity`
- `status`
- `assignedOperator`
- `declaredPurpose`
- `linkedAuditRefs`
- `linkedEvidenceRefs`
- `supportAccessGrant` if used later

Recommended incident fields:

- `incidentID`
- `incidentType`
- `severity`
- `incidentCommander`
- `startTime`
- `currentStatus`
- `affectedSystems`
- `affectedScopes`
- `linkedCaseRefs`
- `linkedAuditRefs`
- `linkedEvidenceRefs`

## 11. Severity Model

STS should use a simple shared severity language.

Recommended incident severities:

- `SEV0` critical security or availability emergency
- `SEV1` major user-facing incident or active trust event
- `SEV2` significant degradation with workarounds
- `SEV3` localized or low-blast-radius issue

Recommended support priorities may map separately later, but incident severity should stay stable.

## 12. Access Session Requirements

Every privileged access session should capture:

- operator identity
- operator role
- environment
- case or incident ID
- declared reason
- approved scope
- start timestamp
- expiration timestamp
- actions taken

Recommended safeguards:

- strong auth
- recent re-auth for higher-risk operations
- environment separation
- automatic timeout
- least-privilege defaults

## 13. Customer Approval and Visibility

For normal product-support work, STS should prefer customer-visible and customer-bounded access when practical.

Recommended pattern:

- customer opens support flow
- operator works from metadata first
- deeper scoped support access requires explicit case justification
- future support-session grant may allow the user to approve bounded deeper support access

This should not block urgent security or service-incident response, but it should be the default for routine support.

## 14. Investigation and Incident Workflow

Recommended flow:

1. open case or incident
2. classify lane and severity
3. determine minimum required access
4. open operator access session
5. gather linked evidence and audit refs
6. take approved remediation or containment actions
7. close or downgrade elevated access
8. record disposition and follow-up

This should be simple enough to follow under pressure.

## 15. Break-Glass Policy

Break-glass access should require:

- severe urgency
- normal tooling or approval path insufficient
- named operator
- explicit justification
- strong re-authentication
- very short TTL
- mandatory post-event review

Recommended restrictions:

- smallest workable scope
- no background standing break-glass sessions
- no shared credentials
- no silent exports

## 16. Evidence and Audit Linkage

Support and incident work should rely on linked evidence.

Recommended evidence families:

- audit refs
- service traces
- screenshots
- structured notes
- policy snapshots
- operator decision notes

Rules:

- evidence remains classed and access-controlled
- linked evidence refs go into the case or incident record
- exports are the exception, not the default

## 17. Remediation Actions

Not all operators should be able to take the same actions.

Recommended action families:

- read metadata
- view scoped diagnostics
- place temporary support annotation
- request policy review
- revoke or contain access in trust cases
- place investigation hold
- trigger incident mitigation workflow

Each family should later map to the operator role model explicitly.

## 18. Customer Data Boundaries

Support and incident tooling must never normalize these behaviors:

- browsing private iCloud backup roots
- downloading raw source media casually
- reading unrestricted script or transcript bodies when metadata is enough
- converting one customer case into open-ended browsing of unrelated users

When content access is truly required, it should be:

- justified
- scoped
- audited
- minimized

## 19. Environment Separation

Production support work must stay separate from non-production work.

Rules:

- no routine copying of production evidence into local dev stores
- no using live customer incidents as synthetic test fixtures
- training and tooling development should prefer synthetic or explicitly approved redacted datasets

## 20. Closure and Review

At closure, the system should require:

- final status
- disposition summary
- evidence references retained
- elevated access session end
- open follow-up tasks recorded

For higher-severity incidents:

- post-incident review
- control-gap summary
- policy or tooling follow-up

## 21. Phased Delivery

## Phase 1

Lock the role and case model.

Deliver:

- operator roles
- case and incident types
- access-session requirements
- audit emission requirements

## Phase 2

Add bounded tooling flows.

Deliver:

- metadata-first support console
- investigation case view
- incident view
- case-linked evidence references

## Phase 3

Add stronger enterprise controls.

Deliver:

- customer-visible support-session grants
- formal break-glass UX
- approval workflows
- policy-based export templates

## 22. Final Recommendation

Lock STS support and incident handling around:

- case-scoped support
- incident-scoped response
- time-bounded operator access sessions
- linked evidence instead of casual exports
- explicit break-glass only for real emergencies

Do not let support become:

- a hidden superuser plane
- a broad production browser
- a shortcut around privacy classes
- an untracked source of emergency privileges

Build the operator model so it stays defensible:

- support helps within scope
- trust and security investigate within policy
- incidents escalate cleanly
- break-glass stays rare

