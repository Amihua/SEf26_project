# Sihao M4 + M0 Engineering Evidence

Evidence date: 2026-11-29 (America/New_York)
Branch: `Sihao`
Inherited fork point: `fdd6efc` (`7b55bf1` is the team's first Project 3 commit, which only adds the plan)
Shared M1/M2 integration base: `d2005dd`
Shared M3 integration merge: `588866d`
Verified implementation parent: `3e37aba`
Visual evidence commit: `59ab801`
Teaser commit: `fcfaec3`
M3 catalog walkthrough commit: `1272729`
Final merge SHA: PR #6 merged `Sihao` into `main` as `094cd95` (PR #8 `6eca33e` followed); submitted commit `73675db`

## Honest status

Sihao's presentation, evaluation, normal basket-route integration, and offline
rehearsal work are implemented and tested. Andy's M1, Wenbo's M2, and
Feiyang's M3 are merged into this branch. Therefore:

- the UI is verified against injected fake ports and immutable view data;
- the normal `/basket` route now reads exact-UPCs through inherited
  `AplService`, snapshots live `AppState`, runs M1, and renders the result;
- M2 preview and atomic apply are wired through Wenbo's planner/applier, with
  stale, unsupported, and persistence failures preserved;
- the real route blocks an unknown basket before QR and preserves inherited QR
  navigation after a confirmed repair;
- the default offline rehearsal uses the same M1 analyzer, M2 planner, M2
  applier, and presentation mapper as the live basket while keeping all state
  isolated;
- the normal route constructs Feiyang's concrete `AplCandidateProvider`, maps
  exact-UPC candidates without inventing package evidence, and passes only the
  selected domain candidate into Wenbo's planner;
- the concrete replacement path is verified with fake Firestore through
  search, preview, cancel, retry, apply, and recalculation; separate
  production-composition tests verify the repaired checkout handoff to QR;
- the deterministic 60-second operator runbook, synthetic M1/M2/M3/M4
  screenshots, and 20-second Project 3 teaser are committed;
- M0-WG synthetic fixtures verify the instrument only; participant outcome
  claim is **Not Verified**.

Status: this branch, with all four integrated milestone implementations, was
merged to `main` in PR #6 (`094cd95`). The walkthrough (`7fcc4df`) and poster
(`be9f54c`, `7940f4a`) are committed.

## Implemented M4 delta

| Capability | Evidence | Status |
| --- | --- | --- |
| Readiness states | Empty, loading, ready, attention, error; covered/self-paid/blocked/unknown counts; semantic status | Verified |
| Detailed report | Aggregate counts, stable line keys, item status, issues, evidence, next step, actions | Verified |
| Repair confirmation | Before/after preview, explicit apply, cancel no-op, repeated-tap lock, stale/unsupported/persistence errors | Verified |
| Candidate search UI | Loading, empty, unavailable/retry, exact UPC selection, same-category vs exact package-match evidence | Verified with concrete M3 provider through production composition |
| Live recalculation | Exact-UPCs through inherited APL, immutable AppState snapshot, M1 analysis, stale async rejection, listener disposal | Verified on production route |
| Safe checkout | Unknown basket blocked before QR; repaired basket reaches inherited QR; acknowledgement and cancel remain available | Verified on production route |
| Rehearsal UI | Clearly labeled synthetic; real M1/M2 analyzer/planner/applier; report/preview/apply/retry; AppState isolation | Verified |
| Full M1/M2/M3/M4 journey | Live AppState → report → catalog candidate → preview → atomic apply → recalculate → inherited QR | Verified by combined concrete-provider and production-checkout tests; no single test is claimed to cover every step |
| Replacement journey | Exact APL UPC → UI selection → M2 preview → cancel/retry/apply → recalculate | Verified with concrete `AplCandidateProvider` and fake Firestore |
| Inherited BasketScreen/QR wiring | Optional live panel and guarded checkout preserve the existing QR route; omitted integration preserves inherited behavior | Verified |
| Credential-free rehearsal entry | Login-page action and `/wolfguard-rehearsal` open an isolated four-state scenario without credentials; shopper-data routes remain protected | Verified |
| Signed-in rehearsal entry | Basket-screen shield opens the same isolated scenario using shared M1/M2 logic | Verified |
| Real AppState/domain adapter | M1 report source, M2 repair coordinator, concrete M3 callbacks | Verified |
| Production shared-logic rehearsal driver | Same M1 analyzer, M2 planner/applier, and mapper as normal basket | Verified |

Feature source is under `Project2/lib/features/wolfguard/presentation/`, with a
narrow optional composition seam in inherited `basket_screen.dart` and one
route target change in `app_router.dart`. E2E coverage remains isolated under
`Project2/test/e2e/` and `Project2/integration_test/`. Inherited basket tile and
state logic was not restructured. Sihao's integration tranche did not edit
Andy's domain/engine, Wenbo's repair/AppState, or Feiyang's catalog/service
files. Feiyang's PR #5 included the reviewed `app_router.dart` wiring as the
documented ownership exception.

## Visual evidence

The first four files below were captured from the release web build through
the public deterministic rehearsal route. The M3 image was captured from the
debug-only `tool/wolfguard_m3_walkthrough.dart` entry, which runs the concrete
`AplCandidateProvider` and inherited `AplService` against fake Firestore. All
five are visibly labeled synthetic and contain no credentials or shopper data:

| Artifact | Visible claim |
| --- | --- |
| [`m4_rehearsal.png`](media/m4_rehearsal.png) | M4 public rehearsal plus covered, self-paid, blocked, and unknown states |
| [`m1_report.png`](media/m1_report.png) | M1 whole-basket report, per-line explanations, and explicit package evidence |
| [`m2_repair_preview.png`](media/m2_repair_preview.png) | M2 before/projected-after preview, proposed actions, Apply, and Cancel |
| [`m4_rehearsal_after_apply.png`](media/m4_rehearsal_after_apply.png) | M4 recalculation to zero blocked and zero unknown units after explicit apply |
| [`m3_catalog_candidate.png`](media/m3_catalog_candidate.png) | M3 concrete-provider candidate, same-category rule, and explicit unverified-package warning |

These screenshots prove the deterministic M1/M2/M4 presentation path and the
M3 provider-to-UI path over fake Firestore. The M3 image does not claim a live
official benefit account or verified package match; the separate read-only
live Firestore query check remains documented in `feiyang_m3.md`. These images
do not replace the final walkthrough video.

## Release media

The 20-second teaser is stored at
`Project2/docs/videos/WolfGuard Project3 Teaser.webm` and linked through a
clickable screenshot at the top of the root README. Verified media properties:

- duration: exactly 20.000 seconds;
- container/codec: WebM / VP8;
- frame: 1280×720, 25 fps, square pixels;
- source: only the four inspected release-build screenshots above;
- SHA-256: `40a7c0cb0d8aea8dd6c6af7e6701ae2a1cc71405a0ecb33bf178c178d590eb68`.

The 3-minute-45-second delta walkthrough is stored at
`Project2/docs/videos/WolfGuard Project3 Walkthrough.webm` and linked from the
root README. It is a captioned sequence of the five inspected captures above,
paired with a timed live-narration script. Verified media properties:

- duration: exactly 225.000 seconds;
- container/codec: WebM / VP8;
- frame: 1280×720, 25 fps, square pixels;
- source: the five synthetic captures listed above; no account or shopper data;
- SHA-256: `261dc4d06791c5474f8aeafb3975b26f26217d1c8a55e0ee39e7b99a9339e19a`.

The walkthrough does not replace the separate live fallback in
`sihao_60_second_demo.md` or the debug-only M3 catalog walkthrough tool.

## Poster

The submission-ready poster is stored at
`Project3_Work/WolfGuard/poster/WolfGuard_Project3_Poster.pdf`. Verified
properties and checks:

- one page, US Letter landscape (`792.737 × 612.737` points);
- Group 12 and all four members' full names;
- mission, stakeholders, tech stack, Before/Now/Future milestones, four real
  app captures cropped to readable feature close-ups, exact test/M0 evidence,
  limitations, and both repository URLs;
- repository, public Issues forum, and 3:45 walkthrough QR codes, each with its
  printed URL;
- all three codes decoded successfully both from the generated assets and from
  a 200-DPI raster of the final PDF;
- SHA-256: `903f1243f2ab296a9c42992a927e84ed708b6c70576a62670480a9bbfc7a8e84`
  (regenerated 2026-12-03 for the Group 12 correction).

## Flutter verification

Run from `Project2` with Flutter 3.47.2 / Dart 3.13.2.

| Gate | Command | Result |
| --- | --- | --- |
| Entire inherited + merged delta suite | `flutter test --no-pub --coverage --concurrency=1` | **674/674 passed** |
| Team count reconciliation | inherited 377 + merged delta 297 | **674 total** |
| Sihao presentation + E2E | `flutter test --no-pub test/features/wolfguard/presentation test/e2e/wolfguard_journey_test.dart` | **116/116 passed** |
| Feiyang M3 catalog | `flutter test --no-pub test/features/wolfguard/catalog` | **27/27 passed** |
| Credential-free route delta | route-policy tests plus login-page entry test | **6/6 passed** |
| Device-wrapper source scenarios | E2E + optional seam + production basket + domain rehearsal source files | **21/21 passed** |
| Linux integration device launch | `flutter test --no-pub integration_test/wolfguard_demo_test.dart` | **Not run**: container lacks CMake; wrapper includes the 21 verified source scenarios and passes analyzer |
| Flutter line coverage | generated `coverage/lcov.info` | **92.98%**, 4,117/4,428 lines |
| Strict analyzer | `flutter analyze --no-pub --fatal-infos --fatal-warnings` | **0 issues** |
| Formatter | `dart format --output=none --set-exit-if-changed lib test integration_test tool` | **127 files, 0 changed** |
| Release web build | `flutter build web --release --no-pub` | **PASS**, `build/web` produced |

Sihao's 116 presentation/E2E tests exceed the minimum of 14, and Feiyang's 27
catalog tests exceed the minimum of 12. The merged suite also exceeds the team
target of 100. Final rerun on the submitted `main` commit `73675db`
(2026-12-03): 674 passed, 0 failed, 0 skipped; coverage 4,117/4,428 lines.

## M0-WG instrument

Implemented under `Project3_Work/WolfGuard/M0/`:

- strict paired-trial schema and failure-reason validator;
- 60-second, unsafe-coverage, unknown-acknowledgement, assistance, completion,
  80% success, and +20 percentage-point rules;
- text and JSON reports with exit codes 0/1/2;
- known passing and known failing synthetic fixtures;
- atomic incremental recorder with duplicate and provenance protection;
- reproducible participant protocol in `M0/README.md`.

### Instrument verification

| Gate | Result |
| --- | --- |
| M0-WG evaluator + recorder tests | **42/42 passed** |
| Known passing synthetic fixture | baseline 3/5 (60%), WolfGuard 4/5 (80%), +20pp, exit 0 |
| Known failing synthetic fixture | baseline 3/5 (60%), WolfGuard 3/5 (60%), +0pp, exit 1 |

Required current conclusion:

> M0-WG instrument verified with synthetic passing and failing fixtures;
> participant outcome claim Not Verified.

### Inherited M0 preservation

`python3 -m unittest discover -s Project2_Work/M0 -p 'test_*.py' -v`
completed with **13/13 passed**. This result remains separate from M0-WG.

## Additional repository gates

| Gate | Result |
| --- | --- |
| `.github/scripts` Python tests | **11/11 passed** |
| Project2 APL Python tests | **13/13 passed** using locked `openpyxl==3.1.5` from `scripts/requirements-apl.txt` in a `/tmp` target |
| Firebase configuration consistency | **PASS**; CLI, FlutterFire metadata, and five platform configs agree on `wolfbyte-proj1` |
| JavaScript tests | `node --test scripts/test_enrich_nutrition_off.cjs scripts/test_import.cjs` — **16/16 passed** |
| JavaScript LCOV summary | `node scripts/coverage_summary.cjs coverage/lcov.info` — **4,117/4,428 (93.0%)** |

The container had no system Node runtime, so these gates used the official
Node.js 24.22.3 Linux x64 archive extracted under `/tmp`. Its archive SHA-256
was verified against the release's official `SHASUMS256.txt` before execution;
no repository dependencies were installed or changed.

## Auditable commit sequence

Each small capability was committed independently with ordinary project
messages:

1. `6eb93d3` — M0 scoring rules
2. `9e343cc` — M0 command-line reports and fixtures
3. `6ac4395` — readiness card
4. `d145c9a` — detailed report
5. `ad274f1` — repair preview
6. `96de54a` — isolated rehearsal screen
7. `e3a3a22` — safe checkout handoff
8. `b705fca` — basket review composition
9. `68c39a1` — live basket updates
10. `e04ac81` — checkout review coordination
11. `e39d331` — single-trial validation
12. `7510c93` — atomic trial recorder
13. `cc8a9bb` — candidate search UI
14. `61493f0` — candidate-to-repair connection
15. `48cb197` — complete journey E2E
16. `b0ee896` — M0 trial protocol
17. `d99df68` — formatter compliance
18. `2746c4f` — reject corrupted recording datasets
19. `a96cc60` — offline device demo smoke wrapper
20. `ca92689` — optional BasketScreen panel and guarded QR handoff
21. `5affaba` — deterministic four-state rehearsal fixture
22. `33fae7c` — default offline rehearsal entry from BasketScreen
23. `7c740b1` — expanded device wrapper coverage
24. `6abd278` — rehearsal-to-basket isolation acceptance test
25. `111530a` — explicit package-mismatch evidence scenario
26. `ffb8741` — deterministic 60-second demo runbook
27. `c923134` — shared domain-to-UI mapping
28. `b1c3d06` — live AppState/APL M1 report source
29. `622ec63` — benefit-origin compatibility in immutable snapshots
30. `c01e080` — live M2 repair coordinator
31. `a47812d` — production `/basket` composition
32. `d3c4b57` — shared-domain rehearsal driver
33. `9b03d65` — shared-domain rehearsal on the basket route
34. `c9345a6` — production device-smoke coverage
35. `a1a6805` — production checkout-handoff acceptance
36. `db4c94e` — conservative M3 candidate evidence mapping
37. `717f399` — selected domain candidate to M2 repair bridge
38. `0f92253` — optional M3 production composition seam
39. `3e37aba` — credential-free deterministic rehearsal entry
40. `fcfaec3` — 20-second Project 3 teaser and README entry
41. `1272729` — deterministic M3 provider walkthrough and smoke test

Feiyang's concrete catalog implementation and production wiring arrived in PR
#5; its merge commit is `588866d`. The owned capability commits and evidence
are listed in `evidence/feiyang_m3.md`.

Evidence-only refresh commits are intentionally omitted from this capability
list but remain visible in the complete Git history.

From shared integration base `d2005dd` through the verified implementation
parent, the final integration tranche contains 24 changed files, 3,116
insertions, and 113 deletions. Merge history, not this count alone, is the
authoritative grading evidence.

## Required final-release handoff

1. **Done** (`094cd95`). Review and merge `Sihao` into the team default branch
   without rewriting the milestone history.
2. **Done** (2026-12-03, on `73675db`). Rerun the complete Section 13 gate on
   the resulting default-branch SHA and record that SHA in every owner's
   evidence file.
3. **Done** (2026-12-03). Have Feiyang refresh `feiyang_m3.md`; its pre-merge
   status text still says the production route is not wired, although PR #5
   now wires it. It should reference the M3 integration screenshot now stored
   under `evidence/media/`.
4. **Open; repository owner only.** Upload the finished poster PDF to Moodle
   and the shared poster folder with the inherited and fork URLs. The poster,
   teaser, and walkthrough are linked from the README.
5. Keep the participant M0 claim **Not Verified** unless real participant
   trials are completed under the documented protocol.
