# STS Security, Trust, and Attestation Plan

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the security, trust, and attestation architecture for the STS ecosystem.

It answers:

1. How accounts should authenticate
2. How devices and app instances should be trusted
3. How live sessions should be approved and scoped
4. How secrets and local data should be protected
5. How macOS distribution security should be handled
6. How admin actions should be audited

This is not a compliance filing.
This is the security architecture plan the ecosystem should build against.

## 2. Security Goals

The ecosystem must support:

1. secure account authentication
2. strong local secret handling
3. trusted live-session attachment
4. scoped, revocable remote access
5. explicit admin authorization
6. secure mobile and Mac distribution posture
7. privacy-aware audit trails
8. future enterprise-grade hardening

## 3. Security Philosophy

Use the strongest Apple-native security primitives available before inventing custom schemes.

That means preferring:

- passkeys
- Keychain
- LocalAuthentication
- Secure Enclave-backed system features
- App Attest and DeviceCheck where supported
- App Sandbox on macOS
- hardened runtime and notarization on macOS when relevant
- ATS/TLS-secured transport

Avoid:

- custom password systems as the long-term primary path
- plaintext or weakly protected secret storage
- unscoped session tokens
- implicit device trust
- hidden privilege escalation

## 4. Threat Model Summary

The ecosystem should plan for attacks in these categories:

### Account threats

- phishing
- password reuse
- credential stuffing
- account takeover

### App and device trust threats

- tampered app instances
- scripted abuse of service endpoints
- replay or clone behavior

### Live-session threats

- unauthorized session joins
- stale or replayed invites
- command injection
- lingering session access after disconnect

### Local data threats

- secret leakage from local storage
- weak file protection
- admin privilege misuse

### Mac distribution threats

- unsigned or modified app binaries
- over-broad entitlements
- sandbox escapes made easier by poor capability control

## 5. Identity and Authentication Strategy

## 5.1 Primary account authentication

Recommendation:

- Make passkeys the preferred long-term account authentication method.
- Keep Sign in with Apple available where it materially improves onboarding or account recovery posture.
- Allow transitional support for password-based or legacy credential paths only where required during rollout.

## 5.2 Why passkeys should be primary

Apple’s current passkey guidance remains the strongest default direction for this ecosystem because passkeys:

- are based on public/private key pairs
- are phishing resistant
- avoid server-side password storage risk
- work across Apple devices via iCloud Keychain

Apple’s documentation also notes that associated domains with the `webcredentials` service are required for registration and assertion requests.

## 5.3 Account model recommendation

Recommended long-term account posture:

- account ID owned by STS backend
- passkey-backed authentication as primary
- optional Sign in with Apple linkage
- device-bound session tokens after authentication

Recommended user-facing strategy:

- “Continue with Passkey” as preferred account path
- “Sign in with Apple” as strong supported alternative or bootstrap path
- explicit recovery path that does not weaken the whole system

## 5.4 Local auth inside the app

For sensitive local actions and protected return-to-app flows, use:

- `LocalAuthentication`
- optional Face ID or Touch ID
- device owner authentication fallback when appropriate

This should gate:

- app unlock for protected sessions
- high-sensitivity admin actions on Mac
- privileged local access to sensitive content where justified

## 6. Session and Device Trust Model

Security in STS should not be one thing.
It should be layered.

## 6.1 Trust layers

Separate trust into:

1. account trust
2. app-instance trust
3. device trust
4. session trust
5. role trust

## 6.2 Account trust

Established by:

- passkey or other approved authentication method
- backend-issued authenticated session

## 6.3 App-instance trust

Established by:

- signed Apple-platform app binary
- App Attest where supported
- backend verification of attestation proofs before granting sensitive service access

## 6.4 Device trust

Established by:

- account-authenticated session
- attestation where supported
- optional remembered-device policy later

## 6.5 Session trust

Established by:

- session-specific join request
- explicit authority approval
- scoped participant token
- short-lived session binding

## 6.6 Role trust

Established by:

- backend role assignment
- session-granted permissions
- admin allowlist or role checks

## 7. App Attest and DeviceCheck Strategy

## 7.1 Core recommendation

Use App Attest and DeviceCheck as part of the antifraud and service-trust posture for iPhone and iPad clients.

Apple’s current security guidance still positions DeviceCheck and App Attest as tools to help reduce fraudulent use and validate app integrity before providing access to sensitive backend resources.

## 7.2 Scope

Apply App Attest and DeviceCheck to:

- account session bootstrap hardening
- sensitive service endpoint access
- live-session join and token issuance risk scoring
- abusive device throttling signals

## 7.3 Important platform constraint

App Attest is positioned by Apple for iOS, iPadOS, and tvOS. It is not the same answer for macOS.

Therefore:

