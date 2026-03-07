# STS Device Validation Runbook and Evidence Pack

Date: 2026-03-07
Owner: Kevin
Status: Canonical draft v1
Scope: Planning only

## 1. Purpose

This document defines the operational runbook for device and network validation in the STS ecosystem.

It answers:

1. How a real validation run should be prepared
2. What artifacts must be captured in each run
3. How evidence should be named, stored, and reviewed
4. How PASS, HOLD, and FAIL decisions should be made
5. How the matrix, fixtures, screenshots, logs, and summary report fit together
6. How future teams keep validation reproducible instead of improvising

This is the operator-facing companion to:

- `STS_Master_Test_and_Validation_Strategy_v1.md`
- `STS_Fixture_and_Golden_Media_Library_Plan_v1.md`
- `STS_Device_and_Network_Validation_Matrix_v1.md`

## 2. Core Decision

Recommendation:

- Treat every device validation run as a formal evidence-producing exercise.
- Use one standard run package structure for all tiers and scenarios.
- Require a written run summary plus raw artifacts.
- Require absolute paths, stable run IDs, and scenario-level results.
- Make HOLD and FAIL explicit instead of hand-waving uncertainty away.

If the matrix defines what must be proven, this document defines how that proof is gathered.

## 3. Why This Matters

Without a runbook, even a strong validation matrix will decay into:

- inconsistent screenshots
- missing logs
- unclear device identities
- no record of which network profile was actually used
- unverifiable pass claims
- impossible later comparisons

The runbook exists to turn testing into evidence.

## 4. Relationship to the Existing STS Discipline

This document should preserve the same spirit as the existing STS execution discipline:

- exact commands
- exact evidence paths
- explicit PASS or FAIL
- no silent assumptions

This is not a replacement for repo build and parity discipline.
It is the cross-platform device-validation companion to it.

## 5. Run Types

The ecosystem should support several run types.

## 5.1 Smoke run

Purpose:

- fast confidence on one or two representative device tiers

Use for:

- daily or frequent confidence checks
- targeted feature follow-up

## 5.2 Milestone run

Purpose:

- validate the required scenario subset for a milestone or phase gate

Use for:

- internal phase acceptance
- pre-beta gates

## 5.3 Release candidate run

Purpose:

- full required matrix execution for a release candidate

Use for:

- ship/no-ship decisions
- promo-quality readiness checks

## 5.4 Focused investigation run

Purpose:

- reproduce one failure mode or one device/network risk

Use for:

- degraded network regressions
- route-change bugs
- thermal regressions
- proxy mismatch investigation

## 6. Run Identity and Naming

Every run needs a stable run ID.

Recommended format:

`STS-DVR-YYYYMMDD-HHMM-<scope>-<operator>`

Examples:

- `STS-DVR-20260307-1430-rc1-kevin`
- `STS-DVR-20260307-1815-realtime-m1d1-kevin`

Rules:

- use UTC or clearly declared local time with timezone in the summary
- keep run IDs immutable once artifacts are generated
- use the same run ID across all logs, screenshots, manifests, and summary files

## 7. Recommended Evidence Directory Layout

Store run artifacts under the external planning and validation volume, not in the app repo.

Recommended root:

`/Volumes/Kevin/iT_Factor_MacOS_Ecosystem/11_Test_Strategy/Runs/`

Recommended per-run structure:

```text
<runID>/
  00_run_summary.md
  01_environment_manifest.json
  02_scenario_ledger.csv
  03_commands.md
  04_notes.md
  screenshots/
  recordings/
  logs/
  xcresult/
  exports/
  diagnostics/
  checksums/
```

This structure should be used consistently even when some folders are empty.

## 8. Required Core Files Per Run

## 8.1 `00_run_summary.md`

Human-readable summary of:

- run purpose
- build under test
- devices used
- network profiles used
- scenarios executed
- overall PASS, HOLD, or FAIL
- key issues and recommendations

## 8.2 `01_environment_manifest.json`

Machine-readable record of:

- run ID
- operator
- date and time
- exact device models
- OS versions
- Xcode version
- app build identifiers
- package or branch references where applicable
- accessories used

## 8.3 `02_scenario_ledger.csv`

Scenario-level truth table.

Each row should capture:

- scenario ID
- scenario title
- device tier
- exact device
- network profile
- route used
- start time
- end time
- result
- artifact path references
- notes

