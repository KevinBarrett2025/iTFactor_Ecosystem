# STS Operator Role Lifecycle and Certification Model

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how privileged STS operator roles should be requested,
certified, activated, renewed, narrowed, suspended, and removed over time.

It answers:

1. How operators enter privileged roles safely
2. Which lifecycle states should exist for privileged operator access
3. How role assignment should differ from capability certification
4. What training and certification gates should exist before activation
5. How provisional access, inactivity, and re-entry should work
6. How recurring renewal and fail-closed suspension should work
7. How lifecycle changes should appear in audit and access review

This is a governance and operator-safety spec.
It is not an HR handbook or staffing forecast.

## 2. Core Decision

Recommendation:

- Treat privileged operator power as a combination of base role assignment,
  capability endorsements, current certification, and live policy approval.
- Require every privileged operator to move through explicit lifecycle states
  instead of silently appearing as "active" after a role is assigned.
- Separate ordinary operator-role assignment from higher-risk capability
  endorsements such as export, policy write, containment, and break-glass.
- Allow provisional access only as an explicit, sponsored, time-bounded bridge
  and never as a quiet shortcut around certification.
- Fail closed when certification expires, renewal is overdue, inactivity exceeds
  policy, or a governance or security trigger requires suspension.

This is the correct Apple-grade foundation:

- human access stays governable
- stronger powers stay rarer
- training and review become durable evidence
- privileged capability does not drift through convenience or memory

## 3. Why This Matters

Without a lifecycle and certification model, privileged access will drift into
the weakest operational shape:

- role assignment becomes the only gate
- stale or minimally trained operators retain broad power
- emergency or policy-write abilities persist after they stop being justified
- inactive operators come back to strong tools without refresh
- reviewers cannot tell whether access is current, provisional, or stale

The right model is:

