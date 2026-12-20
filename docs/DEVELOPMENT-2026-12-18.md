# Guardian request completion ownership — 18 December 2026

Inspected main `f47d3e613422753675196bc083afeb8fc7a9ad02`, README, roadmap, work records, open PRs and CI. No Lantern PR was open. Finish Flutter Repo's active maintenance work is in a different repository; no overlapping Lantern ownership was identified. The 11 December cache candidate is complete and not reopened. Local Git fetch encountered a certificate-chain error; GitHub's authenticated connector independently confirmed the exact main SHA already present locally. Certificate validation was not disabled.

Main [mobile](https://github.com/austugal/lantern/actions/runs/49553567156), [desktop](https://github.com/austugal/lantern/actions/runs/49553567281) and [Python](https://github.com/austugal/lantern/actions/runs/49553567145) gates passed. The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-f47d3e613422) published 15 December at 14:01:22 UTC; [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-f47d3e613422) at 13:42:36 UTC. Main logs record 219 Flutter tests at 13:42:11 UTC, both iOS builds at 13:44:48/13:47:32, 13 APK scenarios through 13:52:57, two lifecycle tests finished at 14:00:17, and two WebView fixtures at 14:00:59 UTC. Existing releases and pinned hardware baseline `mobile-preview-68b3a3233a49` remain preserved.

## Bounded scope and ownership

Isolated branch `fix/mobile-reliability-20261218`. Mobile specialist owns `mobile/lib/src/controller.dart` and `mobile/test/guardian_request_test.dart`; coordinator owns documentation/publication; independent specialist reviews read-only.

A native guardian-request send Future can remain pending beyond the existing 35-second request deadline. After the user explicitly sends another request, rejection of the old Future previously cleared the new request and cancelled its deadline. A rejection after a received acceptance/decline also overwrote that response's status. Per-request identity checks limit completion effects to the current pending request. This is native-call completion ownership, not new wire-level response correlation: guardian responses still carry no request ID, and late responses across retries remain a separate protocol limitation.

Explicit peer consent, foreground-only behavior, timer/resource limits and packet formats remain. No transport, native adapter, workflow, desktop source or permission expansion is included. Alerts reach only the connected consenting peer; they do not contact emergency services or confirm human response. No physical-device, production-signing, security-audit, background or Android–iPhone capability is claimed.

## Validation

Hosted formatting, analyzer, Flutter regressions and full Android/iOS/Python CI are required before merge. Local Dart/Flutter commands are not retried following the prior automatic approval rejection of an analytics connection. Eight new held-Future regressions cover expiry, a later request deadline, acceptance/decline, current failure and retry, successful submission without consent, background and disposal. Expected suite: 227 tests; execution remains pending. Independent read-only review found no logic blocker. Whitespace validation passed. Exact execution evidence will be added after CI.

Primary Dart documentation inspected on 18 December: [Timer.cancel](https://api.dart.dev/dart-async/Timer/cancel.html) suppresses the timer callback; [Completer.completeError](https://api.dart.dev/dart-async/Completer/completeError.html) completes an already-observed Future with an error. Regressions use real Future completion and simulated time, not callbacks invoked after timer cancellation. No transport SDK changes are made.

## Contributor attribution

REST HTTP 200 at 13:47:21 GMT lists only austugal (120 contributions). Main shortlog contains 109 austugal and eleven Tiago Fitas commits, the same owner; no Claude/co-author trailer was found on main. The live rendered sidebar around 13:46 UTC still lists austugal and claude, 63 days after the 16 October correction. Exact Support evidence is refreshed and remains unsent. Retained old refs/releases are disclosed; no removal or cache-cause claim is made.


## Completed PR acceptance — verified 20 December 2026

Current main remains `f47d3e613422753675196bc083afeb8fc7a9ad02`; PR #63 is the only open Lantern PR. Existing main mobile, desktop and Python runs remain successful and the 15 December releases are preserved. Completion of this active milestone takes precedence over starting new work.

[PR #63](https://github.com/austugal/lantern/pull/63), source `55505ae088cbfe798cf79e171e2b8f6c0758a62e`, tree `2be2334ca51fdac97981ac4b00292f819b76c08b`, passed [mobile CI 50308607114](https://github.com/austugal/lantern/actions/runs/50308607114) on 18 December. Logs record formatting (45 files, zero changed), analyzer and **227 Flutter tests** at 13:50:41 UTC. Android APK/JVM checks passed. iOS simulator built at 14:00:06 and unsigned device at 14:03:02 UTC. Emulator job `155184775988` passed all 13 installed-APK scenarios through 14:00:56, both lifecycle tests at 14:09:35 (build successful 14:09:36), and both WebView fixtures at 14:10:20 UTC. [Python CI 50308607119](https://github.com/austugal/lantern/actions/runs/50308607119) passed all three supported Python versions. PR publication correctly stayed skipped.

Source and tests retain the independently reviewed and validated bytes. Completion updates are Markdown only; whitespace and relative links are checked separately. No physical-device testing or new runtime capability is claimed. Main publication remains independently gated.

On 20 December the Contributors REST API returned only austugal (120) at 13:12:18 GMT, while the refreshed live sidebar around 13:14 UTC still displayed austugal and claude. The exact Support evidence is refreshed and unsent.