## 8.4 `03_commands.md`

Capture exact commands used for:

- build
- targeted parity
- simulator prep if used
- any network-shaping or capture-tool commands
- export or evidence-tool commands

Do not rely on memory.

## 8.5 `04_notes.md`

Optional but recommended narrative notes for:

- unusual behavior
- operator observations
- ambiguity that may force HOLD

## 9. Required Evidence Families

Every serious run needs evidence from multiple families.

## 9.1 Build evidence

Must include:

- build command
- pass or fail status
- absolute log path

If the run depends on a specific artifact build, capture that artifact identity explicitly.

## 9.2 Parity evidence

Must include:

- exact parity command or test scope
- pass or fail status
- absolute log path

## 9.3 Device and OS evidence

Must include:

- device tier
- exact model name
- OS version
- storage and battery notes when relevant
- thermal state if material

## 9.4 Visual evidence

Must include screenshots or recordings for the required key states.

Required key states vary by scenario, but usually include:

- launch or baseline
- connected session state
- recording state
- post-take state
- degraded or disconnected state when relevant
- export completion or failure state when relevant

## 9.5 Runtime evidence

Must include:

- console logs or app diagnostics
- timestamps for significant events
- reconnect or recovery timing notes where relevant

## 9.6 Artifact evidence

Where applicable, include:

- exported media
- generated review proxies
- generated thumbnails
- waveform images
- archive packages

## 10. Screenshot and Recording Naming Convention

Recommended naming format:

`<runID>__<scenarioID>__<deviceTier>__<state>.png`

Examples:

- `STS-DVR-20260307-1430-rc1-kevin__DN-06__M1__recording.png`
- `STS-DVR-20260307-1430-rc1-kevin__DN-10__M3__degraded-banner.png`

Recommended recording format:

`<runID>__<scenarioID>__<deviceTier>__walkthrough.mov`

Rules:

- use lowercase state tokens where possible
- avoid spaces
- keep names human-readable

## 11. Log and Export Naming Convention

Recommended examples:

- `logs/<runID>__gateA.log`
- `logs/<runID>__parity.log`
- `logs/<runID>__DN-06__runtime.log`
- `exports/<runID>__DN-18__reel-export.mov`
- `diagnostics/<runID>__DN-12__session-state.json`

Use absolute paths in the summary and ledger.

## 12. Preflight Checklist

Before starting a run, the operator should confirm:

1. The build under test is identified and installed where needed.
2. Required devices are available and charged.
3. Required accessories are available.
4. Required fixture pack version is identified.
5. Required network profile tools or environment are ready.
6. Artifact root folder exists and is empty or newly created for the run.
7. Commands file has been started.
8. Scenario subset for this run is explicitly chosen.

If any of these are missing, do not start a serious run.

## 13. Scenario Selection Rules

The operator must not improvise the scenario list halfway through the run.

Before execution, declare:

- run type
- required scenario IDs
- optional scenario IDs
- device tiers being used
- network profiles being used

Recommended rule:

- smoke runs may use a reduced subset
- milestone runs must include the milestone-required subset
- release candidate runs must include the full required subset from the current matrix

## 14. Recommended Run Order

Use a predictable sequence so evidence remains comparable.

Recommended order:

1. build and parity evidence
2. environment manifest capture
3. baseline local-only scenario(s)
4. live-session normal-network scenario(s)
5. degraded network scenario(s)
6. route-change scenario(s)
7. post-take and review scenario(s)
8. editor or voice-over scenario(s) where in scope
9. thermal or stress scenario(s)
10. summary and decision

This order reduces noise and avoids contaminating later runs with unexplained state.

## 15. Scenario Execution Record

For each scenario:

1. record start time
2. record device tier and exact device
3. record network profile
4. record accessory route
5. execute the scenario
6. capture required screenshots or recordings
7. capture logs and diagnostics
8. record result and short notes

Do not wait until the end of the day to reconstruct what happened.

## 16. Required Summary Sections

Every `00_run_summary.md` should include:

- Run ID
- Date
- Operator
- Purpose
- Build Under Test
- Fixture Pack Version
- Device Coverage
- Network Coverage
- Scenario Results
- Key Findings
- PASS, HOLD, or FAIL
- Follow-up Required

## 17. PASS, HOLD, and FAIL Rules

## 17.1 PASS

Use PASS only when:

- all required scenarios passed
- required evidence is complete
- no unresolved ambiguity remains
- no critical privacy, authority, or data-loss issue occurred

## 17.2 HOLD

Use HOLD when:

- required evidence is incomplete
- one or more scenarios were skipped without explicit waiver
- behavior was ambiguous or inconsistent
- logs or screenshots are missing for a materially important state
- reproduction is needed before a decision

HOLD is not failure, but it is not approval either.

## 17.3 FAIL

Use FAIL when:

- a required scenario fails
- the app crashes or deadlocks
- owner authority is compromised
- review permissions leak
- exported or review artifacts are corrupted
- degraded-network behavior loses required continuity

## 18. Evidence Pack Template

Recommended summary block:

```text
# STS Device Validation Evidence Pack
- Run ID:
- Run Type:
- Purpose:
- Build Under Test:
- Fixture Pack Version:
- Device Tiers Used:
- Exact Devices:
- Network Profiles Used:
- Accessory Routes Used:
- Required Scenarios:
- Optional Scenarios:
- Gate A Command:
- Gate A Result:
- Gate A Log Path:
- Parity Command(s):
- Parity Result:
- Parity Log Path(s):
- Artifact Root:
- Overall Result: PASS|HOLD|FAIL
- Blocking Issues:
- Follow-Up Required:
```

This should appear near the top of `00_run_summary.md`.

## 19. Handling Missing or Partial Evidence

If an artifact is missing:

- record it explicitly
- do not silently omit it
- mark the affected scenario HOLD unless the missing artifact is truly non-material

If a recording fails but screenshots exist:

- decide whether screenshots are sufficient for that scenario
- record the rationale

Evidence quality matters as much as pass claims.

## 20. Privacy and Redaction Rules

Validation artifacts must obey the same privacy rules as the fixture library.

Do not include:

- customer private media
- raw backup folders
- personal account secrets
- unredacted private identifiers that are unnecessary for debugging

When in doubt:

- use fixture assets
- use test accounts
- redact operator-only secrets from shareable summaries

## 21. Review and Handoff Process

After the run:

1. operator assembles the summary
2. operator verifies all referenced artifact paths exist
3. reviewer checks scenario ledger against summary claims
4. reviewer confirms PASS, HOLD, or FAIL
5. any follow-up items are linked explicitly

This avoids "looks good to me" with missing proof.

## 22. Retention Rules

Recommended retention posture:

- smoke runs may have shorter retention
- milestone and release-candidate runs should be retained longer
- failed or historically important runs should be preserved for comparison

At minimum, preserve:

- summary
- scenario ledger
- command record
- critical screenshots
- logs tied to failures

## 23. Future Automation

Later, parts of the runbook can be automated:

- manifest generation
- command capture
- screenshot naming
- checksum generation
- result-bundle collection
- summary templating

Do not automate away the need for human judgment on PASS, HOLD, or FAIL.

## 24. Phase Recommendation

## Phase DVR0. Manual discipline

Deliver:

- run ID convention
- evidence directory convention
- summary template
- scenario ledger template

## Phase DVR1. Semi-automated packaging

Deliver:

- manifest generator
- evidence-pack folder bootstrap
- checksum helper
- screenshot naming helper

## Phase DVR2. Integrated validation tooling

Deliver:

- run launcher
- scenario selection presets
- artifact bundle generation
- trend comparison against prior runs

## 25. Decisions To Lock Now

1. Every serious device run must generate a standard run package.
2. Absolute artifact paths are mandatory in summaries and ledgers.
3. PASS, HOLD, and FAIL are formal outcomes, not informal feelings.
4. Required scenarios must be declared before execution begins.
5. Build, parity, visual, runtime, and artifact evidence are all first-class parts of one pack.
6. Validation artifacts belong on the external ecosystem volume, not mixed into the app repo.
7. Missing material evidence forces HOLD or FAIL, never silent omission.
8. Fixture and privacy rules apply to validation evidence exactly as they do to the fixture library.

## 26. Recommended Next Documents

After this spec, the highest-value adjacent documents are:

1. `08_STS_Director_macOS/STS_Project_Template_and_Derived_Artifact_Spec.md`
2. `04_Realtime/STS_Session_Invite_and_Presence_Model.md`
3. `11_Test_Strategy/STS_Realtime_Session_Test_Harness_Plan.md`

