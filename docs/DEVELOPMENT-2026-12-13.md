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


## PR validation progress

[Draft PR #60](https://github.com/austugal/lantern/pull/60) contains source commit `cb5a98bf1b8bfc644fd6952c3ae3a7da48770fd5`, tree `7a4873fd3cc0ac296527709e71fd6481dcb3265b`, identical to the checked local tree. Independent review found no blocker. Local whitespace and 143 relative links passed. Fresh local Python validation passed Ruff lint, format (99 files), strict mypy (21 files), and all 136 tests.

[Mobile PR run 49117870833](https://github.com/austugal/lantern/actions/runs/49117870833), checks job `151092196133`, passed Dart formatting (44 files, zero changed), analyzer and **207 Flutter tests** at 13:53:39 UTC on 13 December, including all 14 new cases. [Python PR CI 49117870809](https://github.com/austugal/lantern/actions/runs/49117870809) passed on 3.10, 3.12 and 3.13. Full Android/iOS native validation is still required; no merge or new release is claimed at this checkpoint.

Android APK job `151092196150` passed, including SessionInbox checks, 33 strict packet checks, 124 callback checks and 77 rejected-ledger checks. The APK completed at 13:57:10 UTC. iOS job `151092195914` passed simulator and unsigned-device builds. Emulator validation remains pending at this checkpoint.


### Hosted runner interruption

Emulator job `151093787690` passed all 13 installed-APK smoke scenarios (last at 14:01:40 UTC), then rebuilt the fixture APK. At 14:06:23 UTC the log reports: "The runner has received a shutdown signal." The job ended during the instrumentation build before lifecycle or WebView results; this is not a successful native gate or a demonstrated application/test failure. A failed-job-only retry was requested on unchanged `cb5a98bf1b8bfc644fd6952c3ae3a7da48770fd5`. No timeout, dependency, source or test change was used to bypass it. PR #60 remains draft until full native acceptance succeeds.


## Completed PR acceptance

The failed-job-only retry, [attempt 2](https://github.com/austugal/lantern/actions/runs/49117870833/attempts/2), passed on unchanged source. Emulator job `151097017090` restored the exact Gradle lane key at 14:08:21 UTC, passed all 13 installed-APK smoke scenarios (last 14:12:23), finished both lifecycle tests at 14:18:40 with `BUILD SUCCESSFUL` at 14:18:41, and passed both native WebView fixtures at 14:19:19. The workflow completed successfully and PR publication was correctly skipped. No source, timeout, dependency or test-gate workaround was introduced for the runner interruption.

This completes the bounded sharing-stream ownership source/PR milestone: formatter/analyzer, 207 Flutter tests, Android APK/JVM/emulator/lifecycle/WebView, both iOS builds and Python CI all passed. Later evidence changes are Markdown only; application and workflow remain identical to validated `cb5a98bf1b8bfc644fd6952c3ae3a7da48770fd5`. Main publication will run its independent gates; no new release is claimed before that succeeds. Existing previews and pinned hardware baseline remain preserved.
