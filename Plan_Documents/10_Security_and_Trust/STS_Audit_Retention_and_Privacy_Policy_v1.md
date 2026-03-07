# STS Audit Retention and Privacy Policy

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the retention, privacy, access, and purge policy for STS audit data.

It answers:

1. How audit records should be classified
2. How long each class of audit data should be retained
3. Which operators and systems may access which audit classes
4. How privacy requests, deletion, and revocation interact with required audit evidence
5. How audit records relate to evidence packs, diagnostics, and investigation artifacts
6. Which control rules must exist before enterprise-grade support and admin tooling can scale

This is the control-plane companion to:

- `STS_Admin_and_Audit_Event_Taxonomy_v1.md`
- `STS_Security_Trust_and_Attestation_Plan_v1.md`
- `STS_Live_Session_Trust_Abuse_Scenarios_v1.md`
- `STS_Device_Validation_Runbook_and_Evidence_Pack_v1.md`

## 2. Core Decision

Recommendation:

- Treat audit data as sensitive product data with explicit privacy and retention classes.
- Require every canonical audit event to declare both a `retentionClass` and a `privacyClass`.
- Minimize payloads by default and keep raw media, full script text, and secret material out of routine audit records.
- Make access to audit data role-scoped, environment-scoped, purpose-scoped, and itself auditable.
- Separate the durable audit ledger from transient logs, analytics, and evidence attachments.
- Allow privacy deletion and revocation flows to reduce user-visible product data without silently destroying audit records that must be retained for security, abuse review, or enterprise support.

This is the correct foundation if STS wants an Apple-grade privacy posture without weakening security or future enterprise reporting.

## 3. Why This Matters

Without a policy like this, STS will accumulate the worst version of both worlds:

- too much sensitive data in logs
- unclear retention windows
- support operators with overly broad access
- privacy deletion flows that break investigations
- security data kept forever without a clear reason
- evidence packs that cannot be reconciled to canonical audit truth

The right model is:

- classified records
- bounded retention
- least-privilege access
- durable but minimal audit payloads
- explicit hold and purge workflows
- auditable operator access

## 4. Role in the Ecosystem

This document makes the audit taxonomy operational.

The event taxonomy defines:

- what events exist
- how they are named
- what fields they need

This policy defines:

- how sensitive each event is
- how long it survives
- who may see it
- how it is redacted or pseudonymized
- how linked evidence is handled
- how purge and legal hold work

Together, these documents form the foundation for:

- trust investigations
- abuse response
- enterprise support
- admin oversight
- privacy-compliant operations

## 5. Product Laws

## Law 1: Audit data is first-class sensitive data

Audit records are not "just logs."
They must be handled as a governed data system.

## Law 2: Every audit event must declare class metadata

Every canonical audit event must carry:

- `retentionClass`
- `privacyClass`
- `eventSchemaVersion`

No classless audit records in the durable system.

## Law 3: Minimize content by default

Audit records should prefer:

- identifiers
- bounded reason codes
- state deltas
- hashes or opaque references

They should avoid:

- raw script bodies
- transcript bodies unless explicitly required
- full media paths when a stable asset ID is sufficient
- secrets, tokens, or authentication material

## Law 4: Access to audit data must be narrower than access to the product

Being able to support the product does not automatically grant full audit visibility.

## Law 5: Audit access must itself be audited

When an operator searches, exports, views, or places a hold on audit data, that action must emit an audit event.

## Law 6: Privacy deletion is not silent audit destruction

User deletion, session revocation, or asset removal may change product visibility, but required audit records must be retained according to policy unless a stronger lawful deletion rule applies.

## Law 7: Evidence packs are linked, not merged

Runbook evidence, investigation notes, screenshots, exports, and raw diagnostics may reference audit events, but they are not the same storage class as the canonical audit ledger.

## Law 8: Purge must be deliberate and auditable

Retention expiry, redaction jobs, and hold releases must be logged and reviewable.

