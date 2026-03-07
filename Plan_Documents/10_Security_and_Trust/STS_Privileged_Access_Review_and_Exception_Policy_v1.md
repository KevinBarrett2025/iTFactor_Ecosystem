# STS Privileged Access Review and Exception Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how STS should review standing privileged access, how temporary access exceptions should be granted, and how both should be expired, narrowed, or revoked over time.

It answers:

1. How privileged operator access should be reviewed after initial grant
2. Which review cadences and event-driven triggers must exist
3. What counts as an access exception versus normal privileged use
4. How exceptions should be approved, bounded, and retired
5. How review outcomes and exception lifecycles must appear in audit
6. How STS can keep operator power from silently expanding as the ecosystem grows

This is a security and governance-boundary spec.
It is not a staffing guide or HR policy.

## 2. Core Decision

Recommendation:

- Treat every standing privileged entitlement as temporary in principle and subject to recurring review.
- Require both periodic and event-driven access reviews across support, trust, incident, policy, evidence, and break-glass capability holders.
- Model exceptions as explicit named records with owner, scope, reason, compensating controls, and hard expiry.
- Separate routine standing access review from emergency break-glass review and from day-to-day operator session activity.
- Fail closed when review is overdue, training is stale, certification is missing, or an exception expires.

This is the correct Apple-grade foundation:

- power stays justified
- drift gets caught
- exceptions stay exceptional
- the operator plane remains governable as it scales

## 3. Why This Matters

Without a review and exception policy, internal access will almost certainly drift toward the weakest operational shape:

- operators keep access long after they need it
- old escalation grants quietly become permanent
- exception logic moves into side channels and tribal knowledge
- break-glass gets used as a repeat workaround
- nobody can prove why sensitive access still exists

The right model is:

