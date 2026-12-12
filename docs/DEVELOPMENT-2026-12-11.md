# Gradle dependency-cache candidate — 11 December 2026

Inspected main `8862127a45a5493eada82b296f58aec1bd002a7f`, README, roadmap, work records, open PRs and current CI. No open PR or competing repository ownership was found. The requested private handoff was unavailable at its supplied path; workspace, saved-file and context searches did not recover it. The implementation therefore follows the explicit two-lane CI-only scope in Tiago's request, not an inferred copy of that handoff. No separate current Finish Flutter Repo work record was available.

## Scope

Isolated branch `ci/gradle-cache-20261211`. Mobile specialist owns `.github/workflows/mobile.yml`; coordinator owns documentation/publication; independent release specialist reviews read-only. Add dependency-cache reuse separately to Android APK and emulator jobs. Existing JVM, actual downloaded APK smoke, Android lifecycle, WebView fixtures, Flutter, iOS and release conditions remain required and unchanged. No runtime, transport, permission or desktop source change. No quota bypass or dependency mirror is introduced.

The current [mobile](https://github.com/austugal/lantern/releases/tag/mobile-preview-8862127a45a5) and [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-8862127a45a5) previews are preserved, as is the pinned hardware-test baseline. Current main validation is successful; its previously reported recovery is not this milestone.

## Acceptance gates

Before merge, require both cache lanes to show a cold miss/save and a later warm exact restore with identical dependency inputs and workflow. Both full runs must pass Android APK, unchanged installed-APK smoke, lifecycle and WebView tests, Flutter checks, iOS builds and Python CI. PR publication must remain skipped; main publication remains a separate gate. A cache-hit log alone is not functional acceptance. Missing upstream artifacts, eviction or changed inputs still require downloads; this does not guarantee freedom from HTTP429 failures or offline builds.

Record exact run IDs, head SHA, lane keys/hits and successful gates below. Keep the PR draft until both cold and warm evidence is complete. No local Dart/Flutter bootstrap or blocked analytics path will be retried. No physical-device, production-signing, security-audit, background execution or Android–iPhone interoperability claim is made.

## Primary documentation

- https://docs.github.com/en/actions/reference/workflows-and-actions/dependency-caching
- https://github.com/actions/cache

Only public dependency artifacts belong in the cache. Credentials, project build outputs and test-result artifacts must not be cached. Branch/PR cache isolation remains GitHub's normal boundary; no pull_request_target execution is introduced.


Contributor recheck: REST HTTP200 at 13:43:34 GMT on 11 December lists only austugal (116 contributions). Main shortlog contains 109 austugal and seven Tiago Fitas commits, the same owner. The current public HTML shows a Contributors skeleton; rendered Claude-entry removal is unverified. Exact Support evidence is refreshed and remains unsent.


## Candidate implementation and static verification

[Draft PR #59](https://github.com/austugal/lantern/pull/59), commit `6d8e959997ed1f651c82c55b9ae6fa893023bd18`, adds 34 workflow lines only: cache and summary steps in each Android lane. Cache paths are `~/.gradle/wrapper/dists`, `~/.gradle/caches/modules-2/files-2.1` and `~/.gradle/caches/modules-2/metadata-*`. Keys include cache schema v1, runner OS/architecture, job, Java17/Flutter3.35.7 and dependency-input hashes; no restore-prefix fallback. Cache runs after pub get so the resolved pubspec lock is included. Only successful jobs save caches.

Independent review found no blocker. Parsed YAML after removing these four added steps is exactly equal to main: original commands, jobs, dependencies, triggers, permissions and release conditions are unchanged. Whitespace and 139 relative links passed. Published tree `4a666ccd6aca0210a4783943a2fc6bb4304d7bc1` matches the local checked tree. No local Dart/Flutter command ran.

Primary references also include https://github.com/actions/cache/blob/v4/action.yml and https://docs.gradle.org/current/userguide/dependency_caching.html#sec:copying_dependency_cache . Gradle advises excluding module-root lock/gc files when copying dependency caches; selected child paths exclude them. Wrapper distribution lock markers may still be included; no claim that every lock file is excluded. PR caches are merge-ref scoped: warm PR evidence cannot establish a warm main cache.

Cold run: https://github.com/austugal/lantern/actions/runs/48795202016 . Evidence remains pending until both lanes finish and save; then a documentation-only push can rerun the identical workflow and application to verify warm restore in the same PR scope.


Fresh rendered contributor verification at approximately 13:48 UTC on 11 December confirms Contributors (2): austugal and claude, on the page showing main8862127 and116 commits. This supersedes the earlier raw-HTML limitation: the Claude sidebar entry is still stale, 56 days after correction. The Support evidence now contains both the austugal-only API response and live rendered discrepancy; it remains unsent.


Cold attempt1: Flutter checks (193 tests), Python CI, Android APK/JVM checks and both iOS builds passed. Android lane recorded miss for key `gradle-deps-v1-Linux-X64-android-java17-flutter3.35.7-1d8410657b00ddc9651f224698727fa1d9b61d3b9e6082bc6fc752fa6997ddbd` at13:45:58 UTC and successful save at13:51:43 UTC on11 December (job150018402940). Emulator lane was cold; installed-APK smoke passed but lifecycle/WebView test builds encountered Maven Central HTTP429 for Kotlin2.0.21 artifacts. No successful emulator save or warm acceptance is claimed. Retry only failed jobs once on the unchanged commit; no repository/timeout/test changes or quota workaround.

The bounded failed-job retry was accepted. PR #59 remains draft/unmerged while it runs; cold-emulator save and both warm-lane validations are outstanding. No accepted cache-reliability improvement or new release is claimed yet.


## Completion review — 12 December 2026

Fetched unchanged main `8862127a45a5493eada82b296f58aec1bd002a7f`, README, roadmap, work records, current runs and open PRs. PR #59 is the only open PR. The existing verification-only commit `15592a32826f789ffc9af481ec79a2a72c899797` records the successful retry and triggered the warm full run; preserve that work. Completion uses isolated branch `docs/cache-validation-20261212`; coordinator owns documentation/publication and specialist reviews read-only. No new candidate or overlapping implementation was started.

### Cold and warm evidence

All times below are UTC on 11 December. Both keys use suffix `java17-flutter3.35.7-1d8410657b00ddc9651f224698727fa1d9b61d3b9e6082bc6fc752fa6997ddbd` and prefix `gradle-deps-v1-Linux-X64-`, with lane `android` or `android-emulator` between them.

| Lane | Cold miss / successful save | Warm exact restore |
| --- | --- | --- |
| Android APK | [Cold run attempt1](https://github.com/austugal/lantern/actions/runs/48795202016/attempts/1), job150018402940: miss13:45:58, save13:51:43 | [Warm run](https://github.com/austugal/lantern/actions/runs/48801860947), job150041719272: matching key restored and `exact-hit=true`14:25:03 |
| Android emulator | [Cold run attempt2](https://github.com/austugal/lantern/actions/runs/48795202016/attempts/2), job150026211821: miss13:59:16, save14:13:21 | [Warm run](https://github.com/austugal/lantern/actions/runs/48801860947), job150045441054: matching key restored and `exact-hit=true`14:30:51 |

Cold completion passed every required gate after the documented failed-job-only retry. Warm run `48801860947` passed Android APK/JVM checks, all 13 installed-APK scenarios, both lifecycle tests (finished 14:40:33), both native WebView fixtures (passed 14:41:03), formatter/analyzer and 193 Flutter tests, plus both iOS simulator/unsigned-device builds. [Warm Python CI](https://github.com/austugal/lantern/actions/runs/48801860951) passed on Python 3.10, 3.12 and 3.13. PR publication was correctly skipped.

The warm tested commit is `15592a32826f789ffc9af481ec79a2a72c899797`. Its workflow/application are byte-identical to cold commit `6d8e959997ed1f651c82c55b9ae6fa893023bd18`; intervening changes are Markdown only. Completion changes Markdown only as well. This closes the cold/warm PR acceptance gate, not a guarantee against upstream HTTP 429s. GitHub PR-cache isolation means main may start cold. Main publication must run its own validation. Existing mobile/desktop releases and the pinned hardware baseline are preserved. No runtime, consent, transport or desktop-source changes were introduced.

Independent completion review found no merge blocker. Local whitespace, 140 relative links and parsed-workflow invariants passed; completion changes documentation only. Contributor REST still lists only austugal (116) at13:12:23 GMT on12 December; Support evidence remains unsent.