## 6. Scope

This policy covers:

- durable audit ledger records
- linked investigation artifacts
- admin and support access to audit data
- retention and purge workflows
- privacy and deletion interactions
- environment separation between production and non-production

This policy does not define:

- application analytics retention
- raw crash-report retention
- developer debug-log behavior inside local builds
- final legal or contractual commitments

Those systems must still align to this policy where they intersect with audit, but they are not the same governed dataset.

## 7. Foundational Vocabulary

## 7.1 Retention class

A machine-readable policy category that defines the baseline retention window and purge behavior for an audit record.

## 7.2 Privacy class

A machine-readable policy category that defines the sensitivity of the payload and the minimum access restrictions.

## 7.3 Pseudonymization

Replacement or transformation of direct user-identifying fields with stable but less directly identifying references where full identity is no longer necessary for the retained purpose.

## 7.4 Hold

A policy override that prevents normal purge for a bounded reason, such as incident response, abuse investigation, or legal review.

## 7.5 Linked evidence

An external artifact related to an audit event, such as a screenshot, policy snapshot, run ledger, structured export, or operator note.

## 7.6 Evidence reference

The stable pointer from an audit event to linked evidence.
This should be a bounded identifier or secure reference, not a public filesystem path copied into broad audit results.

## 7.7 Operator access session

A privileged support or admin interaction window in which an authorized operator views or acts on audit data for an approved purpose.

## 8. Audit Data Model Requirements

Every durable audit event should include at minimum:

- `eventID`
- `eventName`
- `eventSchemaVersion`
- `occurredAt`
- `recordedAt`
- `environment`
- `actor`
- `target`
- `resourceRefs`
- `action`
- `outcome`
- `reasonCode`
- `correlationID`
- `retentionClass`
- `privacyClass`

Optional but common fields:

- `policyVersion`
- `clientBuild`
- `serviceRegion`
- `deviceTrustState`
- `operatorCaseID`
- `linkedEvidenceRefs`

## 9. Retention Classes

STS should start with four retention classes.

## 9.1 `shortOperational`

Use for lower-risk operational audit events that still need a durable window for support and troubleshooting.

Examples:

- successful low-risk admin reads
- benign state refreshes with audit significance
- low-sensitivity operator search events

Recommended default retention:

- 30 days

Notes:

- keep this class narrow
- do not downgrade security-significant events into this class to save storage

## 9.2 `standardAudit`

Use for normal security-significant, trust-significant, and admin-significant product events.

Examples:

- session approvals
- invite creation and expiry
- review access grants and revocations
- media pull authorization
- operator configuration changes

Recommended default retention:

- 365 days

This should be the default class for most canonical audit events.

## 9.3 `extendedSecurity`

Use for higher-risk or investigation-relevant security events that may need a longer window.

Examples:

- repeated join denials with abuse indicators
- attestation failure patterns
- admin override events
- policy bypass attempts
- suspicious bulk media access

Recommended default retention:

- 1095 days

This class should be assigned deliberately, not casually.

## 9.4 `legalHold`

Use for records placed under an explicit hold.

Rules:

- never assigned casually by normal product flows
- requires a hold reason and operator or policy authority
- blocks normal purge until released

Recommended retention:

- until hold release, then revert to the underlying class or disposition policy

## 10. Privacy Classes

STS should start with three privacy classes.

## 10.1 `minimal`

Lowest sensitivity audit records that still remain in the governed audit system.

Typical payload:

- bounded IDs
- event timing
- action and outcome
- generic reason codes

Examples:

- invite expired
- session join request approved
- operator viewed configuration page

## 10.2 `sensitiveMetadata`

Normal audit records that include more identifying or operationally sensitive metadata.

Typical payload:

- account or participant references
- project or asset identifiers
- device model or client build
- scoped network or trust details
- limited operator notes

Examples:

- media pull approved for a specific project
- review grant revoked for a specific participant
- command rejected due to state mismatch

## 10.3 `restrictedSecurity`

