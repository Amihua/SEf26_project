# WolfBite 🐺

<p align="center">
  <strong>A WIC shopping assistant for product lookup, basket management, and checkout guidance</strong>
</p>

<p align="center">
  <a href="https://youtu.be/_mOV8Hwv8wI">
    <img src="Project3_Work/WolfGuard/evidence/media/m4_rehearsal.png"
         alt="Watch the WolfGuard Project 3 teaser"
         width="760">
  </a>
</p>

<p align="center">
  <strong><a href="https://youtu.be/_mOV8Hwv8wI">20-second teaser</a></strong> ·
  <strong><a href="https://youtu.be/Hq7lyIhvIMs">3:45 walkthrough</a></strong> ·
  <a href="Project3_Work/WolfGuard/poster/WolfGuard_Project3_Poster.pdf">Project 3 poster</a>
</p>

[![DOI](https://zenodo.org/badge/1343158445.svg)](https://doi.org/10.5281/zenodo.23523951)
[![Flutter CI](https://github.com/Amihua/SEf26_project/actions/workflows/flutter-ci.yml/badge.svg?branch=main&event=push)](https://github.com/Amihua/SEf26_project/actions/workflows/flutter-ci.yml?query=branch%3Amain)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](Project2/LICENSE.md)
[![Dart API](https://img.shields.io/badge/Dart-API%20docs%20%28inherited%20Project%202%29-0175C2?logo=dart&logoColor=white)](https://closeabigaile.github.io/SEf26_project/)

## Project 3 delta

WolfGuard extends the inherited Project 2 app; it does not replace it.

- **Inherited commit:** [`fdd6efc`](https://github.com/closeabigaile/SEf26_project/commit/fdd6efc)
  (last Project 2 commit, Group 7).
- **Submitted Project 3 commit:** `73675db` ·
  [full delta `fdd6efc...73675db`](https://github.com/Amihua/SEf26_project/compare/fdd6efc...73675db)

| Milestone | Owner | Merged in | Evidence |
| --- | --- | --- | --- |
| M1 · Whole-basket checkout preflight | Andy Yu | PR #3 (`b10be31`) | [andy_m1.md](Project3_Work/WolfGuard/evidence/andy_m1.md) |
| M2 · Confirmed multi-action repair plan | Wenbo Li | PR #4 (`d2005dd`) | [wenbo_m2.md](Project3_Work/WolfGuard/evidence/wenbo_m2.md) |
| M3 · Evidence-safe APL replacement search | Feiyang Zheng | PR #5 (`588866d`) | [feiyang_m3.md](Project3_Work/WolfGuard/evidence/feiyang_m3.md) |
| M4 · Live readiness, rehearsal, and safe handoff | Sihao Liu | PR #1 (`9d52e18`), PR #6 (`094cd95`) | [sihao_m4_m0.md](Project3_Work/WolfGuard/evidence/sihao_m4_m0.md) |

All four milestones reached `main` through PR #6 (`094cd95`). New code lives
in `Project2/lib/features/wolfguard/`. Inherited source files touched
(`git diff --numstat fdd6efc..73675db -- Project2/lib`, excluding
`features/wolfguard`):

| File | Lines added / removed |
| --- | --- |
| `Project2/lib/app_router.dart` | +42 / −31 |
| `Project2/lib/screens/basket_screen.dart` | +53 / −7 |
| `Project2/lib/screens/login_screen.dart` | +19 / −0 |
| `Project2/lib/services/apl_service.dart` | +77 / −0 |
| `Project2/lib/state/app_state.dart` | +68 / −1 |

One new file sits outside the feature folder:
`Project2/lib/routing/app_route_access.dart` (+24, the credential-free
rehearsal route policy).

**Tests on `73675db`** (Flutter 3.47.2, Dart 3.13.2, run from `Project2/`):
**674 passed, 0 failed, 0 skipped**
(`flutter test --no-pub --coverage --concurrency=1`). The inherited commit
`fdd6efc` runs 377 tests, so Project 3 adds 297. Line coverage is
4117 / 4428 (92.98%). Strict `flutter analyze` reports no issues, the
formatter changes no files, and the release web build succeeds.

**Evaluations (M0).** Run from the repository root.

~~~bash
# Inherited Project 2 checkout-help M0 (tests, then known fixtures)
python3 -m unittest discover -s Project2_Work/M0 -p 'test_*.py'
python3 Project2_Work/M0/evaluate_checkout_trials.py Project2_Work/M0/trial_data/passing_example.json
python3 Project2_Work/M0/evaluate_checkout_trials.py Project2_Work/M0/trial_data/failing_example.json

# New M0-WG (WolfGuard resolves a risky basket within 60 seconds)
python3 -m unittest discover -s Project3_Work/WolfGuard/M0 -p 'test_*.py'
python3 Project3_Work/WolfGuard/M0/evaluate_wolfguard_trials.py Project3_Work/WolfGuard/M0/trial_data/passing_example.json
python3 Project3_Work/WolfGuard/M0/evaluate_wolfguard_trials.py Project3_Work/WolfGuard/M0/trial_data/failing_example.json
~~~

- **Inherited M0:** 13 tests pass. The known passing fixture scores
  60% → 80% (+20 percentage points, overall PASS); the known failing fixture
  scores 60% → 60% (overall FAIL). This scorer prints the verdict and exits 0
  in both cases.
- **M0-WG:** 42 tests pass. The known passing fixture scores 60% → 80%
  (+20 percentage points, PASS, exit 0); the known failing fixture scores
  60% → 60% (FAIL, exit 1).
- Both fixtures are synthetic. They verify the instruments only:
  **the M0-WG participant outcome claim is Not Verified.**

**Demo and narration:**
[60-second live-demo runbook](Project3_Work/WolfGuard/evidence/sihao_60_second_demo.md) ·
[walkthrough narration](Project3_Work/WolfGuard/evidence/walkthrough_narration.md) ·
[M0-WG protocol and instrument](Project3_Work/WolfGuard/M0/README.md) ·
[team plan](Project3_Work/WolfGuard/WOLFGUARD_ALL_IN_ONE_PLAN.md)

## About

WolfBite is a Flutter/Firebase prototype for helping WIC shoppers find products,
manage a basket, and understand checkout guidance. It uses an imported North
Carolina WIC Authorized Product List (APL).

Project 3 adds **WolfGuard**: whole-basket analysis, repair previews,
APL-backed replacements, and a safe handoff to the QR checkout flow.

The app is in **Project2/**. Project reports and evidence are stored in the
corresponding **Project*_Work/** directories.

## Features

### WolfGuard

- Whole-basket coverage and readiness analysis
- Confirm-before-apply repair plans
- Evidence-safe APL replacement suggestions
- Recalculation and QR checkout handoff

### Core application

- Barcode and manual product lookup
- Basket quantities and demo allowance tracking
- Nutrition details and same-category comparisons
- Item-level checkout help
- Firebase authentication and saved baskets
- Receipt OCR import and QR basket summaries

## Quick start

Requires Flutter 3.47.2, Git, and Chrome or a configured mobile device.

~~~bash
git clone https://github.com/Amihua/SEf26_project.git
cd SEf26_project/Project2
flutter pub get
flutter run -d chrome
~~~

For platform setup and troubleshooting, see the
[installation guide](INSTALL.md) and [Firebase setup](Project2/FIREBASE_SETUP.md).

## Testing

Run from **Project2/**:

~~~bash
flutter test
flutter test --coverage
flutter analyze
~~~

See [Testing WolfBite](Project2/docs/TESTING.md) for CI checks and known gaps.

## Videos

- Project 3: [teaser](https://youtu.be/_mOV8Hwv8wI) · [walkthrough](https://youtu.be/Hq7lyIhvIMs)
- Project 2: [teaser](Project2/docs/videos/Wolfbite%20Teaser%20Video.mov) · [walkthrough](Project2/docs/videos/WolfBite%20Walkthrough.mov)
- [Previous-team demos](https://drive.google.com/drive/folders/1f9GWDyXS6KWoICaTHnpUJQOfn6ZkmLgA?usp=sharing)

## Documentation

- [User Guide](USER_GUIDE.md)
- [Installation Guide](INSTALL.md)
- [Testing](Project2/docs/TESTING.md)
- [Dart API Documentation (inherited Project 2; not built from WolfGuard code)](https://closeabigaile.github.io/SEf26_project/)
- [Third-Party Libraries](THIRD_PARTY_LIBRARIES.md)
- [APL Import Guide](Project2/FIREBASE_UPLOAD.md)
- [Contributing Guidelines](Project2/CONTRIBUTING.md)
- [AI Usage and Human Review](AI_USAGE.md)

Dependency versions are recorded in
[pubspec.lock](Project2/pubspec.lock); licenses and notices are listed in
[Third-Party Libraries](THIRD_PARTY_LIBRARIES.md).

## Prototype limitations

- APL listing does not confirm a shopper's remaining benefits.
- Demo allowances are not connected to an official WIC account.
- Checkout guidance does not guarantee retailer acceptance.
- Receipt OCR depends on OCR.space and is not verified for every receipt or
  platform.

## Team

- **Project 3 — WolfGuard, Group 12:** Andy Yu, Wenbo Li, Feiyang Zheng, and
  Sihao Liu
- **Project 2 — Group 7:** Abigail Close, Aditya Mahajan, Satwi Shah, and
  Supreme Constantine
- **Previous contributors:** Jacob Phillips, Aarya Rajoju, Aadya Maurya,
  Galav Sharma, Janelle Correia, Group 1, and other CSC 510 contributors

## License and support

Licensed under the [MIT License](Project2/LICENSE.md).

Report questions and bugs through
[GitHub Issues](https://github.com/Amihua/SEf26_project/issues).

<p align="center">
  <sub>Built with Flutter · Powered by Firebase</sub>
</p>
