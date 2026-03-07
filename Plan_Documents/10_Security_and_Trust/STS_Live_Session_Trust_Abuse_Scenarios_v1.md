# STS Live Session Trust and Abuse Scenarios

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the concrete trust-failure and abuse scenarios the STS live-session system must be designed to resist across:

- `STSCapture` on iPhone and iPad
- `STSDirector` on macOS
- the signaling service
- approval, presence, reconnect, and revocation flows
- review sharing and post-take feedback surfaces

It answers:

1. What abuse scenarios matter most for live remote coaching
2. Which attacks are product-trust problems versus backend-only problems
3. What the required prevention and containment posture should be
4. What the actor, coach, and service should do when abuse is suspected
5. What must be logged and audited
6. Which follow-on specs are required to make the protections implementable

This is a security and product-boundary spec.
It is not a compliance filing or a ticket list.

## 2. Core Decision

Recommendation:

- Treat live-session abuse handling as a first-class systems contract, not an afterthought to signaling.
- Design the product so that approval, presence, command scope, reconnect, and review sharing all fail closed.
- Assume malicious or sloppy behavior can come from outsiders, compromised clients, leaked invites, or even approved participants exceeding their intended role.
- Separate accidental network failure from hostile behavior, but record both through the same auditable trust model.
- Keep actor authority, actor visibility, and explicit revocation stronger than convenience features.

This is the correct foundation for a trustworthy premium coaching system.

## 3. Why This Matters

The live-session product is one of the easiest places for trust to collapse.

If the system gets these scenarios wrong, the failures are severe:

- unapproved observers gain access to an actor session
- revoked coaches silently return
- stale commands mutate the session after recovery
- leaked session codes become soft backdoors
- review media is exposed wider than intended
- the actor cannot tell who is really present

The correct model is:

- explicit trust gates
- bounded access
- visible presence
- scoped permissions
- immediate revocation
- durable audit traces

## 4. Product Role in the Ecosystem

This document sits between:

- `STS_Security_Trust_and_Attestation_Plan_v1.md`
- `STS_Session_Invite_and_Presence_Model_v1.md`
- `STS_Reconnect_and_Revocation_Recovery_Spec_v1.md`
- `STS_Remote_Coach_Console_Interaction_Spec_v1.md`
- `STS_Capture_Overlay_and_Remote_Approval_Spec_v1.md`
- `STS_Realtime_Session_Test_Harness_Plan_v1.md`

It translates the higher-level trust plan into explicit abuse cases, defensive product laws, and required service behavior.

## 5. Security Scope

This document focuses on live-session trust failures in these areas:

- invite distribution
- join and approval
- participant identity and presence
- command and state mutation
- reconnect and revocation
- media observation and review sharing
- audit and operator response

It does not try to solve the full platform threat model.
Its job is to make the live coaching system defensible by design.

## 6. Product Laws

## Law 1: No trust without explicit session approval

An authenticated account is not enough to join a live session.
Every live participant must pass a session-specific approval gate.

## Law 2: Approval must always be visible to the actor

The actor authority device must know:

- who requested access
- who is approved
- who is connected
- who was revoked
- who is attempting to reconnect

## Law 3: Access is short-lived, scoped, and role-bound

Invites, join requests, participant tokens, reconnect grants, and review access all expire and all carry narrow scope.

## Law 4: Revocation beats recovery

If a participant is revoked, reconnect logic must not restore access.

## Law 5: Remote control is request-based, never hidden authority

The Mac coach console may request actions.
The authority device decides whether each action class is currently allowed.

## Law 6: Shared review is not source-library access

A live participant may only see explicitly shared review artifacts, not the actor's private library or private iCloud backup.

## Law 7: Suspicious behavior must degrade to safety

When the system cannot distinguish honest continuity from abusive continuity, it should:

- stop granting mutating power
- preserve local actor continuity
- require fresh trust

## 7. Threat Actors

The system should explicitly plan for abuse from these actor classes:

1. external unknown attacker with a leaked code or link
2. authenticated but unapproved user attempting access
3. approved coach attempting actions outside intended scope
4. revoked participant attempting to regain access
5. cloned or scripted client replaying stale tokens or commands
6. compromised or high-risk app instance
7. well-meaning participant accidentally oversharing or leaking invites

The product does not need to accuse these actors in the UI.
It does need to be robust against them.

## 8. Trust Boundaries

The first serious system has four important trust boundaries:

### 8.1 Account boundary

The user is authenticated, but not yet trusted for this session.

