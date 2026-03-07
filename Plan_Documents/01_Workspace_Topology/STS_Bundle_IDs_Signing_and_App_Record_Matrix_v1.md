# STS Bundle IDs, Signing, and App Record Matrix

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the concrete bundle ID, signing, app record, container, and entitlement strategy for the STS ecosystem.

It answers:

1. What app records should exist
2. What bundle IDs each target should use
3. Which identifiers should be grouped or kept separate
4. Which capabilities each target likely needs
5. Which app groups and containers should exist
6. What decisions must be frozen before workspace bootstrap

This is the practical matrix that should be used when the clean ecosystem workspace is first created.

## 2. Guiding Principles

## Principle 1: Use explicit App IDs

Apple’s current account guidance remains clear that explicit App IDs are the correct choice for apps that need real capabilities. This ecosystem absolutely does.

Recommendation:

- use explicit App IDs for every shipping app and extension target
- do not use wildcard App IDs for the ecosystem targets

## Principle 2: Separate products get separate bundle IDs

Even though Apple allows one App ID to build across supported Apple platforms, this ecosystem should still use separate explicit bundle IDs for distinct products because:

- pricing and positioning may differ
- entitlement sets differ
- release cadence may differ
- administrative clarity matters

## Principle 3: One authority family, one identity family

The iPhone and iPad authority app should be one app family with one bundle ID because they are one product.

## Principle 4: Extensions are first-class identifiers

Extensions must have their own explicit bundle IDs and capability footprints.

## Principle 5: Keep entitlement footprints minimal

Every target should get only the capabilities it truly needs.

## 3. Recommended Product and App Record Matrix

| Product | Target(s) | Recommended App Store posture | Why |
|---|---|---|---|
| `STSCapture` | iPhone + iPad app | one iOS/iPadOS App Store record | one authority app family |
| `STSWatchRemote` | watchOS companion | bundled with `STSCapture` | companion-only role |
| `STSDirector` | macOS app | separate macOS App Store record | distinct desktop product role |
| `SmartFillUtility` | iOS utility app + share extension | separate utility record | independent utility workflow and launch path |
| `STSSpatial` | future visionOS app | deferred | do not register yet |

## 4. Recommended Bundle ID Strategy

These recommendations assume the team namespace stays under the current reverse-DNS family.

The exact string can be tuned later, but the structure should be frozen now.

## 4.1 Authority app family

Recommended:

- `com.itfactor.stscapture`

Alternative if preserving closer continuity with current brand history:

- `com.itfactor.selftapestudio.capture`

Recommendation:

- prefer the shorter new-ecosystem naming convention if this is a clean product family reset

## 4.2 Watch companion

Recommended:

- `com.itfactor.stscapture.watchkitapp`

or, if using the app’s embedded watch naming convention:

- `com.itfactor.stscapture.watch`

## 4.3 macOS Director

Recommended:

- `com.itfactor.stsdirector`

## 4.4 SmartFill Utility

Recommended:

- `com.itfactor.smartfillutility`

## 4.5 SmartFill Share Extension

Recommended:

- `com.itfactor.smartfillutility.share`

## 4.6 Future visionOS

Reserved recommendation:

- `com.itfactor.stsspatial`

Do not create until the target is real.

## 5. Recommended App ID Matrix

| Target | Explicit App ID | Notes |
|---|---|---|
| `STSCapture` | `com.itfactor.stscapture` | iPhone+iPad authority app |
| `STSWatchRemote` | `com.itfactor.stscapture.watch` | watch companion target |
| `STSDirector` | `com.itfactor.stsdirector` | native Mac product |
| `SmartFillUtility` | `com.itfactor.smartfillutility` | utility app |
| `SmartFillShareExtension` | `com.itfactor.smartfillutility.share` | extension bundle ID |
| `STSSpatial` | `com.itfactor.stsspatial` | reserve only for later |

## 6. App Store Connect Record Strategy

## 6.1 `STSCapture`

Create:

- one iOS/iPadOS app record

Why:

- one authority app family
- one purchase and entitlement family
- one mobile-facing identity

## 6.2 `STSDirector`

Create:

- separate macOS app record

Why:

- separate desktop product
- likely different monetization and release cadence

## 6.3 `SmartFillUtility`

Create:

- separate iOS app record

Why:

- utility behavior is distinct
- share-sheet utility entry path is distinct
- can be marketed and released independently

## 6.4 SKUs

Define SKUs intentionally and permanently because Apple’s current App Store Connect guidance notes SKU values cannot be changed after app creation.

