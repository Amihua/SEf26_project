# WolfGuard 60-Second Offline Demo

Owner: Sihao  
Mode: deterministic synthetic rehearsal  
Entry: from the login page select `Try WolfGuard rehearsal`, or open
`/wolfguard-rehearsal` directly. No account or credentials are required.

## What this proves

- WolfGuard is reachable from the inherited product without login or setup.
- Covered, self-paid, blocked, and unknown outcomes are visible together.
- A package mismatch names the selected and permitted synthetic sizes.
- Repair is previewed before apply and updates the rehearsal counts.
- Returning to Login proves that no shopper account or basket was opened.

This path is explicitly labeled `Synthetic sample — not live benefits`. It
uses the production M1 analyzer, M2 planner/applier, and M4 mapper/widgets. It
does not exercise the separately integrated M3 provider and must not be
presented as M3 or participant M0 evidence.

## Timed operator script

| Time | Operator action | Visible evidence / narration |
| ---: | --- | --- |
| 0–6 s | On Login, select `Try WolfGuard rehearsal`. | “No account, camera, or network setup is required for this synthetic path.” |
| 6–13 s | Pause on the rehearsal banner and summary. | Read the synthetic warning; show `Covered 1`, `Self-paid 1`, `Blocked 1`, and `Unknown 1`. |
| 13–25 s | Select `Review with WolfGuard`; scroll to `Synthetic blocked cereal`. | Show the package-size mismatch, including 24 oz selected versus 18 oz benefit evidence. |
| 25–36 s | Select `Preview safe repair`. | Show `Before` and `Projected after`; this offline fixture deliberately supplies no catalog candidate, so the shared planner conservatively keeps both unsafe lines self-paid. |
| 36–44 s | Select `Apply repairs`. | The rehearsal recalculates to `Covered 1`, `Self-paid 3`, `Blocked 0`, `Unknown 0`. |
| 44–52 s | Point to `Checkout preflight reviewed`. | “Unknown evidence was kept conservative rather than guessed as covered.” |
| 52–60 s | Use Back to return to Login. | “The rehearsal never opened or changed live shopper state.” |

Do not spend demo time explaining implementation classes. The audience should
see the before/after counts, package evidence, explicit confirmation, and state
isolation.

## Pre-demo check

From `Project2/`:

```sh
flutter test --no-pub \
  test/routing/app_route_access_test.dart \
  test/screens/login_screen_test.dart \
  test/features/wolfguard/presentation/wolfguard_basket_screen_test.dart \
  test/features/wolfguard/presentation/wolfguard_domain_rehearsal_driver_test.dart
```

Expected result: 29 tests pass. The route-policy tests prove that rehearsal is
public while shopper-data routes stay protected. The production-route test
also completes a repair, returns to the inherited Basket, and compares basket
contents and balances with their pre-rehearsal snapshots.

For a device-equipped machine, run:

```sh
flutter test --no-pub integration_test/wolfguard_demo_test.dart -d DEVICE_ID
```

The device wrapper includes 21 verified source scenarios: two full journey
tests, seven optional-seam tests, six production-basket tests, and six
shared-domain rehearsal tests. It uses fake or synthetic evidence and does not
contact production services.

## Recovery during a tutor demo

1. If the normal signed-in path is unavailable, use the public login-page
   rehearsal entry above.
2. If the app cannot launch on the available device, run the integration test
   on a configured Flutter device.
3. If neither environment is available, play the recorded walkthrough while
   narrating the same timestamps.

The operator must still keep the installed app available in case the tutor asks
to repeat the live rehearsal.

## Recording checklist

- Record at 1080p or higher with pointer/touch indicators visible.
- Keep the synthetic warning in frame before showing any status counts.
- Capture the package-size evidence and the before/after repair preview.
- End on the unchanged inherited Basket screen.
- Do not show credentials, participant data, card numbers, or PINs.
- Store the final clip URL in the merged README; do not claim a URL before it
  exists.