### 8.2 Session approval boundary

The user may be approved for this session in a specific role with a limited permission set.

### 8.3 Live command boundary

The approved participant may have some live request classes, but not arbitrary authority.

### 8.4 Shared review boundary

The participant may see scoped review artifacts, but not private source assets or backup storage.

Most abuse in this system is a boundary-crossing attempt.

## 9. Scenario Taxonomy

Recommended scenario groups:

1. invite abuse
2. join and approval abuse
3. presence deception
4. reconnect and revocation abuse
5. stale command and snapshot abuse
6. review and media-sharing abuse
7. client integrity and automation abuse
8. operational and admin misuse

Each group should map to product behavior, service policy, logging, and tests.

## 10. Invite Abuse Scenarios

## 10.1 Leaked join code

Scenario:

- an actor shares a code with the intended coach
- the code is forwarded, guessed, or seen by someone else

Required posture:

- code redemption creates only a join request, not access
- code TTL is short
- repeated bad redemption attempts are throttled
- actor sees enough identity context to approve or deny safely
- code can be rotated or revoked immediately

Failure to avoid:

- code alone silently creates live session access

## 10.2 Reused expired invite

Scenario:

- an old invite or deep link is opened after the session changed or ended

Required posture:

- service rejects the invite as expired or invalid
- client does not imply that a session may still be joinable
- actor receives no confusing stale approval prompt

## 10.3 Invite spray or brute-force behavior

Scenario:

- an attacker repeatedly attempts join codes or invite URLs to discover valid sessions

Required posture:

- rate limiting by client, account, IP, and device risk signals
- hashed or non-guessable server-side code representation
- bounded failure responses that do not leak session existence details
- audit signals for abuse investigation

## 10.4 Forwarded direct invite to the wrong person

Scenario:

- a direct invite intended for one coach is forwarded to someone else

Required posture:

- direct invites still require actor approval
- the actor sees resolved identity before approval
- invite redemption does not guarantee success merely because the link was valid

## 11. Join and Approval Abuse Scenarios

## 11.1 Unapproved observer tries to join silently

Scenario:

- a remote client attempts to attach media or signaling without waiting for approval

Required posture:

- no media-plane permissions before approval token issuance
- no hidden preview, audio, or roster visibility before approval
- approval queue remains actor-controlled

## 11.2 Identity misrepresentation

Scenario:

- the requesting client uses a display name or account profile meant to fool the actor

Required posture:

- actor approval card should show stable identity hints beyond display name where appropriate
- the service must bind join requests to authenticated account identity when accounts are required
- high-trust or delegated workflows should require stronger identity posture than display text alone

## 11.3 Duplicate pending join requests

Scenario:

- one participant or one attacker floods the session with repeated join attempts

Required posture:

- deduplicate pending requests per session and identity where possible
- collapse duplicates in actor UI
- throttle spam without blocking legitimate reconnect behavior

## 11.4 Approval race

Scenario:

- multiple devices attempt to redeem the same invite or act as the same participant

Required posture:

- approval must mint one scoped participant grant
- later competing claims require explicit replacement policy
- actor should never see phantom duplicate approvals applied silently

## 12. Presence Deception Scenarios

## 12.1 Ghost presence

Scenario:

- the coach UI thinks it is connected while the actor no longer considers that participant active

Required posture:

- presence truth comes from authority and signaling, not local UI optimism alone
- presence labels must distinguish `connecting`, `connected`, `degraded`, `disconnected`, `revoked`, and `ended`
- stale local UI cannot imply active presence after revocation or expiry

## 12.2 Hidden participant

Scenario:

- a participant is active in the service or media plane but not visible in the actor roster

Required posture:

- every approved participant must appear in the actor-visible roster
- any state mismatch should fail toward removal, not hidden attachment

## 12.3 Duplicate participant illusion

Scenario:

- reconnect or device switching makes one person appear as multiple active participants

Required posture:

- participant identity and client-instance identity are separate
- roster rules must collapse or replace instances deterministically
- audit should record replacements and overlaps

## 13. Reconnect and Revocation Abuse Scenarios

## 13.1 Revoked coach attempts silent reconnect

Scenario:

- a revoked participant keeps old state and attempts to resume after removal

Required posture:

- revocation invalidates reconnect tokens and active participant grants immediately
- client must land in revoked state, not reconnecting optimism
- no stale review access should survive if tied to live-session scope

## 13.2 Stolen reconnect token

Scenario:

- a token or resumable session artifact is intercepted or reused by another client

