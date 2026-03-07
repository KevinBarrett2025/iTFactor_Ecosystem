# STS Media Library Review and Permissions Spec

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines how media library access should work across:

- `STSCapture` on iPhone and iPad
- `STSDirector` on macOS
- remote reader and coach workflows
- backup, sync, review, and permissions boundaries

It answers:

1. Where the authoritative take library lives
2. What macOS reader or coach can see
3. Whether iCloud Drive backup should ever be used as the coach library
4. How live and post-take review should work
5. How ratings, markers, and notes should be modeled
6. How to separate owner authority from coach collaboration

This is a product and system-boundary spec, not an implementation ticket list.

## 2. Core Decision

Recommendation:

- Do not grant the reader or coach direct access to the user’s iCloud Drive STS backup repository.
- Keep iCloud Drive backup as private owner durability and restore infrastructure.
- Build a separate shared review layer for coach and reader workflows.
- Keep the owner capture library authoritative on iPhone or iPad.
- Treat live session review and post-take review as explicit collaboration products, not as filesystem sharing.

This is the correct Apple-grade boundary.

## 3. Why This Matters

If backup, sync, and collaboration are mixed together, the product becomes fragile.

The wrong model is:

- iPhone records a take
- backup copies it to iCloud Drive
- coach browses that storage directly
- coach ratings mutate the owner library indirectly

That model creates:

- unclear authority
- privacy risk
- revocation problems
- stale artifact problems
- poor realtime UX
- restore and collaboration coupling

The right model is:

- owner library
- private backup
- scoped review sharing
- explicit role-based authority

## 4. Primary Library Layers

The system should have three distinct layers.

## 4.1 Owner Capture Library

This is the authoritative library for recorded takes.

Primary location:

- `STSCapture` on iPhone or iPad

Contains:

- original takes
- source-quality video
- source-quality audio
- canonical take metadata
- owner selection state
- edit lineage
- backup pointers
- export lineage

Authority:

- owner device is authoritative during and immediately after capture
- owner account controls long-term access

## 4.2 Shared Review Layer

This is the collaboration surface for reader and coach workflows.

Contains only what the owner or session policy explicitly shares:

- review thumbnails
- review proxies
- take metadata required for review
- live markers
- coach notes
- coach advisory ratings
- session-scoped script references where needed

This layer is not the owner’s full library.
It is a scoped review bin.

## 4.3 Private Backup Layer

This is the owner durability and restore layer.

Primary location:

- iCloud Drive backup and restore infrastructure

Contains:

- backup sets
- restorable assets
- manifests
- recovery metadata

This layer must not be used as:

- the coach browsing surface
- the shared media library
- the realtime session backbone

## 5. Hard Laws

## Law 1: Backup is not collaboration

iCloud Drive backup must remain a restore and durability feature, not a collaboration interface.

## Law 2: Owner library is authoritative

The authoritative take library belongs to the owner capture side, not the coach side.

## Law 3: Shared review is scoped and revocable

The coach only sees media explicitly shared for the active review scope.

## Law 4: Ratings authority is explicit

Coach feedback must not silently overwrite owner selection state.

## Law 5: Live review and stored review are separate intents

Live preview is not a stored review artifact.
Post-take review is not the live stream.

## Law 6: Shared review artifacts may be lower fidelity than owner assets

The coach does not need raw full-resolution sources to review performance.

## 6. Product Roles

Recommended role model:

- `owner`
- `reader`
- `coach`
- `editor`
- `manager`
- `admin`

## 6.1 Owner

May:

- view full owned library
- set canonical take selection state
- share or revoke review access
- control retention policy
- approve live session participants

## 6.2 Reader

May:

- see active live session surfaces
- view explicitly shared review artifacts
- add notes where allowed

May not:

- browse the owner’s full private library
- access private backups
- change canonical take ownership state by default

## 6.3 Coach

May:

- see active session review bin
- view explicit post-take review artifacts
- add live markers
- add comments
- add advisory ratings

May not by default:

- access the full owner library
- access iCloud backup
- overwrite owner final selection state

## 6.4 Editor or Manager

Optional elevated role later:

- can access explicitly shared project bins
- may access more retained review artifacts than a live coach
- still should not browse private backup infrastructure

## 7. Two Different Mac Cases

The system must distinguish two cases clearly.

## 7.1 Owner using their own Mac