- standing access is reviewed
- exceptions are explicit
- expiry is real
- reviewers see actual evidence
- every higher-risk grant gets stronger scrutiny

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Support_Access_and_Incident_Response_Model_v1.md`
- `STS_Privileged_Tooling_and_Break_Glass_Policy_v1.md`
- `STS_Security_Operator_Event_Family_Map_v1.md`
- `STS_Audit_Retention_and_Privacy_Policy_v1.md`
- `STS_Security_Trust_and_Attestation_Plan_v1.md`

It turns the operator-lane and tooling model into a governance contract:

- who still needs privileged power
- when that question must be re-asked
- how temporary exceptions are approved
- what happens when review is late or an exception expires

## 5. Product Laws

## Law 1: No standing privileged access is forever

Every standing privileged grant must have an owning role, review path, and continued-need test.

## Law 2: Higher power means shorter review cycles

Roles and capabilities with stronger access require more frequent review and stronger evidence.

## Law 3: Exceptions are named objects, not side conversations

If STS must go outside the normal role or policy model, that must exist as an explicit exception record.

## Law 4: Break-glass is not a standing-access exception

Emergency use is governed separately and reviewed after each event.
Repeated break-glass use should trigger governance review, not normalize hidden standing power.

## Law 5: Expiry must be real

Overdue reviews, expired approvals, stale certifications, and expired exceptions should default toward suspension, narrowing, or revocation.

## Law 6: Compensating controls must be explicit

If an exception increases risk, the controls that offset that risk must be recorded and reviewable.

## Law 7: Review outcomes must be auditable

Review creation, reviewer assignment, decision, narrowing, extension, revocation, and exception closure must emit operator-family audit events.

## Law 8: Governance must prefer narrowing over grandfathering

When the system changes, existing power should not be silently carried forward just because it already exists.

## 6. Foundational Vocabulary

These terms should be locked now.

## 6.1 Standing privileged entitlement

A durable operator capability granted outside a single short-lived session.

## 6.2 Access review

A formal decision process that determines whether a standing privileged entitlement should be retained, narrowed, suspended, or revoked.

## 6.3 Review package

A bounded evidence set used to support an access review.

## 6.4 Exception

A documented temporary deviation from the normal privileged-access policy, role boundary, approval path, or scope model.

## 6.5 Exception owner

The named accountable person responsible for the exception remaining justified, bounded, and timely closed.

## 6.6 Compensating control

An additional control used to reduce the risk introduced by an exception.

## 6.7 Certification

A formal reviewer assertion that an entitlement or exception remains appropriate.

## 6.8 Governance trigger

An event that forces or accelerates review outside the ordinary periodic cadence.

## 7. Access Surfaces That Require Review

The review system should cover more than just role names.

Reviewable standing access should include:

- operator role assignments
- privileged tooling family access
- sensitive data-class access
- export capability
- containment capability
- policy-write capability
- evidence-hold capability
- break-glass capability enrollment

Important rule:

- if a power can materially alter trust, privacy, or customer data visibility, it needs review coverage

## 8. Recommended Risk Tiers for Review

Review policy should align with the privileged risk tiers already defined.

Recommended tiers:

- `routinePrivileged`
- `elevatedPrivileged`
- `emergencyPrivileged`

## 8.1 `routinePrivileged`

Examples:

- bounded support metadata access
- narrow technical diagnostics

Recommended posture:

- periodic review required
- manager or access owner review acceptable where policy permits

## 8.2 `elevatedPrivileged`

Examples:

- restricted trust-read access
- evidence export capability
- policy-write capability
- stronger containment actions

Recommended posture:

- shorter cadence
- security or tool-owner involvement
- stronger justification and evidence expectations

## 8.3 `emergencyPrivileged`

Examples:

- break-glass capability enrollment
- emergency-only containment powers

Recommended posture:

- very narrow operator pool
- frequent standing-capability review
- mandatory post-use review after every activation

## 9. Review Cadence Model

STS should define both periodic and event-driven review.

Recommended periodic cadence:

- `routinePrivileged`: quarterly
- `elevatedPrivileged`: monthly or every 30 days
- `emergencyPrivileged` capability enrollment: monthly plus per-use review

These numbers may evolve, but a cadence model must exist from day one.

## 10. Event-Driven Review Triggers

Periodic review is not enough.

Recommended governance triggers:

- role change
- team or reporting-line change
- prolonged inactivity
- failed or expired certification
- tool family change or entitlement expansion
- security incident involving the operator or tool
- repeated break-glass usage
- repeated denied access attempts
- exception nearing expiry
- open exception older than policy allows
- audit anomaly or oversight finding

Any of these should be able to force accelerated review.

## 11. Review Inputs

Reviews should use an actual evidence package, not memory or assumptions.

Recommended review-package inputs:

- current role and entitlements
- last review decision
- recent operator-family event summaries
- recent scope usage by tool family
- exception records still open
- training or certification status
- case and incident workload relevance
- inactivity window
- any oversight or anomaly findings

Important rule:

- reviewers should see what power was actually used, not just what was granted

## 12. Review Outcomes

The system should support a small set of clear review outcomes.

Recommended outcomes:

- `retain`
- `narrow`
- `suspend`
- `revoke`
- `convertToException`
- `escalateForSecondaryReview`

## 12.1 `retain`

Use when:

- continued need is proven
- usage matches role
- no unresolved risk signals exist

## 12.2 `narrow`

Use when:

- the operator still needs access, but less than they currently hold

## 12.3 `suspend`

Use when:

- justification is incomplete
- training expired
- review is overdue
- risk needs clarification

## 12.4 `revoke`

Use when:

- continued need no longer exists
- role changed materially
- policy violation or governance failure requires removal

## 12.5 `convertToException`

Use when:

- ordinary standing access is no longer justified
- a narrower, temporary exception is the correct interim state

## 12.6 `escalateForSecondaryReview`

Use when:

- reviewer confidence is low
- risk is unusually high
- policy conflict exists

## 13. Exception Model

Exceptions should be structured and rare.

Recommended exception classes:

- `scopeExpansionException`
- `sensitiveReadException`
- `actionAuthorityException`
- `exportException`
- `durationExtensionException`
- `reviewTimingException`

Important rule:

- an exception should name the normal rule it is bypassing

## 13.1 `scopeExpansionException`

Use when:

- an operator temporarily needs access to a broader project, account, or incident scope than normal policy grants

## 13.2 `sensitiveReadException`

Use when:

- an operator temporarily needs access to a more sensitive data class than their standing posture allows

## 13.3 `actionAuthorityException`

Use when:

- an operator temporarily needs a stronger containment or remediation action than their standing role permits

## 13.4 `exportException`

Use when:

- a normally restricted evidence or audit export is temporarily justified

## 13.5 `durationExtensionException`

Use when:

- a temporary elevated grant must last slightly longer than normal bounded policy allows

## 13.6 `reviewTimingException`

Use when:

- a periodic review cannot be completed on time for a documented reason

Rules:

- this should be rare
- it should never become a quiet bypass for stale governance

## 14. Required Exception Fields

Every exception record should include at minimum:

- `exceptionID`
- `exceptionType`
- `normalPolicyRuleBypassed`
- `requestedBy`
- `exceptionOwner`
- `approverID`
- `riskTier`
- `businessReason`
- `caseID` or `incidentID` when applicable
- `requestedScope`
- `compensatingControls`
- `grantedAt`
- `expiresAt`
- `reviewAt`
- `status`
- `linkedAuditRefs`

Recommended statuses:

- `requested`
- `approved`
- `active`
- `expiringSoon`
- `expired`
- `closed`
- `revoked`
- `rejected`

## 15. Approval Rules

Exception approval should scale with risk.

Recommended model:

- low-risk temporary scope exceptions: manager or tool owner approval
- elevated privileged exceptions: security or incident authority approval
- export or sensitive-read exceptions: second-party approval
- break-glass use: separate emergency approval path, not this exception path

Important rule:

- requester should not self-approve

## 16. Compensating Controls

Exceptions should not exist without additional controls when risk rises.

Recommended compensating controls:

- shorter session duration
- reduced visible fields
- stricter audit sampling
- mandatory paired review after use
- restricted environment or tool surface
- narrower export format
- temporary read-only enforcement

## 17. Expiry and Closure Rules

Exceptions must die on time.

Recommended rules:

- every exception has a hard expiry
- expired exceptions auto-deactivate
- extension requires a new recorded decision, not implicit carry-forward
- closed exceptions retain audit history but not active power

Important rule:

- repeat renewals should trigger governance escalation

## 18. Review and Exception Audit Requirements

This policy should emit operator-family events consistently.

Recommended event families:

- `operator.governance.*` for standing entitlement changes and scheduled review triggers
- `operator.review.*` for review opened, assigned, decided, and closed
- `operator.approval.*` for exception and elevated-access approvals
- `operator.scope.*` when actual standing scope changes
- `operator.break_glass.*` for emergency flows, not routine exceptions

Important rule:

- audit should show both the governance decision and the actual entitlement change

## 19. Failure Handling

The policy should fail closed under governance breakdown.

## 19.1 Overdue review

Behavior:

- notify reviewers and owner
- if grace window expires, suspend or narrow affected standing access by policy

## 19.2 Expired training or certification

Behavior:

- suspend higher-risk access until recertified

## 19.3 Exception expired

Behavior:

- remove exception-derived access automatically
- emit closure and expiry events

## 19.4 Unreviewed repeated exception usage

Behavior:

- escalate to governance review
- consider narrowing the standing role model or tooling boundary

## 20. Relationship to Break-Glass

Break-glass should remain separate.

Important rules:

- break-glass is emergency use, not an exception class for convenience
- repeated break-glass usage should trigger governance review
- holding break-glass capability requires its own periodic review
- every break-glass activation requires post-event review regardless of standing certification state

## 21. Phased Delivery

## Phase 1

- standing privileged entitlement registry
- periodic review cadence by risk tier
- explicit exception records with hard expiry
- review and exception audit events

## Phase 2

- event-driven governance triggers
- richer review packages based on operator-family usage
- auto-suspension for stale review or certification failures

## Phase 3

- oversight dashboards for exception debt and review posture
- anomaly-informed review acceleration
- stronger enterprise reporting and approval workflows

## 22. Final Recommendation

Lock this now:

- every standing privileged grant in STS must have a review path
- higher-risk power must be reviewed more often
- exceptions must be explicit, owned, compensated, and hard-expiring
- overdue review and expired exception should fail closed
- repeated exceptions and repeated break-glass use should trigger governance scrutiny, not quiet normalization

If STS gets this boundary right now, the internal operator plane can scale without turning temporary need into permanent unchecked power.
