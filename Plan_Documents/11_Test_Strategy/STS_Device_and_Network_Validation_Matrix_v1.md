# STS Device and Network Validation Matrix

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the device and network validation matrix for the STS ecosystem.

It answers:

1. Which device classes must be validated
2. Which network conditions must be validated
3. Which scenarios are required for release confidence
4. What evidence each run must capture
5. How to decide PASS, HOLD, or FAIL for device and network readiness
6. How to keep device testing disciplined as the ecosystem expands

This is the execution contract for device and network realism.
It complements the broader master test strategy.

## 2. Core Decision

Recommendation:

- Validate the ecosystem by device tier and network profile, not by one-off ad hoc manual testing.
- Keep exact physical SKU lists in run-specific evidence packs, but lock the tier model here.
- Treat device and network validation as a first-class release gate for capture, realtime coaching, review proxies, Mac editing, and voice-over workflows.
- Preserve the STS discipline of Gate A + parity + smoke + device PASS evidence, but expand it into a cross-platform matrix.

This is how the product becomes reliable instead of merely promising to be reliable.

## 3. Why This Matters

The hardest failures in this ecosystem will not appear in simple simulator-only runs.

They will appear in combinations like:

- iPhone authority under thermal pressure
- iPad authority with a remote coach attached
- poor network during active recording
- route changes during live coaching
- review proxy generation under degraded links
- Mac editor export on larger sequences
- voice-over sessions with external audio hardware

Those are real-world conditions.
The matrix exists to make them testable on purpose.

## 4. Validation Philosophy

The matrix should be:

- tier-based
- scenario-based
- evidence-backed
- repeatable
- phase-aware

It should not be:

- based on one favorite device
- dependent on engineer memory
- satisfied by “it worked once on my machine”

## 5. Device Tier Model

Use tiers so the matrix survives hardware refreshes.

Exact device names should be captured in run evidence, not hard-coded permanently here.

## 5.1 Mobile authority tiers

### `M1` iPhone primary authority tier

Represents:

- current-generation or near-current iPhone used as the main actor authority device

Must validate:

- live capture
- teleprompter
- remote coach attachment
- post-take review
- SmartFill or PiP entry where relevant

### `M2` iPhone compatibility tier

Represents:

- one prior-generation or lower-performance supported iPhone tier

Must validate:

- capture stability
- authority resilience
- degraded-but-acceptable live coaching behavior

### `M3` iPad authority tier

Represents:

- current or recent supported iPad used as authority device

Must validate:

- same authority laws as iPhone
- larger operator-friendly layouts
- multi-panel live session flows

## 5.2 Mac tiers

### `D1` Mac coach console tier

Represents:

- Apple Silicon Mac laptop or desktop used for live remote coaching

Must validate:

- join flow
- actor preview
- live markers
- post-take review bin
- permission visibility

### `D2` Mac editor and voice-over tier

Represents:

- Apple Silicon Mac with enough headroom for editing and voice-over workflows

Must validate:

- timeline responsiveness
- export jobs
- voice-over routing
- larger asset handling

## 5.3 Companion and deferred tiers

### `W1` watch companion tier

Use only for watch-scope validation.

### `V1` future visionOS tier

Reserved for later.
Do not block current delivery on it.

## 6. OS Support Window Policy

Recommendation:

- validate on current major OS
- validate on previous major OS where still supported
- capture patch version in evidence pack

Do not freeze this document to specific version numbers.
Track exact OS versions per run.

## 7. Audio Route and Accessory Matrix

Device and network validation is incomplete without route validation.

Required route classes:

- built-in mic and speaker
- Bluetooth headset or AirPods-class route
- wired headset where supported
- external USB mic or audio interface on Mac

Where relevant, also validate:

- route change mid-session
- output switch while connected
- voice-over monitor on or off behavior

## 8. Network Profile Model

Use named network profiles rather than vague adjectives.

## 8.1 `N0` Offline local-only

Represents:

- no usable network