If the owner signs into `STSDirector` with their own ecosystem account, the Mac may later gain access to:

- owner library metadata
- explicit synced project state
- on-demand review artifacts
- future on-demand source transfer where product rules allow

Even in that case, the Mac should not browse raw iCloud Drive backup folders as the product library.
It should use app-defined models and sync contracts.

## 7.2 External coach or reader

If the Mac user is a different person:

- they only receive shared review scope
- they do not inherit owner library visibility
- they do not get direct filesystem-level access to backup storage

This distinction is mandatory.

## 8. Live Session Media Handling

During live coaching, the coach experience should be split into two surfaces:

- live actor preview
- session review bin

## 8.1 Live actor preview

This is delivered over the realtime transport.

It is:

- near-real-time
- session-bounded
- transient
- quality-adaptive

It is not:

- the canonical stored take
- the post-take review artifact

## 8.2 During-recording interaction

During recording, the coach should be able to add:

- live markers
- quick reactions
- coaching notes
- timestamped observations

Examples:

- strong moment
- line stumble
- pacing issue
- emotional shift note
- retry suggestion

These are live annotations.
They are not the final take rating.

## 9. Post-Take Review Flow

After a take stops, the system should move into an explicit post-take review phase.

Recommended flow:

1. iPhone or iPad finishes take finalization locally.
2. Authority device creates canonical take metadata.
3. Authority device generates one or more review artifacts.
4. Shared review layer receives artifact metadata and access grants.
5. Mac coach sees the new take in the session review bin.
6. Coach can review, rate, and comment.
7. Owner retains final authority over canonical selection state.

This is the right behavior for immediate coaching.

## 10. Review Artifact Model

The coach should not need direct access to the full source asset to do useful review.

Recommended artifact families:

## 10.1 Review thumbnail

Contains:

- poster frame
- take number
- duration
- status indicators

Use:

- quick scanning
- session review bin

## 10.2 Review proxy clip

Contains:

- playable lower-bandwidth review video
- audio
- enough fidelity for performance review

Use:

- immediate post-take playback
- remote coach review
- advisory rating and notes

## 10.3 Review metadata

Contains:

- take ID
- session ID
- project ID
- capture timestamp
- duration
- orientation
- take type
- actor-facing notes where allowed
- review state summary

## 10.4 Optional enhanced review assets

Later additions may include:

- waveform data
- transcript data
- cue markers
- SmartFill or PiP derived review variants

Those are later features, not day-one requirements.

## 11. Shared Review Storage Strategy

The shared review layer should use app-defined sharing infrastructure, not owner backup storage.

Recommended direction:

- service-defined review records
- role-scoped metadata
- revocable artifact access
- proxy-oriented review delivery

Possible implementation patterns later:

- object storage plus signed access
- metadata service plus revocable URLs
- CloudKit metadata mirror where useful for owner state

But the hard rule stays the same:

- shared review is an app contract
- not a raw iCloud Drive folder permission

## 12. Ratings Model

The system should separate owner selection from coach feedback.

## 12.1 Owner rating domain

This is canonical selection truth used for owner workflows.

Representative examples:

- `unrated`
- `option`
- `finalSelect`

This domain remains owner-authoritative.

## 12.2 Coach review domain

This is advisory review truth used for collaboration.

Recommended examples:

- `favorite`
- `strong`
- `maybe`
- `redo`
- `needsDiscussion`

Exact labels can be tuned later.
The important rule is separation from owner selection state.

## 12.3 Live marker domain

During recording, the coach should use fast marker types, not final take ratings.

Recommended examples:

- `goodMoment`
- `flub`
- `adjustPacing`
- `adjustEmotion`
- `retakeCandidate`

These markers should be timestamped.

## 13. Authority Rules for Ratings and Notes

Recommended defaults:

- owner controls canonical selection
- coach controls advisory review state
- live markers are shared session annotations

Optional future advanced mode:

- `delegatedDirectorMode`

In that mode:

- owner explicitly grants limited authority
- coach may set session-level preferred take state
- owner can revoke at any time

Even then, the distinction between delegated review authority and private backup access must remain absolute.

## 14. Session Review Bin

The macOS coach app should expose a `Session Review Bin`.

It should show:

- current session takes
- review thumbnails
- review proxies
- coach notes
- advisory ratings
- live markers
- owner selection summary if shared