- one operator identity record
- explicit role states
- explicit capability endorsements
- certification proof with expiry
- automatic narrowing or suspension when governance truth changes

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Support_Access_and_Incident_Response_Model_v1.md`
- `STS_Privileged_Tooling_and_Break_Glass_Policy_v1.md`
- `STS_Privileged_Access_Review_and_Exception_Policy_v1.md`
- `STS_Security_Operator_Event_Family_Map_v1.md`
- `STS_Audit_Retention_and_Privacy_Policy_v1.md`

It turns the operator-lane and access-review model into a human lifecycle:

- who can enter a privileged lane
- what they must prove before activation
- when they must refresh that proof
- how power is narrowed or removed when conditions change

## 5. Product Laws

## Law 1: Role assignment alone is never enough

No operator should become active for privileged work solely because someone set
their role field.

## Law 2: Capability power must be certified separately

Policy write, evidence export, containment action, restricted-security read,
and break-glass readiness are not implied by lower-risk support access.

## Law 3: Stronger powers require stronger and fresher proof

Higher-risk capabilities require narrower operator pools, shorter renewal
windows, and stronger sponsor or reviewer scrutiny.

## Law 4: Provisional access must be explicit and expiring

If STS grants temporary access before full certification, that access must be
clearly labeled, tightly bounded, and automatically expire.

## Law 5: Inactivity and context change matter

Long inactivity, team change, scope expansion, security findings, or repeated
denied access attempts should force refresh, narrowing, or suspension.

## Law 6: Break-glass readiness is a separate overlay

Emergency readiness is not a normal standing role and must never become an
implicit entitlement of routine support or incident roles.

## Law 7: Lifecycle state must be auditable

Request, sponsorship, training completion, certification, activation, renewal,
narrowing, suspension, reactivation, and removal must all emit governance-grade
operator events.

## Law 8: The safe default is inactive or limited

When lifecycle truth is ambiguous, certification is stale, or required review
is missing, operator power should contract instead of drifting forward.

## 6. Model Overview

STS should model privileged operator access as four linked layers:

1. operator identity
2. base operator role
3. capability endorsements
4. active lifecycle state

### 6.1 Operator identity

The human identity record for the operator.

Should include:

- operator user ID
- legal or employment identity reference
- manager or sponsoring owner
- organization or team assignment
- active employment or engagement state

### 6.2 Base operator role

The primary lane the operator works in.

Initial role set:

- `supportAgent`
- `supportEngineer`
- `trustAnalyst`
- `incidentResponder`
- `incidentCommander`
- `securityLead`
- reserved `breakGlassOperator` overlay only

### 6.3 Capability endorsements

Specific powers that sit on top of the base role.

Recommended capability set:

- `caseMetadataAccess`
- `diagnosticTraceAccess`
- `restrictedSecurityRead`
- `evidenceExport`
- `holdDisposition`
- `containmentAction`
- `policyWrite`
- `breakGlassReadiness`

### 6.4 Lifecycle state

The operator or endorsement state at the current moment.

Recommended lifecycle states:

- `requested`
- `sponsored`
- `training`
- `certifiedPendingActivation`
- `active`
- `limited`
- `suspended`
- `expired`
- `offboarded`

## 7. Role and Capability Model

## 7.1 Base roles are lane anchors

Base roles define the operator's ordinary lane and default ceiling.

Recommended base-role intent:

- `supportAgent`: first-line bounded support
- `supportEngineer`: deeper technical diagnostics
- `trustAnalyst`: abuse and trust investigation
- `incidentResponder`: incident investigation and mitigation execution
- `incidentCommander`: incident-scope approval and coordination
- `securityLead`: highest-sensitivity trust, policy, and governance authority

## 7.2 Capability endorsements are the real power surface

Endorsements should express what an operator may do inside tooling and audit
policy, not just which team they sit on.

Important rule:

- an operator may hold a base role without every endorsement that role could
  theoretically support

## 7.3 Recommended endorsement ceilings by base role

| Base role | Expected endorsements | Notable exclusions by default |
| --- | --- | --- |
| `supportAgent` | `caseMetadataAccess` | no `restrictedSecurityRead`, no `policyWrite`, no `breakGlassReadiness` |
| `supportEngineer` | `caseMetadataAccess`, `diagnosticTraceAccess` | no `policyWrite`, no emergency overlay |
| `trustAnalyst` | `caseMetadataAccess`, `diagnosticTraceAccess`, `restrictedSecurityRead` | no `policyWrite` by default |
| `incidentResponder` | `diagnosticTraceAccess`, limited `containmentAction` | no standing `policyWrite` by default |
| `incidentCommander` | incident-scope approval power, limited `containmentAction`, optional `evidenceExport` | no automatic break-glass |
| `securityLead` | `restrictedSecurityRead`, `evidenceExport`, `holdDisposition`, `policyWrite`, break-glass approval authority | none beyond policy limits |

Reserved overlay:

- `breakGlassOperator` should be modeled as a special enrollment layered on top
  of an already trusted base role, not a daily-use standalone lane

## 8. Certification Components

Certification should not be one checkbox.

Every privileged operator should have a certification record that references:

- base role
- endorsed capabilities
- training modules completed
- assessment or supervised validation result
- sponsor identity
- certifier or reviewer identity
- effective date
- expiry date
- linked policy version

## 8.1 Foundation certification

All privileged roles should require a shared foundation covering:

- privacy classes and data-handling rules
- case and incident scope law
- audit and note discipline
- misuse and escalation reporting
- support versus trust versus incident lane separation

## 8.2 Capability-specific certification

Higher-risk endorsements should require dedicated modules.

Examples:

- `diagnosticTraceAccess`: tracing limits, customer-scope boundaries
- `restrictedSecurityRead`: trust-signal interpretation and confidentiality
- `evidenceExport`: export minimization, evidence handling, and retention
- `containmentAction`: customer impact, rollback, and blast-radius judgment
- `policyWrite`: staged rollout, rollback, and governance review expectations
- `breakGlassReadiness`: emergency criteria, approval path, timer discipline,
  and post-use review expectations

## 8.3 Supervised activation

For elevated or emergency capabilities, certification should include either:

- a supervised shadow period
- a tabletop or scenario validation
- a sponsor sign-off plus security or governance reviewer sign-off

## 9. Lifecycle Flow

Recommended happy-path lifecycle:

1. access requested
2. sponsoring owner assigned
3. foundation training completed
4. capability-specific training completed
5. assessment or supervised validation completed
6. certification granted
7. activation approved
8. active use under review and renewal rules

## 9.1 `requested`

Initial state for a proposed role or endorsement.

Required inputs:

- requested base role or endorsement
- business reason
- sponsoring owner

## 9.2 `sponsored`

The operator has an accountable sponsor and an approved training path, but no
privileged capability is active yet.

## 9.3 `training`

The operator is completing required modules, exercises, or supervised work.

Training status should be durable and queryable by governance tooling.

## 9.4 `certifiedPendingActivation`

The operator passed certification, but active access is not yet enabled.

Use this when:

- scheduling activation
- waiting for tool enrollment
- waiting for access-review package completion

## 9.5 `active`

The operator holds current certification and policy allows the role or
endorsement to be exercised.

## 9.6 `limited`

The operator retains a reduced subset of power because one or more conditions
changed.

Examples:

- routine support remains active while export power is removed
- incident diagnostics remain active while containment is paused

## 9.7 `suspended`

The operator temporarily loses active use pending review or corrective action.

Examples:

- overdue certification
- security concern
- open governance investigation
- repeated denied or anomalous actions

## 9.8 `expired`

The operator or endorsement timed out because renewal did not complete in time.

Expiry should be automatic and fail closed.

## 9.9 `offboarded`

The operator is no longer eligible for the role because employment, engagement,
team fit, or business need ended.

## 10. Provisional Access Model

Provisional access may exist only as a bounded bridge to full certification.

Recommended rules:

- sponsor required
- exact scope required
- explicit expiry required
- limited to the minimum endorsement set needed
- no standing `policyWrite`
- no standing `breakGlassReadiness`

Recommended maximum posture:

- `routinePrivileged` provisional access: short and case-bound
- `elevatedPrivileged` provisional access: rarer and shorter still
- `emergencyPrivileged` provisional enrollment: not allowed through provisional
  status

Important rule:

- provisional access must be visually and operationally distinct from normal
  certified activation

## 11. Renewal and Recertification

STS should separate recurring certification from access review.

Access review asks:

- should this person still have the power

Certification renewal asks:

- is this person still current and fit to use the power safely

### Recommended renewal posture

- routine capabilities: annual certification renewal
- elevated capabilities: semiannual certification renewal
- emergency readiness: quarterly renewal plus post-use fitness review

These windows may tighten later, but the structure should exist now.

## 12. Inactivity and Re-entry

Inactivity should not preserve strong access indefinitely.

Recommended posture:

- routine operators refresh after long inactivity
- elevated operators refresh sooner
- emergency operators require drills, refresh, or explicit review to stay ready

Re-entry after inactivity should prefer:

- refresher training
- sponsor re-attestation
- limited reactivation first when risk is higher

## 13. Fail-Closed Triggers

Any of the following should be able to narrow, suspend, or expire access:

- overdue certification renewal
- overdue privileged access review
- expired exception record
- role or team change
- inactive sponsor or manager chain
- repeated denied access attempts
- audit anomaly or governance finding
- security incident implicating the operator, device, or tooling family
- inactive use exceeding policy

Important rule:

- the system should not wait for a manual cleanup pass to remove stale power

## 14. Break-Glass Enrollment Model

Break-glass readiness should be treated as a rare overlay, not a default
attribute of high-trust operators.

Recommended rules:

- base role plus strong standing trust required first
- dedicated emergency training required
- dedicated reviewer or approver path required
- frequent renewal required
- every actual break-glass use forces immediate follow-up review

Repeated break-glass use should trigger:

- governance review
- capability narrowing or retraining if needed
- possible removal from emergency enrollment

## 15. Audit and Governance Integration

Lifecycle and certification events should use the canonical operator families.

Recommended event examples:

- `operator.governance.role_requested`
- `operator.governance.sponsorship_granted`
- `operator.governance.training_completed`
- `operator.governance.certification_granted`
- `operator.governance.activation_granted`
- `operator.governance.capability_limited`
- `operator.governance.suspended`
- `operator.governance.certification_expired`
- `operator.governance.role_removed`
- `operator.review.opened`
- `operator.review.closed`

Recommended required fields:

- `operatorUserID`
- `baseRole`
- `capabilitySet`
- `certificationID`
- `sponsorUserID`
- `reviewerUserID`
- `policyVersion`
- `effectiveUntil`
- `reason`

## 16. Review Package Requirements

When renewing or reactivating a privileged operator, the review package should
include:

- current lifecycle state
- current endorsements
- certification age and expiry
- recent operator-family event summary
- recent denied-action or anomaly summary
- open exceptions
- training completion evidence
- sponsor and manager attestation where policy requires

## 17. Phased Delivery

## Phase 1

- freeze lifecycle states
- freeze role and endorsement vocabulary
- define certification record shape
- emit governance events for request, certification, activation, suspension,
  expiry, and removal

## Phase 2

- add structured training workflows
- add renewal dashboards and stale-cert alerts
- add provisional-access workflows with automatic expiry

## Phase 3

- add scenario drills and readiness attestations for emergency overlays
- add anomaly-assisted governance review
- add richer role fitness scoring if enterprise posture requires it later

## 18. Final Recommendation

Lock this now:

- privileged operator power in STS should require both role assignment and
  current certification
- stronger capabilities should be modeled as endorsements, not assumed from
  title alone
- provisional access should be explicit, rare, and never a shortcut to
  emergency power
- lifecycle truth should fail closed on stale renewal, stale review, or
  governance concern
- operator lifecycle events should be durable audit objects, not hidden admin
  metadata

If STS gets this boundary right now, support, trust, incident, policy, and
break-glass access can scale without losing accountability or operational
clarity.

## 19. Recommended Next Planning Document

Create next:

- `03_Media_Library/STS_Review_Artifact_Retention_and_Project_Handoff_Policy_v1.md`

Reason:

- the operator plane now has governance shape, so the next unresolved seam is
  how retained review artifacts move between trust, support, review, and
  project-facing media workflows without breaking lineage or privacy

End of document.
