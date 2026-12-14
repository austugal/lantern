# Sharing permission lifecycle — 14 December 2026

Inspected main `a419e08931683a579a3368d7a5920b684787cc86`, README, roadmap, work records, open PRs and CI. No open PR or competing repository work was found. Context retrieval found no separate current Finish Flutter Repo ownership record; external ownership cannot be independently guaranteed. The 11 December-only cache candidate is complete and is not reopened.

Main [mobile CI](https://github.com/austugal/lantern/actions/runs/49120932044), [desktop CI](https://github.com/austugal/lantern/actions/runs/49120932054) and [Python CI](https://github.com/austugal/lantern/actions/runs/49120932067) passed. The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-a419e0893168) published on 13 December at 14:43:42 UTC; [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-a419e0893168) at 14:23:37 UTC. Existing releases and pinned hardware baseline `mobile-preview-68b3a3233a49` remain preserved.

## Bounded scope and ownership

Branch `fix/sharing-permission-lifecycle-20261214`. Mobile specialist owns controller and feature tests only; coordinator owns documentation/publication; release specialist reviews read-only. This is a workplace reliability and consent-lifecycle slice. A disposed controller must not request location authorization or start a GPS subscription. Pending permission completion must remain inert after disposal. Current permission failure must remain visible.

No transport, native adapter, workflow, desktop source, background mode or permission expansion is included. Explicit sharing consent, Stop and the 15-minute limit remain. No physical-device, production-signing, security-audit, Android–iPhone or emergency-service claim is made.

## Validation

Hosted Dart formatter/analyzer/tests and full Android/iOS CI are required before merge. Local Dart/Flutter bootstrap is not retried following the prior automatic approval rejection of an analytics connection. Tests exercise controller permission futures, not physical permission prompts. Exact results will be recorded below.

## Contributor check

REST returned HTTP 200 at 13:53:40 GMT on 14 December with only austugal (118 contributions). Main shortlog lists 109 austugal and nine Tiago Fitas commits, the same owner. Rendered sidebar verification is separate; removal is not inferred from the API. Support evidence remains unsent.

The concrete bug is new sharing admission after disposal, because connected/foreground flags remain populated. Disposal already increments the epoch, invalidating pending permission completion; explicit completion checks preserve this protection. Four regression tests cover delayed grant/denial after disposal, rejection of a subsequent start, and normal current grant/denial with GPS cleanup. Expected full suite: 211 tests; execution remains pending. Whitespace passed.

Independent review found no blocker. Main logs confirmed 207 Flutter tests, 13 installed-APK smoke scenarios, two lifecycle tests and two WebView fixtures, with both iOS builds and all desktop/Python gates passing. Live signed-in sidebar at approximately 13:54 UTC still lists austugal and claude; exact Support evidence is refreshed and unsent.

[PR #61](https://github.com/austugal/lantern/pull/61) initially failed the formatter on one added 82-character test line. Formatting is corrected without changing runtime/test semantics; a fresh full CI run is required. No test pass is inferred from this first attempt.


## Completed PR acceptance

Validated source `d13294fbc8637979b785e11f27b269030b0ece8b`, tree `b9d84a3f92fab64bdfc12d4a9f91426eec5c1a5e`, matches the checked local tree. [Mobile CI 49302866349](https://github.com/austugal/lantern/actions/runs/49302866349) passed formatter (44 files, zero changed), analyzer, **211 Flutter tests** at 13:58:55 UTC, Android APK/JVM checks and both iOS builds. Emulator job `151703210374` passed all 13 installed-APK scenarios, both lifecycle tests (finished 14:15:06, build successful 14:15:08), and both WebView fixtures at 14:15:48 UTC. iOS waited for a hosted runner before passing simulator and unsigned-device builds. [Python CI 49302866335](https://github.com/austugal/lantern/actions/runs/49302866335) passed on 3.10, 3.12 and 3.13. PR publication correctly stayed skipped.

This completes the bounded sharing permission lifecycle source/PR milestone. Final evidence changes are Markdown only; application and workflow remain identical to validated source. Main publication remains a separate gate; existing previews and pinned hardware baseline are preserved. No new physical-device or background capability is claimed.