- iPhone and iPad should use App Attest where feasible
- macOS should use other trust signals, including signed app distribution posture, authenticated account sessions, scoped tokens, and backend risk controls

## 7.4 DeviceCheck role

DeviceCheck should not be treated as the only antifraud system.

Use it as:

- one input into risk scoring
- one tool for marking risky device state

Not as:

- the whole trust model

## 8. Live Session Trust Model

## 8.1 Session access law

No remote device may attach to a live session without:

- authenticated identity or approved trust bootstrap
- scoped join request
- explicit authority approval
- session-scoped participant token

## 8.2 Participant token rules

Participant tokens should be:

- short-lived
- scoped to one session
- role-bound
- revocable
- non-transferable in design intent

## 8.3 Reconnect rules

Reconnect should require:

- reconnect token or equivalent session continuation proof
- fresh role validation
- re-approval after expiry, revocation, or elevated risk

## 8.4 Command authorization

Every remote command should be checked against:

- participant identity
- participant role
- session state
- current surface availability

The Mac client should never be able to execute a command just because it is connected.

## 9. Secret Storage Strategy

## 9.1 Keychain as default

Sensitive local data belongs in the Keychain, not plain files.

Use Keychain for:

- session tokens
- refresh tokens if any are ever introduced
- trusted device markers
- admin-session secrets
- local encrypted key references

## 9.2 File storage boundaries

Do not store high-sensitivity secrets in:

- UserDefaults
- plaintext JSON
- regular app documents

UserDefaults may only hold:

- non-secret preferences
- low-risk cached UI state

## 9.3 Encryption posture

Use platform cryptography primitives:

- CryptoKit where appropriate
- Keychain and system-managed key storage
- Secure Enclave-backed workflows where applicable through Apple system APIs

Do not invent custom cryptography.

## 10. Network Security Strategy

## 10.1 ATS and secure transport

The ecosystem should follow Apple’s secure transport posture:

- ATS enabled by default
- modern TLS
- no casual exceptions

Any ATS exception must be:

- documented
- justified
- time-bounded if possible

## 10.2 Backend communication rules

All backend communication should be:

- authenticated
- encrypted
- scoped by token
- logged at the security event level where appropriate

## 10.3 Realtime session transport

For WebRTC-based sessions:

- signaling endpoints must be authenticated
- session tokens must be scoped and expiring
- TURN and relay credentials must be ephemeral
- connection bootstrap metadata must not leak more access than necessary

## 11. macOS Trust and Distribution Strategy

## 11.1 Mac App Store path

If distributing via the Mac App Store:

- use App Sandbox
- keep entitlements minimal
- honor macOS capability boundaries

## 11.2 Outside-store path

If distributing outside the Mac App Store in the future:

- sign with Developer ID
- enable hardened runtime
- notarize the app

Apple’s current Developer ID and notarization guidance remains clear on this: hardened runtime and notarization are part of the expected secure distribution posture for Mac software distributed outside the store.

## 11.3 App Sandbox posture

For Mac, App Sandbox should be treated as the default baseline for the product.

Request only the entitlements required for:

- network access
- audio/microphone
- file access that the workflow explicitly needs
- user-selected file locations

## 12. Admin and Elevated Access Model

## 12.1 Admin separation

Admin privileges should be explicit and role-based.

Do not infer admin rights from:

- local hidden UI switches
- app build flavor alone
- client-only flags

## 12.2 Admin action policy

Sensitive admin actions should require:

- authenticated admin session
- role verification from backend or approved authority source
- optional local biometric re-auth for higher-risk actions
- audit event creation

## 12.3 Admin allowlist model

The previously planned admin allowlist concept remains valid as a seed layer, but long term this should evolve into:

- role-backed account permissions
- time-bounded elevated actions
- auditable policy changes

## 13. Audit and Event Logging Strategy

## 13.1 What must be audited

Audit the following:

- sign-in and major auth state changes
- device/session approval events
- live-session joins and revocations
- admin actions
- role changes
- sensitive configuration changes

## 13.2 Audit law

Audit events must be:

- append-only in concept
- privacy-aware
- structured
- attributable
- queryable for support and investigation

## 13.3 Privacy boundaries

Do not dump sensitive content into generic logs.

Avoid logging:

- raw script content
- full tokens
- high-sensitivity personal data
- unnecessary media identifiers tied to sensitive content

## 14. Data Classification Guidance

Use a simple classification model from the beginning.

### Class A: secrets

Examples:

- account session tokens
- privileged auth assertions
- admin secrets

Storage:

- Keychain or server-side secure systems only

### Class B: sensitive user content

Examples:

- audition scripts
- session notes
- media references
- live session metadata

Storage:

- protected local storage and scoped cloud storage

### Class C: operational metadata

Examples:

- session state summaries
- diagnostics
- non-secret preferences

Storage:

- local database or cloud metadata stores as appropriate

## 15. Privacy and Consent Strategy

The ecosystem must remain explicit about:

- camera use
- microphone use
- remote connection state
- recording state
- file access
- cloud sync behavior

No remote participant should be unclear whether:

- they are connected
- audio is live
- video is live
- recording is active

## 16. Security Phase Plan

## Phase S0. Security architecture freeze

Deliverables:

- trust model
- token model
- data classification model
- admin role model

## Phase S1. Account authentication foundation

Deliverables:

- passkey-first account design
- associated-domain strategy
- fallback auth policy

## Phase S2. Mobile service trust hardening

Deliverables:

- App Attest integration plan
- DeviceCheck risk posture
- token issuance guardrails

## Phase S3. Live-session trust and approval

Deliverables:

- scoped participant tokens
- approval flow
- reconnect and revocation rules

## Phase S4. Mac distribution and local hardening

Deliverables:

- sandbox baseline
- hardened runtime plan
- notarization and distribution rules

## Phase S5. Admin and audit hardening

Deliverables:

- admin action re-auth rules
- audit model
- support and investigation primitives

## 17. Testing and Validation Requirements

### Authentication tests

- passkey registration and sign-in
- recovery path behavior
- associated-domain enforcement

### Trust tests

- App Attest verification success/failure handling
- DeviceCheck risk flow handling
- unauthorized client rejection

### Session security tests

- join without approval rejected
- revoked participant cannot continue
- expired session token rejected
- stale reconnect token rejected

### Local storage tests

- secrets are not stored in plain files
- keychain access behaves as expected
- local auth gate works on supported platforms

### Mac distribution tests

- sandbox entitlements minimal
- notarization workflow valid
- hardened runtime requirements preserved

## 18. Implementation Notes from Current STS State

Current STS already provides useful donor patterns:

- Keychain-backed app-session storage
- optional app lock using LocalAuthentication
- current separation between subscription entitlement truth and identity flow

These are worth preserving as architectural lessons, but the ecosystem should harden beyond them with passkeys, scoped session tokens, and app-instance trust validation.

## 19. Risks to Avoid

### Risk 1

Treating login as the full trust model.

Avoid by:

- separating account, app, device, session, and role trust

### Risk 2

Letting live-session join codes act like permanent trust.

Avoid by:

- short-lived scoped tokens and revocation

### Risk 3

Relying only on macOS login or only on signed binaries for desktop trust.

Avoid by:

- layered account/session role checks

### Risk 4

Over-broad Mac entitlements.

Avoid by:

- sandbox-first posture and entitlement minimization

### Risk 5

Inventing custom password or crypto systems.

Avoid by:

- passkeys, Keychain, CryptoKit, LocalAuthentication, and Apple trust services

## 20. Final Recommendation

Lock these decisions now:

1. passkeys are the preferred long-term account auth path
2. App Attest and DeviceCheck are part of the mobile trust posture
3. live-session access requires explicit approval plus scoped participant tokens
4. Keychain remains the default secret store
5. LocalAuthentication gates sensitive local actions
6. Mac security posture is sandbox-first, with hardened runtime and notarization when outside-store distribution exists
7. admin and security-sensitive actions must be auditable

## 21. Sources Consulted

Primary sources used for this planning recommendation:

- Apple Security overview
- Apple passkeys overview and passkey support documentation
- Apple DeviceCheck / App Attest guidance
- Apple App Sandbox documentation
- Apple Developer ID and notarization guidance
- Apple privacy design guidance

Representative links:

- [Security Overview](https://developer.apple.com/security/)
- [Passkeys Overview](https://developer.apple.com/passkeys/)
- [Supporting passkeys](https://developer.apple.com/documentation/authenticationservices/supporting-passkeys)
- [Preparing to use the app attest service](https://developer.apple.com/documentation/DeviceCheck/preparing-to-use-the-app-attest-service)
- [Mitigate fraud with App Attest and DeviceCheck](https://developer.apple.com/videos/play/wwdc2021/10244/)
- [App Sandbox](https://developer.apple.com/documentation/security/app-sandbox)
- [Developer ID and notarization](https://developer.apple.com/developer-id/)
- [Customizing the notarization workflow](https://developer.apple.com/documentation/security/customizing-the-notarization-workflow)
- [Privacy guidance](https://developer.apple.com/design/human-interface-guidelines/privacy)

## 22. Recommended Next Planning Document

Create next:

- `11_Test_Strategy/STS_Master_Test_and_Validation_Strategy.md`

Reason:

- the architecture stack is now defined enough that the next highest-value document is the master validation plan tying together package tests, protocol tests, media golden tests, device tests, and release gates

End of document.
