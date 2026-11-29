# WolfGuard Project 3 Walkthrough Narration

Target video: `Project2/docs/videos/WolfGuard Project3 Walkthrough.webm`  
Target duration: 3 minutes 45 seconds  
Operator rule: start the video immediately and narrate live. Do not use setup
time during the five-minute tutor slot.

## Timeline

| Time | What the operator says |
| --- | --- |
| 0:00–0:12 | We inherited WolfBite and extended it rather than rewriting it. WolfGuard prevents avoidable checkout surprises across the whole basket. |
| 0:12–0:30 | At fork `7b55bf1`, the app already had product lookup, a basket, allowance tracking, checkout help, and 377 passing Flutter tests. Those behaviors remain. |
| 0:30–0:55 | M1 analyzes every basket line together and explicitly separates covered, self-paid, blocked, and unknown units. Unknown evidence never becomes a coverage claim. |
| 0:55–1:20 | M2 shows the before and projected-after basket before any mutation. Cancel changes nothing; Apply commits one checked plan and rejects stale plans. |
| 1:20–1:45 | M3 uses the concrete APL provider and inherited service. It preserves the exact UPC and same-category evidence, while saying package size is not verified. This capture uses fake Firestore; the separate live check is read-only. |
| 1:45–2:05 | M4 exposes a credential-free, visibly synthetic rehearsal. A tutor can open it immediately without a Firebase account or shopper data. |
| 2:05–2:25 | After explicit Apply, WolfGuard recalculates the basket. The prepared fixture reaches zero blocked and zero unknown units before the inherited QR handoff. |
| 2:25–2:50 | On the current Sihao branch, 674 of 674 Flutter tests pass. Coverage is 4,117 of 4,428 lines, or 92.98 percent. Strict analysis reports zero issues and the release web build passes. |
| 2:50–3:15 | The inherited M0 instrument still passes 13 of 13 tests. M0-WG passes 42 of 42 instrument tests; its deterministic fixture improves from 60 to 80 percent, a 20-point delta. Real participant outcome remains Not Verified. |
| 3:15–3:35 | The audience is WIC shoppers preparing for checkout. WolfGuard explains conflicts early, preserves uncertainty, and never claims to be an official benefit balance or checkout decision. |
| 3:35–3:45 | WolfGuard: fix the basket before the register. The repository, evidence, exact commands, and 60-second live runbook are linked from the README. |

## If the tutor asks “show me live”

Run the credential-free release rehearsal documented in
`sihao_60_second_demo.md`. For M3, run
`flutter run -d web-server -t tool/wolfguard_m3_walkthrough.dart --web-port 8084`
from `Project2`; this debug-only evidence tool uses fake Firestore and is
visibly labeled synthetic.