Required posture:

- reconnect artifacts are short-lived, session-scoped, and bound to the prior approval context
- risk signals can require fresh approval
- successful reconnect must still require fresh authority truth before mutating power returns

## 13.3 Reconnect after policy change

Scenario:

- actor changed permissions, ended session, or changed coach scope while a participant was offline

Required posture:

- reconnect compares against fresh session policy and snapshot version
- old permissions do not survive silently
- if policy drift is material, require a new join or new approval

## 13.4 Disconnect used as a command-smuggling gap

Scenario:

- a coach queues mutating intents locally, disconnects, then attempts to replay them after reconnect

Required posture:

- no stale intent replay
- command sequence and acknowledgement rules must reject old authority epochs
- reconnect grants observation only until fresh session truth is established

## 14. Command and Snapshot Abuse Scenarios

## 14.1 Stale command replay

Scenario:

- a previously valid command envelope is replayed after state changed

Required posture:

- commands must carry sequence, freshness, and scope information
- authority rejects commands outside current state or command epoch
- service and client both record rejection reason classes

## 14.2 Out-of-state command

Scenario:

- a remote client requests a command that is forbidden in current capture state

Required posture:

- command permissions are state-scoped
- forbidden command classes are rejected explicitly
- recording-state lockouts are enforced on the authority device, not merely hinted in UI

## 14.3 Command flood

Scenario:

- a buggy or malicious remote client sends excessive command traffic

Required posture:

- per-class rate limiting and deduplication
- command rail stays responsive without starvation of essential signaling
- local capture stability wins over remote responsiveness

## 14.4 Snapshot desynchronization abuse

Scenario:

- a client continues to act on stale snapshot truth and misleads the operator

Required posture:

- authoritative snapshot versioning
- obvious client degraded or stale-state labeling
- mutating power withheld when the client is outside freshness bounds

## 15. Review and Media-Sharing Abuse Scenarios

## 15.1 Coach assumes library-wide access

Scenario:

- an approved coach attempts to browse beyond the active shared review bin

Required posture:

- only session-shared or project-shared review artifacts are exposed
- the owner capture library and iCloud backup remain private
- browsing roots in `STSDirector` must not map to private owner backup containers

## 15.2 Review proxy retained after revocation

Scenario:

- a participant keeps access to shared review media after being removed from the session or share

Required posture:

- live-session review grants are revocable
- revoked participants lose further fetch rights immediately
- retained local caches should be policy-aware and minimized for sensitive live shares

## 15.3 Overshared artifact scope

Scenario:

- a post-take proxy or note is exposed to a wider participant set than intended

Required posture:

- review artifacts have explicit visibility scope
- advisory notes, ratings, and clips are tied to session or project share policy
- export and delivery are separate flows from live review sharing

## 15.4 Coach-side screen capture or external recording

Scenario:

- the coach records preview or review content outside product controls

Required posture:

- product should not assume technical prevention is perfect
- sensitive sessions may expose policy notices or watermark seams later
- the actor should understand the trust level of who is attached
- audit should capture who had access, when, and under what role

This is mostly a product-trust and policy problem, not something software can fully eliminate.

## 16. Client Integrity and Automation Abuse

## 16.1 Scripted or non-human join automation

Scenario:

- automated clients probe sessions, spam joins, or churn reconnect flows

Required posture:

- attestation and device risk signals inform service trust
- rate limiting, reputation, and anomaly detection exist at the service layer
- suspicious actors can be challenged, delayed, or blocked

## 16.2 Modified or high-risk app instance

Scenario:

- a client with abnormal integrity posture tries to use privileged live-session endpoints

Required posture:

- high-sensitivity endpoints consider app-instance trust
- the service may reduce capabilities, require stronger proof, or deny access
- the policy should be especially strict for join issuance, participant grant, and command-bearing sessions

## 16.3 Multi-device impersonation from one account

Scenario:

- one account tries to attach multiple uncontrolled clients into the same role slot

Required posture:

- role occupancy is explicit
- multiple active instances require a policy decision, not accidental allowance
- replacements and overlaps are auditable

## 17. Operational and Admin Misuse

## 17.1 Over-broad internal support tooling

Scenario:

- internal tools can inspect session joins or review media more broadly than necessary

Required posture:

- support and admin tools must operate with least privilege
- access must be auditable and role-bound
- no hidden operator path may attach to live sessions as an invisible participant

## 17.2 Manual state surgery without audit

Scenario:

- operators or backend admins override session or revoke state informally