Most sensitive audit records.
Access should be tightly constrained and normally limited to security, trust, or specifically authorized incident responders.

Typical payload:

- attestation outcomes
- risk signals
- abuse investigation correlations
- enforcement reasoning
- privileged admin override context

Examples:

- device trust failure
- suspicious invite replay detection
- emergency support override
- hold placement for abuse investigation

## 11. Class Mapping Guidance

Recommended baseline mapping:

| Event family | Default retention | Default privacy |
| --- | --- | --- |
| identity and account auth | `standardAudit` | `sensitiveMetadata` |
| device trust and attestation | `extendedSecurity` | `restrictedSecurity` |
| session invite and join lifecycle | `standardAudit` | `sensitiveMetadata` |
| command submit, reject, apply | `standardAudit` | `sensitiveMetadata` |
| revocation and abuse enforcement | `extendedSecurity` | `restrictedSecurity` |
| review grant and review access | `standardAudit` | `sensitiveMetadata` |
| asset pull and import authorization | `standardAudit` | `sensitiveMetadata` |
| admin search and read access | `shortOperational` or `standardAudit` | `sensitiveMetadata` |
| admin override and policy changes | `extendedSecurity` | `restrictedSecurity` |
| purge, hold, export, and evidence actions | `extendedSecurity` | `restrictedSecurity` |

This table is the starting policy, not an excuse to avoid explicit per-event mapping.

## 12. Payload Minimization Rules

## Rule 1: Never store secrets

Do not place these in audit records:

- raw session tokens
- auth secrets
- API keys
- passkey material
- private encryption keys

## Rule 2: Avoid raw user content

Do not place these in routine audit payloads unless a narrow incident workflow explicitly requires them:

- full script text
- full transcript text
- media file bodies
- raw frame captures

## Rule 3: Prefer stable IDs over paths

Prefer:

- `projectID`
- `sessionID`
- `assetID`
- `inviteID`

Avoid broad storage paths or backup locations in common query surfaces.

## Rule 4: Truncate or hash where full values are not needed

If correlation requires a content reference, prefer:

- normalized checksum
- short opaque handle
- bounded redacted excerpt

over full body duplication.

## 13. Access Control Model

Audit access should be purpose-scoped and role-scoped.

Recommended access tiers:

## 13.1 Product support read

Can view:

- `minimal`
- approved subsets of `sensitiveMetadata`

Cannot view by default:

- `restrictedSecurity`
- raw linked investigation evidence

Use cases:

- support investigation
- user-visible session issue review
- project access troubleshooting

## 13.2 Trust and security investigation

Can view:

- `minimal`
- `sensitiveMetadata`
- `restrictedSecurity`

Can place:

- investigation holds
- escalation annotations

Use cases:

- abuse response
- suspicious access investigation
- attestation or token misuse review

## 13.3 Admin and policy operations

Can view only what is required for the change being performed.

Rules:

- configuration editors should not imply unrestricted historic audit browsing
- write privilege and audit-read privilege should be separable

## 13.4 Executive or enterprise export path later

Reserved for future enterprise reporting.

Rules:

- export scopes must be templated
- redaction must be enforceable
- bulk exports must be auditable

## 14. Access Session Rules

Every privileged audit-access session should capture:

- operator identity
- role
- approved reason or case ID
- start time
- end time
- query scope
- export scope if any

Recommended control rules:

- strong authentication for privileged access
- time-bounded sessions
- environment-specific access boundaries
- re-authentication for export or hold actions when warranted

## 15. Environment Separation

Production audit data must remain operationally separate from non-production audit data.

Rules:

- no shared ad hoc analyst tables across environments
- no copying production audit datasets into local developer stores
- synthetic fixtures should be used for most tooling work
- any approved sampled export must be bounded, redacted, and auditable

## 16. Privacy Requests and Deletion Interaction

Privacy workflows must be explicit about what changes.

## 16.1 User-visible product deletion

