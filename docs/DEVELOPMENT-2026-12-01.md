# Mobile release recovery — 1 December 2026

Inspected main `5937862df68a62e21a0aabda6eb5a5fa940da359`, README, roadmap, recent work records, releases, open PRs and CI. There were no open PRs. No conflicting ownership appeared in retrieved repository records; this is release recovery for PR #51, not new adapter work. Work is isolated on `docs/release-recovery-20261201`.

## Failure and action

[Main mobile run 46428834285](https://github.com/austugal/lantern/actions/runs/46428834285) failed at Android job `141882809414`, before APK compilation. At 13:30:33 and 13:30:53 UTC on 30 November, Maven Central returned HTTP 429 Too Many Requests for Kotlin 2.0.21 artifacts requested by the Flutter Gradle loader. Flutter's own retry also failed. This is download-rate-limit evidence, not an app compilation or test assertion failure.

Both iOS builds and Flutter checks passed. [Python CI](https://github.com/austugal/lantern/actions/runs/46428834179) passed. [Desktop CI](https://github.com/austugal/lantern/actions/runs/46428834151) passed and published [desktop-preview-f76a94d7d7ed](https://github.com/austugal/lantern/releases/tag/desktop-preview-f76a94d7d7ed) on 30 November at 13:35:33 UTC. The main emulator and mobile publication jobs were skipped because Android failed.

Requested a failed-jobs-only retry on 1 December for the unchanged runtime commit `f76a94d7d7edfc7b241a01fbf0244ffce9e8742d`. No dependency changes, alternative repositories, weaker assertions or bypassed gates are justified by this transient failure. The downstream emulator and publication gates must pass before a new mobile release is claimed. At the initial review, recovery was pending. The 2 December verification below confirms completion.

The previously validated [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-441b27b8636b) and pinned physical-test baseline remain available. Full PR validation remains recorded separately; it does not substitute for main publication. No physical-device, Android/iPhone interoperability, background delivery, production signing or security-audit result is claimed.

## Verification and attribution

This change contains documentation only. Relative links and whitespace are checked before publication; runtime, workflows and tests remain identical to main. A separate read-only specialist reviews the recovery scope and retained gates.

Contributor API HTTP 200 at 13:13:32 GMT on 1 December lists only austugal with 109 contributions. Local main shortlog agrees. The public page at 13:13:39 GMT returned a Contributors loading skeleton, so current sidebar removal cannot be established. The last confirmed stale-sidebar observation remains 29 November. The [Support evidence packet](CONTRIBUTOR-SUPPORT-EVIDENCE-2026-10-29.md) is updated and remains unsent.

## Completion verified — 2 December 2026

[Attempt 3](https://github.com/austugal/lantern/actions/runs/46428834285/attempts/3) passed all five jobs: Flutter checks, Android build/JVM fixtures, installed-APK emulator validation, iOS simulator/unsigned-device builds and publication. Attempt 2 had a cancelled emulator job; no pass is inferred from that attempt. The runtime commit remains `f76a94d7d7edfc7b241a01fbf0244ffce9e8742d`.

The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-f76a94d7d7ed) published on **1 December 2026 at 20:09:33 UTC**, with Android APK, iOS simulator ZIP, unsigned iOS device ZIP, checksums and licence files. GitHub reports APK SHA-256 `69538d033bb962226fc6f700e7d32fc1c9d7d1e8865c95e7d9a3c70bdffe9b26`. This is release metadata, not a local download/hash or installation observation. Main Python and desktop workflows also passed. The pinned physical-test baseline remains unchanged.

This completes the existing release-recovery milestone through PR #53; no parallel adapter work was started. Main, README, roadmap, work records, open PRs and CI were inspected: PR #53 was the sole open PR, and no competing work appeared in retrieved repository records. A read-only release specialist independently confirmed the five required successful jobs and preserved publication gates. Documentation changes are isolated on the existing PR branch; runtime, tests, dependencies and workflows are unchanged.

Remaining gates include structured physical-phone testing, full same-peer attempt isolation, Android–iPhone transport integration, background-session implementation and production signing. No physical testing, background delivery or security audit is claimed.
