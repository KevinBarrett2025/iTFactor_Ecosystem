# STS Fixture and Golden Media Library Plan

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the fixture and golden media library strategy for the STS ecosystem.

It answers:

1. What media and document fixtures the ecosystem needs
2. Where those fixtures should live
3. How they should be versioned and validated
4. How they should be used across iPhone, iPad, macOS, SmartFill, realtime review, and voice-over workflows
5. What privacy and provenance rules must govern the library
6. How future teams keep media validation deterministic instead of improvising asset sets ad hoc

This is the asset-plan companion to:

- `STS_Master_Test_and_Validation_Strategy_v1.md`
- `STS_Media_Graph_and_Render_Contract_v1.md`
- `STS_Media_Library_Review_and_Permissions_Spec_v1.md`
- `STS_Remote_Coach_Console_Interaction_Spec_v1.md`
- `STS_Voice_Over_Mode_Functional_Spec_v1.md`

## 2. Core Decision

Recommendation:

- Build one versioned external fixture and golden media library for the ecosystem.
- Treat it as a first-class product asset, not a miscellaneous pile of test files.
- Keep it outside the main app repo because media artifacts will grow too large and too numerous.
- Use manifests, checksums, provenance records, and stable fixture IDs as the source of truth.
- Never use real customer backups or ad hoc owner iCloud data as the test fixture source.

This is the only scalable way to prove:

- capture
- SmartFill
- PiP
- proxy generation
- remote review
- voice-over
- timeline editing
- export parity

## 3. Why This Matters

The ecosystem is media-heavy and cross-platform.

That means the hardest bugs will often come from:

- strange source media
- orientation edge cases
- different codecs
- missing or malformed audio
- preview versus export drift
- review proxy mismatches
- lighting and skin-tone edge cases
- network-driven proxy behavior

If every engineer uses different files on different devices, the system will drift quickly.

The fixture library exists to stop that drift.

## 4. Existing Precedent

Current STS already has useful precedent in the Phase M GoldenMaster harness:

- fixture bundles
- restore scripts
- baseline evidence packs
- stable artifact paths
- metadata files tied to evidence runs

That is the right behavioral model to preserve.

The next step is to expand that discipline from audit-only capture evidence into a full ecosystem media-validation program.

## 5. Product Laws

## Law 1: Fixtures are versioned assets, not convenience files

Every fixture pack must have:

- stable IDs
- version metadata
- provenance record
- checksum set

## Law 2: Golden outputs are derived, not hand-curated truth

Golden renders, thumbnails, proxies, screenshots, and exports should be generated from canonical source fixtures and tracked as evidence artifacts.

## Law 3: Customer data is forbidden

Do not use:

- customer backups
- actor private iCloud repositories
- ad hoc support dumps
- unreviewed internal private media

as standing test fixtures.

## Law 4: One fixture ID means one semantic scenario

The same fixture should represent the same scenario across all packages and platforms.

## Law 5: Media validation must include documents and metadata

This is not only a video library.
It must also include:

- scripts
- cue sheets
- review annotations
- coach feedback samples
- export manifests

## Law 6: Update by append, not overwrite

If a fixture meaning changes, create a new version.
Do not silently replace prior truth.

## 6. Primary Goals

The fixture and golden library must support:

1. deterministic media testing
2. preview/export parity validation
3. cross-platform regression detection
4. realtime review artifact validation
5. privacy-safe testing
6. long-lived reproducibility

## 7. Who Uses This Library

Primary consumers:

- `STSCapture`
- `STSDirector`
- `STSSmartFillCore`
- `STSMediaGraph`
- `STSRenderCore`
- future `STSAudioCore`
- test harnesses
- UI baseline capture tools
- manual QA and release validation

Secondary consumers:

- tooling that generates review proxies
- fixture restore/import tools
- future performance benchmark runners

## 8. Asset Classes

The library should contain multiple coordinated asset classes.

## 8.1 Source video fixtures

Use for:

- capture review
- SmartFill
- PiP
- proxy generation
- export
- remote review

Examples:

- portrait single-actor clips
- motion-heavy clips
- low-light clips
- wardrobe-detail clips
- mixed-background clips
- clips with awkward framing

## 8.2 Source audio fixtures

Use for:

- voice-over mode
- waveform generation
- comping
- delivery-profile exports
- route and monitoring simulations where file-based inputs apply

Examples:

- clean narration read
- dynamic character read
- plosive-heavy read
- sibilant-heavy read
- quiet performance read
- room-noise variant

## 8.3 Script and document fixtures

Use for:

- teleprompter
- script highlighting
- cue tracking
- remote coach docs panel
- voice-over session prep

Examples:

- short self-tape scene
- long monologue
- dual-role reader script
- line-numbered cue sheet
- notes document

## 8.4 Review artifact fixtures

Use for:

- session review bin
- advisory ratings
- proxy replay
- coach review states

Examples:

- review thumbnails
- review proxy clips
- metadata-only pending states
- finalizing-in-progress records

## 8.5 Render goldens

Use for:

- SmartFill output
- PiP output
- review proxy generation
- timeline export
- waveform renders
- thumbnails

## 8.6 Failure and corruption fixtures

Use for:

- missing audio
- bad metadata
- unsupported container
- weird rotation tags
- truncated file handling
- partial proxy generation

## 9. Provenance Tiers

Every fixture must belong to one provenance tier.

## 9.1 Tier A: Synthetic

Best tier for repeatability and privacy.

Examples:

- generated color and motion clips
- generated waveforms
- procedurally built scripts

## 9.2 Tier B: Internal consented capture

Allowed only with explicit controlled provenance.

Examples:

- internal test shoots
- internal voice-over reads

Required:

- documented consent
- restricted usage notice
- no accidental reuse outside testing

## 9.3 Tier C: Licensed or public reference

Allowed when legally clean and useful.

Examples:

- licensed sample footage
- public-domain reference audio

Required:

- license record
- attribution metadata where needed

## 9.4 Forbidden sources

Never use:

- customer takes
- restored backup assets
- support-incident media
- private owner session exports

as canonical fixtures.

## 10. Scenario Coverage Matrix

The library should be assembled by scenarios, not only by file type.

## 10.1 Capture core scenarios

Must include:

- portrait close-up
- portrait medium framing
- landscape edge case
- static actor
- actor movement
- bright background
- low-light background

## 10.2 SmartFill scenarios

Must include:

- clean separation
- hair-detail edge case
- dark wardrobe on dark background
- bright wardrobe on bright background
- rapid motion
- soft focus edge case

## 10.3 PiP scenarios

Must include:

- portrait plus landscape pairing
- mute and unmute permutations
- safe-area overlay checks
- slate plus take combination

## 10.4 Remote review scenarios

Must include:

- fresh take awaiting proxy
- proxy ready
- degraded proxy quality
- advisory rating present
- live markers present
- review revoked

## 10.5 Voice-over scenarios

Must include:

- single cue audition
- multi-cue read
- clean room tone
- noisy room tone
- loud dynamics
- quiet dynamics
- breath-heavy take

## 10.6 Timeline and export scenarios

Must include:

- single-clip export
- two-clip assembly
- voice-over over picture later
- SmartFill or PiP graph output
- export-profile variants

## 10.7 Failure scenarios

Must include:

- missing audio track
- malformed duration metadata
- unexpected rotation tag
- corrupt frame segment
- unsupported codec
- proxy-generation failure case

## 11. Recommended Library Structure

The fixture and golden media library should live on the external planning or implementation volume, not inside the main repo.

Recommended future root:

- `/Volumes/Kevin/iT_Factor_MacOS_Ecosystem/12_Fixture_Library/`

Recommended top-level folders:

- `source_video/`
- `source_audio/`
- `scripts_and_docs/`
- `review_artifacts/`
- `golden_outputs/`
- `failure_cases/`
- `manifests/`
- `licenses_and_provenance/`
- `tools/`

This document does not require that full tree to be populated immediately.
It locks the shape before the assets arrive.

## 12. Naming Convention

Every fixture should have a stable fixture ID.

Recommended shape:

- `fx.<domain>.<scenario>.<variant>.v<major>`

Examples:

- `fx.capture.portrait_medium.clean_bg.v1`
- `fx.smartfill.hair_detail.motion.v1`
- `fx.review.proxy_ready.single_take.v1`
- `fx.voiceover.multi_cue.dynamic_read.v1`

Derived outputs should reference the source fixture ID plus output intent.

Examples:

- `golden.fx.smartfill.hair_detail.motion.v1.final_export`
- `golden.fx.review.proxy_ready.single_take.v1.review_proxy`

## 13. Manifest Requirements

Every fixture should have a metadata record.

Required fields:

- fixture ID
- version
- provenance tier
- source description
- intended domains
- privacy class
- license or consent reference
- checksum set
- expected duration
- expected media properties
- notes

Recommended manifest files:

- `fixture_manifest.json`
- `checksums.sha256`
- `provenance.md`

## 14. Golden Output Metadata

Every golden output should have a record describing:

- source fixture ID
- generator version
- output intent
- render profile
- timestamp
- checksum
- expected comparison method

Recommended output intents:

- `thumbnail`
- `reviewProxy`
- `livePreviewReference`
- `reviewPreview`
- `finalExport`
- `waveformReference`

## 15. Comparison Strategy

Not every output should be compared the same way.

## 15.1 Exact match comparisons

Use where deterministic binary outputs are expected.

Good candidates:

- manifests
- JSON snapshots
- script state
- marker records
- advisory rating records

## 15.2 Perceptual visual comparisons

Use where media render outputs may vary slightly.

Good candidates:

- SmartFill renders
- PiP renders
- thumbnails
- review proxy frames

Recommended direction:

- perceptual image diff
- tolerance thresholds
- explicit review on threshold failure

## 15.3 Audio comparisons

Use where waveform or loudness behavior matters.

Good candidates:

- voice-over export
- level-normalized deliverables
- waveform generation baselines

Recommended direction:

- duration comparison
- loudness and peak windows
- waveform-shape sanity checks
- checksum where deterministic enough

## 16. Review Artifact Validation

Because the coach console depends on review artifacts, the library must explicitly support:

- thumbnail baselines
- proxy playback baselines
- metadata-only pending state
- finalizing delay state
- revoked access state

This is important.
The coach console should not be tested only against fully ready happy-path proxies.

## 17. Script and Marker Fixtures

The fixture library must also include collaboration-state fixtures.

Examples:

- live marker bundles
- coach advisory rating bundles
- owner selection bundles
- retained session review notes
- revoked review access records

These should be tied to media fixtures by stable IDs.

## 18. Privacy Classes

Every fixture should declare a privacy class:

- `synthetic_safe`
- `internal_restricted`
- `licensed_reference`

There should be no ambiguous fixture privacy posture.

## 19. Storage and Distribution Rules

Recommended rules:

- keep the authoritative fixture library outside git
- keep lightweight manifests, indexes, and tooling references in code repos later if needed
- sync the external library through controlled storage, not ad hoc copies
- never duplicate large media blobs casually across workspaces

This reduces drift and storage waste.

## 20. Recommended Supporting Tooling

The ecosystem will eventually need supporting tools for the library.

Recommended tools:

- fixture ingest validator
- checksum generator
- manifest validator
- golden-output generator
- visual diff reporter
- audio diff reporter
- fixture restore or staging tools
- fixture index search tool

The Phase M harness pattern is the right behavioral precedent for restore and evidence tooling.

## 21. Fixture Pack Strategy

Do not try to build the whole media universe first.

Build the library in packs.

## Pack F0: Foundation pack

Contains:

- a small but representative set of source video fixtures
- one short script pack
- one short review artifact pack
- one basic voice-over pack
- manifests and checksums

Purpose:

- prove the library workflow

## Pack F1: Capture and review pack

Contains:

- capture review cases
- orientation edge cases
- review proxy and thumbnail cases
- coach feedback sample bundles

## Pack F2: SmartFill and PiP pack

Contains:

- segmentation-sensitive fixtures
- paired PiP fixtures
- render goldens
- preview/export comparison references

## Pack F3: Voice-over pack

Contains:

- cue-based audio fixtures
- script pairings
- comp and export references

## Pack F4: Failure and resilience pack

Contains:

- malformed media
- missing-track variants
- corruption cases
- revoked review records

## 22. Acceptance Rules for New Fixtures

A fixture should not enter the canonical library unless:

1. provenance is documented
2. checksum is recorded
3. intended use cases are declared
4. privacy class is declared
5. fixture ID is stable and unique
6. at least one validation consumer is named

## 23. Golden Refresh Policy

Golden outputs should be regenerated only when:

- intended behavior changed intentionally
- renderer changed legitimately
- output policy changed intentionally
- fixture version changed

Every refresh should record:

- why the golden changed
- which fixtures changed
- which output intents changed
- who approved the refresh

Silent golden churn is unacceptable.

## 24. Relationship to Release Validation

The fixture and golden library should power:

- package validation
- UI evidence capture
- manual QA packs
- regression baselines
- release candidate validation

This means the library is not optional test support.
It is part of release infrastructure.

## 25. Immediate Build Order Recommendation

The first concrete library work should happen in this order:

1. define manifest schema
2. define fixture naming convention
3. assemble Foundation pack
4. assemble Capture and Review pack
5. assemble SmartFill and PiP pack
6. assemble Voice-over pack
7. assemble Failure and Resilience pack

This preserves momentum without waiting for perfect completeness.

## 26. Release-Readiness Criteria

Do not treat the fixture library as production-usable unless:

1. fixture provenance is enforced
2. manifests and checksums are present
3. at least one cross-platform pack exists
4. review artifact cases are covered
5. SmartFill and export goldens are reproducible
6. customer media is definitively excluded

## 27. Recommended Decisions To Lock Now

1. The fixture and golden media library will be an external versioned asset corpus.
2. Existing Phase M harness discipline should be reused, not discarded.
3. Customer backups and private owner media are forbidden as canonical fixtures.
4. Scripts, review records, and coach feedback are part of the fixture library, not separate afterthoughts.
5. Golden outputs are derived artifacts with tracked lineage.
6. New fixtures enter only with provenance, checksum, and declared use cases.

## 28. Final Recommendation

Treat the fixture and golden media library as one of the core ecosystem foundations.

If this is built correctly:

- media regressions become easier to catch
- preview/export drift becomes measurable
- coach-review workflows become testable
- voice-over mode gains deterministic coverage
- future cross-platform work speeds up instead of slowing down

That is the right testing foundation.

End of document.