Recommended examples:

- `STS-CAPTURE-IOS`
- `STS-DIRECTOR-MAC`
- `SMARTFILL-UTILITY-IOS`

## 7. Signing Strategy

## 7.1 Team-wide recommendation

Use one Apple Developer team for the ecosystem.

Reason:

- one trust boundary
- one container family
- simpler capability and certificate management

## 7.2 Automatic vs manual signing

Recommendation:

- use automatic signing during early bootstrap
- graduate to explicit documented signing settings once targets stabilize

## 7.3 Distribution paths

### Mobile apps

Expected posture:

- App Store / TestFlight distribution

### Mac app

Expected initial posture:

- Mac App Store if possible

If outside-store distribution becomes necessary later:

- Developer ID
- hardened runtime
- notarization

## 8. Sign in with Apple and Account Identity Grouping

Apple’s current guidance for Sign in with Apple supports grouping related app IDs under a primary when you have related app versions across platforms.

Recommendation:

- if Sign in with Apple remains in the account strategy, define one primary app for the shared account identity family
- group related apps only if shared account identity across those apps is desired

### Recommended grouping posture

Primary:

- `com.itfactor.stscapture`

Grouped related apps, if shared identity is intended:

- `com.itfactor.stsdirector`
- `com.itfactor.smartfillutility`

Why:

- shared user identity across the ecosystem is likely desirable
- but the grouping should be deliberate, not accidental

Important:

- only group products that should share the same identity family
- if SmartFillUtility is meant to feel like a completely separate utility business line later, reconsider grouping then

## 9. Associated Domains Strategy

If passkeys and shared web credentials are adopted as planned, associated domains must be prepared explicitly.

Recommended associated-domain setup:

- one primary account/authentication web domain
- one consistent shared account identity model across ecosystem apps that use that account

Representative example:

- `webcredentials:auth.itfactor.com`
- `applinks:app.itfactor.com`

Final domain names are open, but the strategy should be:

- one auth domain family
- one universal-link family

## 10. Cloud Container Strategy

## 10.1 Primary CloudKit container

Recommended:

- one primary CloudKit container for shared metadata and identity-connected sync

Representative example:

- `iCloud.com.itfactor.sts`

Use for:

- metadata sync
- user records
- admin records
- account-linked ecosystem state where appropriate

Do not use as:

- realtime session transport backbone

## 10.2 Why not one container per app

Do not fragment shared ecosystem metadata into separate containers unless a strong reason appears later.

A shared container is better for:

- shared identity
- cross-app metadata access
- admin and support tooling

## 11. App Group Strategy

Apple’s app-group documentation remains clear that:

- app groups use identifiers prefixed with `group.`
- they enable shared containers among related apps
- they can also be used for shared defaults or group-aware storage patterns

Recommendation:

### Group 1: Shared capture-side group

- `group.com.itfactor.sts.capture`

Potential members:

- `STSCapture`
- `STSWatchRemote` where needed through companion coordination

Uses:

- limited shared preferences if justified
- future shared keychain access group mapping if needed

### Group 2: SmartFill utility group

- `group.com.itfactor.smartfillutility.shared`

Potential members:

- `SmartFillUtility`
- `SmartFillShareExtension`

Uses:

- App Group inbox
- job manifests
- temp handoff assets

### Group 3: Optional ecosystem shared services group

Reserved only if later justified:

- `group.com.itfactor.sts.shared`

Do not create this immediately unless a real cross-app shared-container need exists.

## 12. Keychain Access Group Strategy

Apple’s app group guidance notes that app groups can also be used as Keychain Access Groups.

Recommendation:

- default to app-local keychain access where possible
- introduce shared keychain groups only when a real cross-app secret-sharing need is proven

Possible future shared keychain group:

- `group.com.itfactor.sts.capture`

Use cases only if justified:

- shared ecosystem session bootstrap helpers
- explicit handoff trust between related apps

Avoid broad secret sharing between apps unless there is a concrete need.

## 13. Capability Matrix by Target

## 13.1 `STSCapture`

Likely capabilities:

- Camera
- Microphone
- Push Notifications
- Sign in with Apple if used
- Associated Domains if using passkeys/universal links
- iCloud / CloudKit
- Keychain Sharing only if justified
- App Groups only if justified
- Background modes as required for the product behavior

## 13.2 `STSWatchRemote`

Likely capabilities:

- companion/watch-specific capabilities through Xcode target setup
- no unrelated broad capabilities

## 13.3 `STSDirector`

Likely capabilities:

- Sign in with Apple if grouped
- Associated Domains if sharing passkey/account identity
- iCloud / CloudKit
- App Sandbox
- network client entitlement under sandbox
- microphone if live audio and VO are supported
- camera only if the Mac app truly captures or previews local Mac camera input
- user-selected file access

## 13.4 `SmartFillUtility`

Likely capabilities:

- Photos access
- App Groups
- iCloud / CloudKit only if identity or metadata sharing truly requires it
- Sign in with Apple only if the utility should participate in the same account identity

## 13.5 `SmartFillShareExtension`

Likely capabilities:

- extension-specific entitlements
- App Groups
- only the minimum needed for handoff

## 14. Entitlement Minimization Rules

## Rule 1

Do not enable a capability just because another app in the ecosystem uses it.

## Rule 2

Do not give the Mac app camera access unless a real local-Mac camera use case is in scope.

## Rule 3

Do not give the utility app broad cloud capabilities unless truly needed.

## Rule 4

Do not share secrets across apps unless a justified use case exists.

## 15. Naming and Record Consistency Rules

Apple’s current bundle-ID guidance still expects:

- unique reverse-DNS identifiers
- case-insensitive bundle IDs
- alphanumeric, period, and hyphen-safe formatting

Recommendation:

- use all-lowercase identifiers
- use short, stable product names
- avoid embedding temporary phase language in shipping bundle IDs

## 16. Bootstrap Checklist Before Creating Records

Before anyone creates the new app records, freeze:

1. final product names
2. final bundle ID strings
3. primary Sign in with Apple grouping decision
4. primary CloudKit container name
5. app group IDs
6. associated domains
7. SKU names

## 17. Suggested Record Creation Order

Create in this order:

1. `STSCapture`
2. `STSDirector`
3. `SmartFillUtility`
4. `SmartFillShareExtension`
5. watch companion and any grouped related IDs as part of `STSCapture` project setup

Reason:

- the authority app is primary
- the Mac product is next most important
- the utility is important but not the ecosystem center

## 18. Risks to Avoid

### Risk 1

Creating temporary or sloppy bundle IDs and trying to live with them later.

Avoid by:

- freezing the naming matrix before record creation

### Risk 2

Enabling too many capabilities too early.

Avoid by:

- entitlement minimization

### Risk 3

Grouping apps for Sign in with Apple without deciding whether they truly share one identity family.

Avoid by:

- explicit grouping decision before setup

### Risk 4

Creating too many app groups or one huge shared group with no boundary discipline.

Avoid by:

- narrowly scoped group creation only where needed

## 19. Final Recommendation

Lock these decisions now:

1. use explicit App IDs for all ecosystem targets
2. `STSCapture` gets one iPhone+iPad bundle ID and one mobile app record
3. `STSDirector` gets a separate macOS bundle ID and app record
4. `SmartFillUtility` gets a separate utility bundle ID and app record
5. use one primary CloudKit container for shared ecosystem metadata
6. create narrowly scoped app groups, not one giant shared bucket
7. decide Sign in with Apple grouping intentionally, with `STSCapture` as the likely primary if shared identity is desired

## 20. Sources Consulted

Primary sources used for this planning recommendation:

- Apple Developer Account Help for App IDs
- Apple bundle ID glossary
- Apple App Store Connect app information reference
- Apple app groups documentation
- Apple Sign in with Apple grouping guidance
- Apple App Sandbox documentation

Representative links:

- [Register an App ID](https://developer.apple.com/help/account/identifiers/register-an-app-id/)
- [bundle ID glossary](https://developer.apple.com/help/glossary/bundle-id/)
- [App information reference](https://developer.apple.com/help/app-store-connect/reference/app-information/app-information)
- [Configuring app groups](https://developer.apple.com/documentation/xcode/configuring-app-groups)
- [About Sign in with Apple](https://developer.apple.com/help/account/capabilities/about-sign-in-with-apple)
- [Group apps for Sign in with Apple](https://developer.apple.com/help/account/capabilities/group-apps-for-sign-in-with-apple/)
- [App Sandbox](https://developer.apple.com/documentation/security/app-sandbox)
- [Configuring the macOS App Sandbox](https://developer.apple.com/documentation/xcode/configuring-the-macos-app-sandbox/)

## 21. Recommended Next Planning Document

Create next:

- `04_Realtime/STS_Signaling_Service_Architecture.md`

Reason:

- the identifier and signing matrix is the last major bootstrap blocker before the signaling/backend architecture becomes the next high-leverage sub-spec

End of document.