Required posture:

- any privileged session mutation must create an audit event
- production overrides require explicit tooling and reason capture

## 17.3 Abuse-report follow-up without enough evidence

Scenario:

- a user reports suspicious session behavior but the system cannot reconstruct what happened

Required posture:

- session trust events need durable structured logs
- audit records must include actor, target, session, reason class, and timestamps
- privacy-aware retention should still be sufficient for security investigation

## 18. Required Defensive Controls

The first serious release should require these control families:

1. authenticated account posture for non-trivial remote participation
2. explicit actor approval for all live participants
3. short-lived join codes and participant grants
4. state-scoped command permissions
5. immediate revocation and reconnect suppression
6. scoped review access separate from backup and source-library access
7. audit logging for all trust-significant events
8. throttling and anomaly controls for join and command abuse
9. client integrity signals where platform support exists

## 19. Actor-Side Product Response Rules

When suspicious or disallowed behavior occurs, the actor authority surface should:

- remain stable
- preserve local recording and review continuity
- present a concise trust state
- allow deny, revoke, or continue-local decisions
- avoid forcing technical diagnosis onto the actor

The actor should never need to parse security jargon in the middle of a take.

## 20. Coach-Side Product Response Rules

When access is denied, stale, revoked, or degraded, the coach console should:

- label the state honestly
- stop presenting forbidden controls as actionable
- avoid pretending that reconnect is available when revocation or expiry makes it impossible
- preserve non-sensitive local notes where appropriate
- require a fresh join path when trust has ended

## 21. Signaling and Service Enforcement Rules

The service layer must enforce, not merely observe:

- invite expiry
- join request expiry
- approval requirement
- participant token TTL
- reconnect invalidation after revoke
- role and scope checks
- rate limiting and abuse throttles
- audit event creation

The service may not rely on well-behaved clients for these boundaries.

## 22. Audit Event Requirements

At minimum, the system should record:

- invite created
- invite redeemed
- join request created
- join request approved
- join request denied
- participant connected
- participant degraded
- participant disconnected
- participant revoked
- reconnect attempted
- reconnect granted
- reconnect denied
- stale command rejected
- out-of-state command rejected
- review grant created
- review grant revoked
- admin override or support access

This list should feed a dedicated audit taxonomy spec later.

## 23. Test Requirements

Every major abuse class should map into deterministic harness scenarios and later device validation.

Required coverage groups:

1. leaked code still requires approval
2. expired invite cannot generate approval prompt
3. duplicate join attempts collapse correctly
4. revoked participant cannot reconnect
5. stale commands are rejected after reconnect
6. review access ends when share or session scope ends
7. throttling activates under join spam and command flood
8. actor roster never hides an approved participant

## 24. Required Follow-On Specs

This document creates hard dependencies for follow-on planning:

1. `04_Realtime/STS_Command_Ack_and_Stale_Command_Policy.md`
2. `03_Media_Library/STS_Owner_to_Director_Media_Pull_Model.md`
3. `10_Security_and_Trust/STS_Admin_and_Audit_Event_Taxonomy.md`

Without those follow-ons, the trust design remains incomplete.

## 25. Phased Delivery Guidance

## Phase T1: First trusted live session baseline

Must include:

- short-lived invite and join request flow
- explicit actor approval
- role-scoped participant grants
- immediate revoke
- basic throttling
- audit trail for join, approve, revoke, reconnect deny

## Phase T2: Hardened session continuity

Add:

- reconnect-token hardening
- stale command rejection policy
- richer anomaly detection
- better identity hints in approval UI

## Phase T3: Enterprise-grade trust controls

Add:

- richer support tooling with least privilege
- abuse investigation dashboards
- policy controls for elevated collaboration roles
- stronger media-share and watermark policies where justified

## 26. Non-Goals for This Phase

Do not overbuild now:

- full zero-trust enterprise admin suite
- invisible continuous identity verification
- DRM-style guarantees against all external capture
- permanent coach trust relationships that bypass actor approval

Those may come later.
They are not prerequisites for a trustworthy v1.

## 27. Final Recommendation

The live-session system should be designed as if every convenience path will eventually be probed as an abuse path.

That means:

- invites only request access
- approval grants temporary scope
- presence is explicit
- commands are state-bound
- reconnect is bounded
- revocation is final
- review access is separate from backup access
- every trust-significant event is auditable

If STS holds those lines, the live coaching foundation will be strong enough to scale into more ambitious collaboration later without becoming dangerous first.