Purpose:

- prove local-first capture and local Mac workflows

## 8.2 `N1` Excellent

Represents:

- stable low-latency Wi-Fi or equivalent

Purpose:

- prove best-case coached-session behavior

## 8.3 `N2` Good

Represents:

- normal home or office broadband Wi-Fi

Purpose:

- prove realistic daily operation

## 8.4 `N3` Constrained

Represents:

- hotspot or moderate bandwidth limitations
- noticeable but acceptable latency

Purpose:

- prove graceful adaptation

## 8.5 `N4` Degraded

Represents:

- high latency, jitter, packet loss, or unstable throughput

Purpose:

- prove continuity priorities and degraded-state honesty

## 8.6 `N5` Flapping

Represents:

- repeated short disconnects and reconnects

Purpose:

- prove reconnect and no-stuck-state behavior

## 9. Global Device and Network Pass Criteria

Global pass requires all of the following:

1. Required scenarios complete on the required device tiers.
2. Local-first flows remain usable when network is absent or degraded.
3. Realtime sessions preserve the intended priority order:
   - commands
   - actor audio
   - actor preview
   - remote return audio
   - remote return video
4. No crash, deadlock, unrecoverable degraded loop, or silent state corruption occurs.
5. Evidence artifacts are complete and attributable.

Any one of the following is a FAIL:

- crash or hang in a required scenario
- unrecoverable live session state
- incorrect role or permission gating
- preview/export or review-proxy state corruption caused by device or network stress
- data loss in owner library or retained review records

## 10. Evidence Pack Requirements

For every matrix run, capture at minimum:

- app build SHA or build identifier
- device tier and exact device model
- OS version
- Xcode version where applicable
- date and UTC time window
- network profile used
- accessory route used where relevant
- screenshots or recordings for key states
- console log path
- test log path
- result bundle path where applicable

## 10.1 Required evidence families

### Build evidence

- Gate A command and result
- targeted parity command and result

### Visual evidence

- launch or baseline state
- live session attached state
- recording state
- post-take review state
- degraded-state UI where scenario requires

### Runtime evidence

- diagnostics snapshot or equivalent state dump
- relevant console excerpts
- reconnect or recovery timing notes

## 11. Matrix Structure

The matrix should be executed in lanes.

Recommended lane families:

- Capture Authority lane
- Realtime Coaching lane
- Review and Proxy lane
- Mac Editor lane
- Voice-Over lane
- Stress and Recovery lane

## 12. Required Baseline Device Coverage

Minimum required baseline before release confidence:

| Tier | Purpose | Required |
|---|---|---|
| `M1` | iPhone primary authority | yes |
| `M2` | iPhone compatibility authority | yes |
| `M3` | iPad authority | yes |
| `D1` | Mac coach console | yes |
| `D2` | Mac editor and voice-over | yes once those features ship |

If a feature is not yet shipped on a tier, mark it `n/a`.
Do not fake coverage.

## 13. Scenario Matrix

The IDs below are the required execution contract for first serious cross-platform rollout.

## 13.1 Capture Authority lane

| ID | Scenario | Device Tiers | Network | Expected Behavior | Required Result |
|---|---|---|---|---|---|
| DN-01 | Authority baseline launch and session prep | `M1`, `M3` | `N0`, `N1` | App launches cleanly, session prep stable, script and docs available | PASS if baseline captured |
| DN-02 | Local-only capture without network | `M1`, `M2`, `M3` | `N0` | Capture remains fully usable, no network dependency for core recording | PASS if capture remains stable |
| DN-03 | Capture plus immediate take review | `M1`, `M2`, `M3` | `N0`, `N1` | Recording finalizes, take appears, local review works | PASS if no stale or missing take state |
| DN-04 | Thermal or capture-pressure stress | `M1` | `N0`, `N1` | Deterministic quality caps or graceful degradation, no unrecoverable failure | PASS if reversible and logged |

## 13.2 Realtime Coaching lane

