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