When a user deletes product content or revokes access:

- active product visibility should change immediately where required
- shared review access should be withdrawn according to product policy
- backup or archive behavior should follow the separate product retention model

This does not automatically delete required audit records.

## 16.2 Audit retention after user deletion

When the product receives a valid deletion request:

- product data should be removed or anonymized according to the product data policy
- audit records should be reviewed against their retention class and lawful basis
- direct identifying fields should be pseudonymized where the retained purpose allows it
- the deletion workflow itself must emit audit events

## 16.3 Revocation is not retroactive evidence destruction

If a coach loses access to a session or project, existing retained audit events about the grant, use, and revocation of that access remain valid evidence.

## 17. Linked Evidence Policy

The audit ledger should link to evidence, not absorb it wholesale.

Examples of linked evidence:

- validation run summaries
- screenshots
- structured operator notes
- policy snapshots
- exported query manifests
- attached investigation memos

Rules:

- linked evidence needs its own storage class and retention policy
- evidence references must be stable and access-controlled
- evidence may outlive or underlive the base audit record only by explicit policy
- evidence access must also be audited

## 18. Evidence Pack Relationship

Device-validation and investigation evidence packs are not the durable audit ledger.

They are:

- structured proof packages
- run artifacts
- investigation support material

They should carry:

- run ID or case ID
- linked audit references where relevant
- integrity data such as checksums

Recommended default:

- retain evidence packs according to their own runbook or case policy
- keep the audit ledger as the authoritative event history

## 19. Hold, Release, and Purge Rules

## 19.1 Hold placement

Hold placement should require:

- authorized role
- hold reason
- scope definition
- start timestamp
- expected review date where possible

## 19.2 Hold release

Hold release should require:

- authorized role
- release reason
- linkage to the original hold
- explicit disposition rule after release

## 19.3 Purge execution

Purge jobs should:

- run against class policy
- respect active holds
- produce purge summaries
- emit audit events about purge outcomes

## 19.4 Purge proof

Purge proof should include:

- policy version used
- job ID
- date range processed
- counts by event class
- held records skipped
- failures requiring retry

## 20. Search, Export, and Redaction Rules

Search and export are separate powers.

Recommended rules:

- broad search may be permitted where justified
- export should require stronger controls than on-screen search
- export templates should enforce field reduction
- raw `restrictedSecurity` export should be rare and case-bound
- redaction should be server-enforced, not left to operator discipline

## 21. Storage and Encryption Guidance

The durable audit system should support:

- encryption in transit
- encryption at rest
- key-management separation from product runtime where feasible
- immutable or append-oriented event behavior at the ledger layer
- separate storage or protection for linked evidence

The exact storage technology can change.
The control model should not.

## 22. Operational Metrics

The audit system should expose non-content metrics such as:

- events ingested by family
- class distribution
- purge lag
- hold counts
- export counts
- restricted access session counts
- redaction failures

These metrics support health monitoring without turning the audit system back into a loose analytics stream.

## 23. Phased Delivery

## Phase 1

Lock policy classes and event requirements.

Deliver:

- canonical class enums
- per-event class mapping
- audit access roles
- basic purge job model

## Phase 2

Add operator access controls and linked-evidence references.

Deliver:

- support read scopes
- investigation hold flow
- export templates
- purge proof summaries

## Phase 3

Add enterprise-ready oversight.

Deliver:

- case-linked access sessions
- formal review of retention windows
- enterprise export packages
- privacy-request reporting

## 24. Final Recommendation

Lock audit retention and privacy now as a class-based contract.

Do not let the first real implementation ship with:

- undefined retention windows
- support-wide unrestricted audit access
- raw content in audit payloads
- deletion flows that silently erase required evidence

Build STS so that:

- audit events are minimal but useful
- sensitive audit data is access-controlled
- purge is automatic but reviewable
- holds are explicit
- evidence is linked, not smeared across the ledger
- privacy and security reinforce each other instead of fighting each other later