| ID | Scenario | Device Tiers | Network | Expected Behavior | Required Result |
|---|---|---|---|---|---|
| DN-05 | Join and approval happy path | `M1` + `D1`, `M3` + `D1` | `N1` | Coach attaches after approval, snapshot and actor preview arrive cleanly | PASS if workspace becomes usable |
| DN-06 | Recording with live coach attached | `M1` + `D1`, `M3` + `D1` | `N1`, `N2` | Recording state explicit, coach preview active, script and marker tools correct | PASS if recording and control remain coherent |
| DN-07 | Live marker submission during recording | `M1` + `D1`, `M3` + `D1` | `N1`, `N2`, `N3` | Markers appear with normalized timing and no duplicate corruption | PASS if marker flow remains attributable and stable |
| DN-08 | Post-take proxy review with advisory rating | `M1` + `D1`, `M3` + `D1` | `N1`, `N2`, `N3` | Review bin updates, replay works when proxy ready, advisory rating attaches without mutating owner truth | PASS if review bundle is correct |
| DN-09 | Permission revoke during active session | `M1` + `D1`, `M3` + `D1` | `N1`, `N2` | Coach loses access cleanly, owner remains safe, no lingering review scope | PASS if revoke is explicit and complete |

## 13.3 Degraded Network lane

| ID | Scenario | Device Tiers | Network | Expected Behavior | Required Result |
|---|---|---|---|---|---|
| DN-10 | Constrained network coached session | `M1` + `D1` | `N3` | Lower quality allowed; command continuity and actor audio preserved | PASS if priorities hold |
| DN-11 | Degraded network coached session | `M1` + `D1` | `N4` | Preview may drop quality, optional return video may disable, session stays honest and usable | PASS if no false-good UI |
| DN-12 | Network flap during active session | `M1` + `D1`, `M3` + `D1` | `N5` | Disconnect and reconnect behavior bounded; no stuck state | PASS if resume or clean failure occurs |
| DN-13 | Degraded session while recording | `M1` + `D1` | `N4`, `N5` | Local recording continues safely even if coach path degrades | PASS if owner capture remains authoritative and safe |

## 13.4 Review and Shared Media lane

| ID | Scenario | Device Tiers | Network | Expected Behavior | Required Result |
|---|---|---|---|---|---|
| DN-14 | Review artifact pending state | `M1` + `D1` | `N2`, `N3` | Coach sees pending/finalizing honestly before proxy exists | PASS if no dead replay state |
| DN-15 | Retained review visibility | `M1` + `D1` | `N1`, `N2` | Shared review records remain scoped and attributable | PASS if no private library leakage |
| DN-16 | Revoked review access after session | `M1` + `D1` | `N1`, `N2` | Coach loses retained review access according to policy | PASS if revocation is enforced |

## 13.5 Mac Editor lane

| ID | Scenario | Device Tiers | Network | Expected Behavior | Required Result |
|---|---|---|---|---|---|
| DN-17 | Editor import and baseline timeline operation | `D2` | `N0`, `N1` | Project opens, assets import, timeline preview stable | PASS if baseline captured |
| DN-18 | Editor export on representative project | `D2` | `N0`, `N1` | Export completes with correct lineage and no graph corruption | PASS if output and diagnostics are correct |
| DN-19 | Large-asset or longer-sequence responsiveness | `D2` | `N0`, `N1` | Timeline remains usable within agreed performance envelope | PASS if no unusable stalls or corruption |

## 13.6 Voice-Over lane

| ID | Scenario | Device Tiers | Network | Expected Behavior | Required Result |
|---|---|---|---|---|---|
| DN-20 | Voice-over baseline recording | `D2` | `N0` | Input, meters, recording, and playback stable | PASS if session remains local-authority and recoverable |
| DN-21 | Route change during voice-over session | `D2` | `N0` | Route changes handled cleanly, no ambiguous monitor or record state | PASS if one audio engine owner remains true |
| DN-22 | Voice-over export with external audio route | `D2` | `N0` | Deliverable export remains correct and explicit | PASS if profile and output are trustworthy |

