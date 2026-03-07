# STS Admin and Audit Event Taxonomy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the canonical audit and admin-event taxonomy for the STS ecosystem.

It answers:

1. Which actions must generate auditable events
2. How audit events differ from analytics or debug logging
3. What event families, naming rules, and required fields should exist
4. How client, service, and admin actions should correlate
5. What privacy, retention, and evidence rules should guide event design
6. Which next specs are needed to make the taxonomy operational

This is a security and systems-boundary spec.
It is not a compliance filing or a logging implementation ticket list.

## 2. Core Decision

Recommendation:

- Define one cross-platform, versioned audit taxonomy for security-significant, trust-significant, and admin-significant events.
- Keep audit events separate from product analytics, crash logs, and debug traces.
- Make audit events structured, explicit, privacy-aware, and stable enough for support, abuse investigation, and future enterprise reporting.
- Require actor, target, resource, action, outcome, and correlation context on every serious event.
- Treat admin and support tooling as first-class audit emitters, not privileged blind spots.

This is the correct foundation for an Apple-grade, enterprise-worthy product.

## 3. Why This Matters

Without a canonical taxonomy, STS will accumulate:

- inconsistent event names
- missing fields across clients and services
- weak abuse investigation trails
- no reliable support evidence path
- hidden admin actions with no durable trace
- privacy risk from ad hoc logging

The right model is:

- one event language
- versioned schemas
- explicit reason codes
- explicit outcome states
- privacy-aware payload boundaries
- durable correlation across client and service layers

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Security_Trust_and_Attestation_Plan_v1.md`
- `STS_Live_Session_Trust_Abuse_Scenarios_v1.md`
- `STS_Command_Ack_and_Stale_Command_Policy_v1.md`
- `STS_Signaling_Service_Architecture_v1.md`
- `STS_Project_and_Asset_Management_Spec_v1.md`

It converts those product and trust rules into one auditable event language that can later drive:

- support investigation
- abuse review
- incident response
- admin oversight
- future enterprise exports

## 5. Product Laws

## Law 1: Audit is not analytics

Product usage analytics, performance telemetry, and debugging traces must not be mistaken for the formal audit ledger.

## Law 2: Every privileged action needs an event

If an action changes trust, access, permissions, session scope, project visibility, or admin policy, it must emit an audit event.

## Law 3: Event names must be stable and versioned

Human-friendly labels may change in UI, but canonical event names and schema versions must remain stable enough for investigation tooling.

## Law 4: Context beats verbosity

Do not log sensitive content unnecessarily.
Do log enough actor, target, resource, reason, and outcome context to reconstruct what happened.

## Law 5: Admin tools are never invisible

Support and admin operations must emit first-class audit events with operator identity and reason context.

## Law 6: One action may create multiple correlated events

Client, authority, service, and admin systems may each emit related events, but they must share correlation identifiers.

## Law 7: Outcome is mandatory

Every serious audit event must express:

- attempted
- allowed
- denied
- applied
- revoked
- failed
- expired

or another explicit outcome state.

## Law 8: Privacy must be designed in

Sensitive user content, raw script text, full media URIs, and secret material should not be stored casually in audit records.

## 6. Scope

This taxonomy covers:

- identity and account security events
- device and app trust events
- live-session trust and access events
- command and control events
- review and media access events
- project and asset administration events
- support and admin tooling events
- policy and configuration events
- data lifecycle and retention events

It does not replace:

- crash reporting
- product analytics
- low-level debug tracing
- performance profiling

Those systems may correlate to audit, but they are not the audit system.

## 7. Foundational Vocabulary

These terms should be locked now.

## 7.1 Audit event

A structured, durable record of a security-significant, trust-significant, permission-significant, or admin-significant action or state transition.

## 7.2 Admin event

An audit event caused by a privileged human operator or privileged system action.

## 7.3 Actor

The principal that initiated or directly caused the event.

Examples:

- end user
- coach
- owner
- admin operator
- service principal
- automated policy engine

## 7.4 Target

The principal or object acted on.

Examples:

- participant
- session
- project
- review grant
- asset
- account

## 7.5 Resource

The concrete object reference associated with the event.

Examples:

- `sessionID`
- `projectID`
- `assetID`
- `participantID`
- `inviteID`

## 7.6 Action

The attempted or completed operation.

Examples:

- approve
- revoke
- pull
- import
- delete
- unlock
- override

## 7.7 Outcome

The result of the action.

Examples:

- allowed
- denied
- applied
- completed
- rejected
- expired
- failed

## 7.8 Reason code

A bounded machine-readable explanation for why the outcome occurred.

## 7.9 Correlation ID

A shared identifier joining related events across multiple components.

## 7.10 Evidence class

The type of supporting diagnostic or proof that may be attached or linked.

Examples:

- structured ledger entry
- session trace
- policy snapshot
- operator note

## 8. Event System Layers

The audit model should recognize distinct emitting layers.

## 8.1 Client-side authority events

Generated by the iPhone or iPad authority client when it makes trust or session decisions.

## 8.2 Client-side remote events

Generated by the Mac coach or owner client when it requests actions or receives outcomes that matter to audit.

## 8.3 Service-side audit events

Generated by signaling, identity, audit, storage, or policy services.

## 8.4 Admin-tool events

Generated by support consoles, internal tooling, policy consoles, or emergency override systems.

## 8.5 Derived investigation events later

Generated when support or policy systems annotate, classify, or escalate incidents.

These should exist later, but should still use the same taxonomy discipline.

## 9. Canonical Event Shape

Every serious event should share a common core envelope.

Recommended required fields:

- `eventID`
- `taxonomyVersion`
- `eventName`
- `eventFamily`
- `occurredAt`
- `recordedAt`
- `environment`
- `actorType`
- `actorUserID` optional when applicable
- `actorDeviceID` optional when applicable
- `actorClientInstanceID` optional when applicable
- `targetType`
- `targetID` optional when applicable
- `resourceType`
- `resourceID`
- `action`
- `outcome`
- `reasonCode` optional but strongly recommended
- `severity`
- `correlationID`
- `sessionID` optional
- `projectID` optional
- `sourceComponent`

Recommended optional fields:

- `participantID`
- `inviteID`
- `commandID`
- `assetID`
- `reviewGrantID`
- `policyVersion`
- `retentionClass`
- `privacyClass`
- `operatorNoteRef`

## 10. Naming Convention

Event names should be stable, dot-delimited, and domain-first.

Recommended shape:

`<family>.<resource>.<action>.<outcome>`

Examples:

- `identity.account.sign_in.allowed`
- `session_access.participant.approve.allowed`
- `session_access.participant.revoke.applied`
- `command.intent.evaluate.rejected_stale`
- `media_access.review_grant.revoke.applied`
- `policy_admin.policy.update.applied`

Do not build the system around free-form English log messages.

## 11. Severity Model

Recommended initial severity classes:

- `info`
- `notice`
- `warning`
- `high`
- `critical`

Guidance:

- `info`: normal, low-risk audit trail
- `notice`: meaningful but expected security or admin activity
- `warning`: denied, abnormal, or suspicious activity
- `high`: strong abuse signal, privileged override, or material trust break
- `critical`: emergency security or operational incident

Severity is for triage.
It should not replace explicit outcome or reason code.

## 12. Privacy Classes

Recommended privacy classes:

- `minimal`
- `sensitiveMetadata`
- `restrictedSecurity`

Guidance:

- `minimal`: safe operational context only
- `sensitiveMetadata`: includes user, project, or session references requiring stricter access
- `restrictedSecurity`: privileged internal security records or operator actions

Raw creative content should generally not live in the audit record itself.

## 13. Retention Classes

Recommended retention classes:

- `shortOperational`
- `standardAudit`
- `extendedSecurity`
- `legalHold` later

Exact durations can be defined in a later retention spec.
The important requirement now is that retention class exists as a first-class field.

## 14. Event Families

The first serious taxonomy should have clear event families.

## 14.1 `identity`

Use for:

- sign-in attempts
- passkey registration
- passkey assertion
- account recovery actions
- session token issuance and revocation

## 14.2 `device_trust`

Use for:

- app attestation results
- device risk classification
- remembered-device changes later
- suspicious client posture decisions

## 14.3 `session_access`

Use for:

- invite create or revoke
- join request create
- approval
- denial
- participant connect, disconnect, expire, revoke
- reconnect allow or deny

## 14.4 `command`

Use for:

- command submission
- command evaluation
- command rejection
- command apply
- command completion
- command supersession

## 14.5 `media_access`

Use for:

- review grant create or revoke
- review artifact fetch allow or deny
- owner-to-director pull request and completion
- shared scope changes

## 14.6 `project_asset`

Use for:

- project create, archive, delete
- asset import, attach, promote, remove
- export and archive operations where provenance matters

## 14.7 `policy_admin`

Use for:

- role or permission changes
- policy changes
- entitlement or feature-flag changes
- support overrides

## 14.8 `data_lifecycle`

Use for:

- delete requests
- purge operations
- retention changes
- archive actions
- restore actions later

## 14.9 `incident`

Use later for:

- abuse case creation
- operator escalation
- investigation annotation
- final disposition

Do not overbuild incident workflows now, but reserve the family.

## 15. Required Canonical Events

The initial taxonomy should explicitly require at least these events.

## 15.1 Identity and account events

- `identity.account.sign_in.allowed`
- `identity.account.sign_in.denied`
- `identity.passkey.register.applied`
- `identity.passkey.assert.allowed`
- `identity.session.issue.applied`
- `identity.session.revoke.applied`

## 15.2 Device and trust events

- `device_trust.app_attest.verify.allowed`
- `device_trust.app_attest.verify.denied`
- `device_trust.client_risk.classify.completed`
- `device_trust.client_risk.block.applied`

## 15.3 Session access events

- `session_access.invite.create.applied`
- `session_access.invite.redeem.allowed`
- `session_access.join_request.create.applied`
- `session_access.participant.approve.allowed`
- `session_access.participant.deny.denied`
- `session_access.participant.connect.allowed`
- `session_access.participant.disconnect.observed`
- `session_access.participant.reconnect.allowed`
- `session_access.participant.reconnect.denied`
- `session_access.participant.revoke.applied`

## 15.4 Command events

- `command.intent.submit.applied`
- `command.intent.evaluate.allowed`
- `command.intent.evaluate.rejected_permission`
- `command.intent.evaluate.rejected_state`
- `command.intent.evaluate.rejected_stale`
- `command.intent.evaluate.rejected_revoked`
- `command.intent.apply.applied`
- `command.intent.complete.completed`
- `command.intent.supersede.applied`

## 15.5 Media and review events

- `media_access.review_grant.create.applied`
- `media_access.review_grant.revoke.applied`
- `media_access.review_fetch.allowed`
- `media_access.review_fetch.denied`
- `media_access.owner_pull.request.applied`
- `media_access.owner_pull.complete.completed`
- `media_access.owner_pull.fail.failed`

## 15.6 Project and asset events

- `project_asset.project.create.applied`
- `project_asset.asset.import.applied`
- `project_asset.asset.attach.applied`
- `project_asset.asset.promote.applied`
- `project_asset.asset.remove.applied`
- `project_asset.project.archive.applied`
- `project_asset.export.create.applied`

## 15.7 Policy and admin events

- `policy_admin.role.update.applied`
- `policy_admin.feature_flag.update.applied`
- `policy_admin.support_access.begin.allowed`
- `policy_admin.support_access.end.completed`
- `policy_admin.override.apply.applied`
- `policy_admin.override.rollback.applied`

## 15.8 Data lifecycle events

- `data_lifecycle.delete.request.applied`
- `data_lifecycle.delete.execute.completed`
- `data_lifecycle.purge.execute.completed`
- `data_lifecycle.retention.update.applied`

## 16. Reason Code Model

Reason codes should be bounded and reusable.

Recommended initial reason-code groups:

- `permission_*`
- `policy_*`
- `state_*`
- `stale_*`
- `revoked_*`
- `expired_*`
- `risk_*`
- `operator_*`
- `storage_*`
- `integrity_*`

Examples:

- `permission_role_not_allowed`
- `state_recording_lockout`
- `stale_authority_epoch_mismatch`
- `revoked_participant_grant`
- `expired_invite`
- `risk_high_confidence_abuse_signal`
- `storage_insufficient_capacity`

## 17. Correlation Rules

The system should be able to stitch related events together without guessing.

Recommended correlation identifiers:

- `correlationID` for the end-to-end flow
- `traceID` for transport or service tracing later
- `sessionID` for live session flows
- `projectID` for Mac project flows
- `commandID` for command flows
- `operatorActionID` for admin-tool actions

Example:

- a coach submits a command
- signaling delivers it
- authority rejects it as stale
- remote UI shows rejection

Those may be separate events, but they should all share one correlation path.

## 18. Event Source Rules

Every event should record its source component explicitly.

Recommended sources:

- `STSCaptureAuthority`
- `STSDirectorRemote`
- `STSDirectorOwner`
- `STSIdentityService`
- `STSSignalingService`
- `STSAuditService`
- `STSPolicyService`
- `STSAdminConsole`
- `STSSupportTool`

This matters for investigation and trust weighting.

## 19. Redaction Rules

The taxonomy should define what must not be logged inline.

Do not store inline unless explicitly justified:

- full script bodies
- full note text by default
- raw media paths to private backups
- secret tokens
- authentication assertions
- full command payloads when they contain sensitive user content

Instead prefer:

- identifiers
- hashes
- short reason codes
- redacted payload summaries
- linked evidence references where access is restricted

## 20. Client and Service Responsibilities

## 20.1 Client responsibilities

Clients should emit:

- actor-side trust decisions
- local permission or approval actions
- user-visible administrative actions
- local result context where service-only logging would be insufficient

## 20.2 Service responsibilities

Services should emit:

- canonical allow or deny events
- token issuance and revocation events
- policy-evaluation results
- admin-tool access events
- durable event ingestion success or failure later

## 20.3 Audit service responsibilities

The audit service should:

- validate event shape
- preserve versioned schemas
- apply retention class
- reject malformed privileged events
- expose investigation-safe query surfaces later

It should not silently rewrite event meaning.

## 21. Support and Admin Tooling Rules

Support tooling is a privileged surface and should be auditable by default.

Required operator fields:

- `operatorUserID`
- `operatorRole`
- `operatorActionID`
- `reasonCode`
- `ticketOrCaseRef` optional but recommended
- `approvedBy` later for the most sensitive actions

Required admin event classes:

- support session opened
- record viewed where access is sensitive
- override applied
- override removed
- policy changed
- incident annotated

## 22. Investigation and Evidence Rules

Audit events should be designed to support evidence assembly later.

An investigation-ready event should help answer:

- who did it
- to what
- from where
- under what role and policy
- whether it succeeded
- why it was allowed or denied
- what else in the same flow happened next

Audit should not rely on reading raw logs by hand.

## 23. Test Requirements

The taxonomy itself needs validation.

Required test groups:

1. every required canonical event name serializes and validates
2. missing required actor or resource fields fail schema validation
3. sensitive event types reject forbidden inline payloads
4. correlated flows can be reconstructed across client and service events
5. revoked participant flows generate the correct deny and revoke event chain
6. support override paths always emit operator context

## 24. Non-Goals for This Phase

Do not overbuild now:

- full enterprise SIEM connector catalog
- legal-hold workflow details
- custom reporting dashboards
- every possible future incident-management feature

Those can come later.
The urgent need now is one canonical event language.

## 25. Required Follow-On Specs

This document creates hard dependencies for follow-on planning:

1. `03_Media_Library/STS_Capture_Library_Metadata_Index_Model.md`
2. `04_Realtime/STS_Command_Capability_and_State_Matrix.md`
3. `10_Security_and_Trust/STS_Audit_Retention_and_Privacy_Policy.md`

Without those, the event taxonomy will exist but key details around metadata scope, command policy, and retention/privacy will still be underspecified.

## 26. Phased Delivery Guidance

## Phase A1: Baseline audit language

Must include:

- common event envelope
- event naming rules
- canonical family list
- required core security and session events
- operator event requirement for support tooling

## Phase A2: Hardened investigation quality

Add:

- bounded reason-code catalogs
- stronger correlation rules
- schema validation gates
- sensitive-payload redaction policy

## Phase A3: Enterprise-ready audit posture

Add:

- retention and privacy policy enforcement
- advanced admin approval chains
- external reporting or SIEM adapters if needed
- richer incident lifecycle taxonomy

## 27. Final Recommendation

STS should treat audit as a product contract, not as leftover logging.

That means:

- one stable event language
- audit separate from analytics
- every privileged or trust-significant action recorded
- explicit actor, target, action, outcome, and reason
- admin tooling fully visible
- privacy-aware payload boundaries

If STS holds those lines now, future support, abuse investigation, and enterprise hardening will have a real foundation instead of a forensic mess.
