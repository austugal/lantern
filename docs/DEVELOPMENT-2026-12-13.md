# Location-sharing stream ownership — 13 December 2026

## Inspection and scope

Fetched main `20d0087da098cdc3e7305155ea47f79e3a7076f9`; inspected README, roadmap, work records, open PRs and CI. No open GitHub PR or current repository ownership conflict was found. A fresh context search did not return a separate Finish Flutter Repo work record; absence of external active work cannot be independently guaranteed. The 11 December-only cache candidate is complete through PR #59, including main publication. It is not reopened here.

The existing [mobile](https://github.com/austugal/lantern/releases/tag/mobile-preview-20d0087da098) and [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-20d0087da098) previews passed their gates on 12 December. Mobile run [48978537580](https://github.com/austugal/lantern/actions/runs/48978537580) passed 193 Flutter tests, Android APK/JVM checks, 13 installed-APK smoke scenarios, two lifecycle tests, two native WebView fixtures and both iOS builds. Desktop run [48978537588](https://github.com/austugal/lantern/actions/runs/48978537588) passed all three OS packaging/executable checks; Python run [48978537528](https://github.com/austugal/lantern/actions/runs/48978537528) passed on 3.10/3.12/3.13. No earlier release repair is needed. The pinned hardware baseline `mobile-preview-68b3a3233a49` remains unchanged.

Isolated branch: `fix/sharing-stream-ownership-20261213`. Mobile specialist owns only `mobile/lib/src/controller.dart` and `mobile/test/features_test.dart`. Coordinator owns documentation/publication; release specialist reviews read-only. This is a bounded workplace reliability slice from roadmap priority 4. No SDK transport changes, background mode, permissions, desktop source or CI-gate changes are included.

## Behaviour and evidence limits

Sharing data and failed-send callbacks already check attempt ownership; stream error/closure callbacks did not. Add the same disposed/foreground/sharing/epoch/peer checks before changing an error or invoking Stop. An obsolete terminal callback must not stop a later explicit session or send that later peer a stop notice. Current-stream failure/closure must still release its subscription, clear the sharing deadline and send the existing stop notice. The 15-minute limit and explicit opt-in remain unchanged.

Primary Dart documentation inspected on 13 December:

- https://api.dart.dev/dart-async/StreamSubscription/cancel.html
- https://api.dart.dev/dart-async/Stream/listen.html

Dart specifies no events after cancellation. Retained callback replay deliberately tests the controller boundary beyond normal stream delivery; this is defensive hardening, not a reproduced native stream defect. Real stream controls separately exercise normal error/closure handling. No Android–iPhone interoperability, physical-device, production-signing, security-audit, background execution or emergency-service result is claimed.

## Validation

Hosted formatting, analyzer, Flutter regressions and full Android/iOS PR checks remain required before merge. Local Dart/Flutter bootstrap is not retried following the prior automatic approval rejection of an analytics connection. No claim of fresh local Flutter execution is made. Workflow and native adapter files are unchanged; published releases remain available during validation.

## Contributor display

REST HTTP 200 at 13:50:13 GMT lists only austugal (117). Main author shortlog is 109 austugal plus eight Tiago Fitas. The live signed-in homepage at approximately 13:50 UTC still shows Contributors (2), austugal and claude. The [exact Support evidence](CONTRIBUTOR-SUPPORT-EVIDENCE-2026-10-29.md) is refreshed and remains unsent. No history or account changes are made.
