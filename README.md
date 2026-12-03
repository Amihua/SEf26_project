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