## 14. Recovery Windows

Where bounded recovery applies:

- reconnect or session resume after `N5` should stabilize within a reasonable test window
- pending review artifact should resolve or fail honestly within a bounded post-take window
- degraded UI should settle promptly after profile change

Exact time ceilings should be captured per release runbook once the first implementation exists.

For now, the important rule is:

- every scenario must define a bounded window rather than an indefinite “wait and hope”

## 15. Run Log Template

Use one row per scenario execution.

| Scenario ID | Start Time (UTC) | Device Tier | Exact Device | OS Version | Network Profile | Route | Evidence Paths | Result | Notes |
|---|---|---|---|---|---|---|---|---|---|
| DN-01 | TBD | TBD | TBD | TBD | TBD | TBD | TBD | HOLD | |
| DN-02 | TBD | TBD | TBD | TBD | TBD | TBD | TBD | HOLD | |
| DN-03 | TBD | TBD | TBD | TBD | TBD | TBD | TBD | HOLD | |

Continue the same pattern for all required scenarios.

## 16. Required Evidence Artifacts by Scenario Family

## 16.1 Capture authority scenarios

Capture at minimum:

- start state screenshot
- recording state screenshot
- post-take screenshot
- log segment
- any thermal or pressure diagnostics

## 16.2 Realtime coaching scenarios

Capture at minimum:

- join state
- approved attached state
- recording state
- marker activity state
- post-take review bin state
- reconnect or revoke state when applicable

## 16.3 Editor and voice-over scenarios

Capture at minimum:

- project open baseline
- active workspace screenshot
- export job state
- final output metadata
- route state where relevant

## 17. Tooling Expectations

The matrix should eventually be supported by:

- network conditioning tools
- fixture restore or staging tools
- diagnostics snapshots
- screenshot capture helpers
- route and accessory recording notes
- export and proxy verification tools

Reuse existing STS evidence discipline:

- logs in `/tmp`
- explicit artifact paths
- result bundles where useful

## 18. Decision Contract

Decision = `PASS` only if:

1. all required scenarios for shipped features pass on required tiers
2. at least one degraded network run passes for coached-session features
3. at least one thermal or pressure run passes for authority capture
4. no critical privacy or authority breach appears
5. evidence pack is complete

Decision = `HOLD` if:

- any required scenario is missing
- evidence is incomplete
- degraded or recovery behavior is ambiguous

Decision = `FAIL` if:

- any critical scenario fails
- owner capture safety is compromised
- review scope leaks private media
- revocation or authority boundaries are broken

## 19. Phase-Based Application

The whole matrix does not need to run before every early prototype.

Apply by feature maturity:

## Phase DN0

Use when:

- shell and contract work exists but no full feature depth

Run:

- baseline launch
- local-first capture
- basic Mac join flow if present

## Phase DN1

Use when:

- coached-session features are real

Run:

- capture authority lane
- realtime coaching lane
- degraded network lane

## Phase DN2

Use when:

- editor and voice-over are real product surfaces

Run:

- editor lane
- voice-over lane
- expanded accessory matrix

## 20. Recommended Decisions To Lock Now

1. Device and network validation is a formal release gate, not optional QA polish.
2. Tier-based coverage is more durable than hard-coded SKU-only docs.
3. Local-first capture under no network is always required.
4. Degraded and flapping networks must be tested explicitly for live coaching.
5. Thermal and route changes are required device scenarios, not optional stress tests.
6. Evidence must be recorded with absolute artifact paths.

## 21. Final Recommendation

Run the ecosystem against a deliberate device and network matrix from the start.

If this discipline holds:

- realtime coaching failures become diagnosable
- local-first trust stays intact
- Mac and mobile roles stay honest under stress
- release confidence becomes evidence-based instead of emotional

That is the right Apple-grade validation posture.

End of document.