It should not show:

- unrelated prior projects
- the actor’s whole personal library
- backup sets
- raw recovery folders

This is the correct coach library model.

## 15. Sharing Scope Types

Recommended sharing scopes:

## 15.1 Live session scope

Grants access only during the active session.

Use for:

- live preview
- current session review artifacts
- immediate post-take review

## 15.2 Session retention scope

Grants access for a limited period after the session ends.

Use for:

- follow-up review
- later ratings
- coach note cleanup

## 15.3 Project review scope

Later optional mode.

Grants access to a curated shared project bin, not the owner’s full archive.

Use for:

- managers
- editors
- ongoing development work

## 16. Revocation and Expiry

Every shared review grant should be:

- explicit
- role-bounded
- time-bounded where appropriate
- revocable
- auditable

Required revocation cases:

- owner manually revokes coach access
- session ends and retention expires
- security event or role change
- owner removes a specific take from shared review

When revoked:

- metadata visibility should update
- proxy access should fail cleanly
- cached local coach copies should respect product policy

## 17. Sync and Backup Boundaries

These boundaries must stay clean.

## 17.1 iCloud Drive backup

Use for:

- restore
- durability
- owner-controlled recovery

Do not use for:

- live coach browsing
- remote review grants
- realtime session transport

## 17.2 CloudKit

Use for:

- metadata sync
- user and role records
- account-linked state where appropriate
- review-sharing metadata if it fits the metadata layer

Do not use as:

- the primary realtime media transport

## 17.3 Realtime service

Use for:

- live preview
- live commands
- live presence
- live markers
- immediate post-take signaling

## 17.4 Shared review service

Use for:

- review artifact visibility
- scoped ratings and notes
- revocable review access

This may be adjacent to realtime infrastructure, but it is not the same concern as backup.

## 18. Privacy and Security Requirements

Required rules:

- coach sees only explicit review scope
- no silent inheritance of owner media access
- no raw iCloud Drive repository browsing
- no permanent access after revocation
- all role grants must be auditable

The system should favor:

- least privilege
- explicit scope
- clear owner control

## 19. Offline and Failure Behavior

Required failure rules:

- if the review proxy is not ready, the coach sees pending state, not false availability
- if upload or artifact generation fails, the coach sees metadata state plus failure indicator
- owner library remains intact even if shared review fails
- backup completion is not required for immediate coach review

This last rule is important:

- backup and review should not block each other

## 20. Product UX Requirements

The coach workflow should feel immediate and simple.

Recommended behaviors:

- live take appears in session review bin moments after recording stops
- coach can tap once to replay the proxy
- coach can add quick advisory rating
- coach can add short note or marker summary
- owner can see coach feedback on the authority device where appropriate

The product should avoid:

- exposing storage jargon
- surfacing raw backup paths
- asking the owner to manually “share iCloud folder access”

That is not product-grade behavior.

## 21. Future Expansion Paths

Later features may include:

- owner-controlled shared project bins
- manager and editor review workspaces
- shared selects boards
- AI-assisted note summarization
- review feed or network features for the future social-professional layer

If those are built later, they should still stand on the same laws:

- owner authority
- explicit sharing
- separate backup layer

## 22. Release-Readiness Criteria

Do not treat this media-sharing model as ready unless:

1. coach access is role-scoped and revocable
2. iCloud backup remains private and owner-only
3. owner selection state is protected from silent coach overwrite
4. live markers and post-take ratings are distinct
5. shared review artifacts work without exposing raw source storage
6. session review bin behavior is understandable to nontechnical users

## 23. Recommended Decisions To Lock Now

1. macOS reader and coach do not browse the actor’s iCloud Drive backup repository
2. iPhone or iPad capture library remains authoritative
3. shared review layer is a separate scoped product surface
4. live markers are allowed during recording
5. advisory coach ratings happen after take finalization
6. owner selection state stays separate from coach review state
7. backup, sync, review, and realtime remain separate architectural concerns

## 24. Final Recommendation

Handle macOS reader and coach media access through a `Session Review Bin` backed by a scoped shared review layer.

Do not use iCloud Drive backup as the coach library.

That approach gives the ecosystem:

- better privacy
- clean authority
- revocable collaboration
- stronger realtime UX
- a future-proof path into editor, manager, and social-professional layers

That is the right foundation.

End of document.
