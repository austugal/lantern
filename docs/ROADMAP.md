# Roadmap and ideas

## Desktop core and simulator foundations

These entries describe the original Python core. They do not establish mobile hardware capabilities or measured radio range.

0.1: identity, cards, safety numbers, grants, ledger, signed encrypted envelopes, two-sided
enforcement, coarsening, audit log, radio simulator, CLI demo, CI.

0.2:
- Opt-in mesh relaying with TTL and loop suppression in the radio simulator
- Per-frame ephemeral keys (partial forward secrecy; no double ratchet)
- SOS guardians: pre-consented emergency scope, reported position, only to people you named
- Safe walk: dead-man timer that raises the SOS if you do not check in
- Drift alerts that account for fix imprecision (no false alarms from coarse positions)
- Offline navigation with no maps: bearing and distance to a peer, breadcrumb backtrack,
  named waypoints, dead reckoning when GPS drops
- Disappearing messages
- Encrypted vault for identity, peers and consent state, with wipe
- Radio profiles and a hop calculator

## 0.3 desktop preview

- Real UDP transport between explicitly paired LAN endpoints.
- Local browser interface, signed invitations and safety-number confirmation.
- Encrypted app receipts for messages, alerts and revocations.
- Persistent revocation retry queue while the peer remains paired.
- Foreground location sharing, fresh-fix checks and expiry cleanup.
- Encrypted profile, source launchers and desktop packaging workflow.

BLE and LoRa ranges are not validated by this project. The mesh range test is a
simulation only; desktop UDP does not provide hardware mesh discovery or routing.

## Mobile delivery priorities

Lantern is still a developer preview. A successful release is a milestone, not completion of the product.

The mobile media/maps milestone adds photo and voice attachments, emoji entry, optional generic notifications, torch/SOS, online maps, saved basic offline areas and explicit Find me help messages. Validation evidence belongs in [mobile verification](../mobile/docs/VERIFICATION.md); real-device gates remain separate.

1. **Physical-device reliability:** run the documented two-phone permission, lifecycle, attachment, map, torch and range checks. Record models, OS versions and observed results.
2. **Android–iPhone communication:** resolve the documented Nearby Swift dependency and locking gates, then implement and build the shared adapter before physical mixed-phone acceptance testing. Preserve the working release until every gate passes.
3. **Background behaviour:** implement the completed Android foreground-session contract with explicit opt-in and visible Stop controls, then pass emulator and physical two-Android-phone gates. Treat iOS suspension separately; do not advertise continuous offline background delivery without evidence. Online push would require a separate service and connectivity.
4. **Workplace reliability:** request cancellation or handover, group/channel design, delivery-failure recovery and battery testing. A receipt is not task acceptance or independently verified completion.
5. **Release readiness:** stable signing, reproducible dependency locking, Apple provisioning, store/privacy declarations, accessibility checks and independent security review.
6. **Optional assistant:** keep bundled offline guidance; evaluate local or online AI separately with explicit data boundaries, costs and controls. No AI model or telephone service is currently active.

Development coordination: inspect current PRs and CI before starting a milestone; assign separate file ownership to collaborating agents. Never duplicate an active workstream. Publish only the exact validated source, update the evidence and keep capability limits visible. Scheduled continuation advances a bounded milestone per run; it does not imply uninterrupted background execution.

### 26 October 2026: bounded text retry

Released and validated: 10-second submission and 30-second receipt deadlines, explicit same-session ordinary-text retry with three submissions total, stable IDs, a bounded accepted-text ledger and late-callback guards. Disappearing messages and media remain outside retry. No automatic reconnection, new transport, background operation or human job acceptance was added. See [verification](../mobile/docs/VERIFICATION.md) and [development record](DEVELOPMENT-2026-10-26.md). Physical reliability and mixed Android/iPhone communication remain open priorities.

### 27 October 2026: bounded work-request acknowledgement

Released and validated: a sender can mark an ordinary, non-expiring text as requiring a response. The connected recipient can accept or decline once; the linked response uses the existing bounded text delivery, receipt and retry path. Unknown, late and conflicting responses are rejected without a false receipt. This is current-session acknowledgement only, not job completion, assignment, escalation or dispatch. Native transports, permissions and background behaviour remain unchanged. See [mobile verification](../mobile/docs/VERIFICATION.md) and [development record](DEVELOPMENT-2026-10-27.md).

### 28 October 2026: explicit foreground reconnection recovery

Validated source now distinguishes background interruption, unexpected native shutdown and peer connection loss. A visible notice says that nothing was queued, routes the user to Nearby and requires an explicit restart when discovery stopped. The user must choose and confirm a peer again; messages, requests, location sharing, guardian state and check-ins remain cleared. Delayed failures from an earlier native request or consent action cannot alter a newer session. This adds no automatic reconnect, persistence, transport change or background execution. See [mobile verification](../mobile/docs/VERIFICATION.md) and [development record](DEVELOPMENT-2026-10-28.md).

### Field instruments: compass and offline calculations

Released and validated: an explicit local magnetic compass, arithmetic calculator, length/area/volume conversions and rectangle/box calculations from entered dimensions. Existing GPS position and true-north point bearings remain separate and opt-in. Sensor accuracy, real-device orientation and interference testing remain pending; no camera ranging or calibrated screen ruler is claimed. Build and test status is recorded in [mobile verification](../mobile/docs/VERIFICATION.md).

### 29 October 2026: PR formatting gate

The release-readiness milestone adds `ruff format --check .` to PR CI before typing and tests, so the Python formatting failure previously found only during desktop packaging is checked before merge. Application source, transports, permissions and background behaviour are unchanged. The validated field-instruments release is preserved. See [development record](DEVELOPMENT-2026-10-29.md).

### 30 October 2026: bounded attachment delivery status

Merged through [PR #17](https://github.com/austugal/lantern/pull/17), this milestone extends workplace delivery-failure handling to photos and voice notes: a 30-second app-receipt deadline after complete submission, visible uncertainty, late-receipt recovery, old-session callback guards and a four-call unresolved-native budget retained across reconnects. No attachment retry, protocol/transport change, new permission or background capability is added. PR formatting, analysis, 147 Flutter tests, Android/iOS builds, 11 APK navigation checks, both native fixtures and desktop CI passed. Main repeated all gates and published [mobile-preview-b810cdf371a5](https://github.com/austugal/lantern/releases/tag/mobile-preview-b810cdf371a5) on 30 October; the previous release remains available. See [development record](DEVELOPMENT-2026-10-30.md) and [verification](../mobile/docs/VERIFICATION.md).

### 31 October 2026: cross-platform SDK feasibility evaluation

Completed a source-backed comparison of Nearby Swift against the current Android/iPhone adapters, with an [SDK evaluation](../mobile/docs/NEARBY-SWIFT-EVALUATION-2026-10-31.md) and [method/consent mapping and physical acceptance matrix](../mobile/docs/NEARBY-ADAPTER-CONTRACT.md). Upstream radio-medium documentation disagrees and transitive dependency locking remains a gate. This completes the evaluation slice of priority 2, not Android–iPhone implementation or hardware validation. The 30 October release remains unchanged. Physical same-platform baseline testing remains the first hardware priority.

### 1 November 2026: physical baseline evidence tooling

An offline [record validator](DEVICE-EVIDENCE.md) prepares and checks a bounded two-Android-phone communication/lifecycle baseline. It distinguishes incomplete, failed and malformed records, compares artifact fields with supplied expected values and labels success as human-reported, not independently verified. This is preparation for priority 1, not completed physical testing or a release approval. No mobile transport, permission or app behavior changes. The current mobile preview is preserved. Validation results are recorded in [the development record](DEVELOPMENT-2026-11-01.md).

## Longer-term ideas

1. Consent receipts. A signed log, readable by you, of every grant given, used and revoked,
   so you can see exactly who saw where you were, and when.
2. Proximity-gated reveal. Positions are only revealed once both people are within a set
   distance, so a rendezvous works without either side exposing a trail beforehand.
3. Duress passphrase. A second passphrase opens a decoy vault and silently triggers the SOS.
4. Store-and-forward carry. Devices hold frames for absent peers and hand them over on
   contact (spray-and-wait), so messages cross gaps with no live path.
5. Battery-aware relaying. A relay budget that stops forwarding below a charge level, and
   prefers plugged-in devices.
6. Push-to-talk voice bursts, signed per sender.
7. External LoRa radio support: the MeshCore companion preview adds short channel text via BLE. Physical radio testing, direct-message support and broader integration remain open; no hop range is claimed.
8. Full ratchet for forward secrecy on both sides.
9. Reliable message retransmission and reconnect negotiation.
10. QR invitation exchange (text invitations and safety-number screen are implemented).
11. External security review before a production release.

### 1 November 2026: MeshCore companion and ownership changes

Released through [PR #22](https://github.com/austugal/lantern/pull/22): optional MeshCore BLE companion channel text and explicit inbox reads, plus proprietary terms for new original work and preserved legacy/third-party licences. 165 Flutter tests, Android/iOS builds, 13 installed-APK checks, both native fixtures and all desktop gates passed. [Setup and hardware gates](../mobile/docs/MESHCORE.md) and [release evidence](DEVELOPMENT-MESHCORE-2026-11-01.md) distinguish software validation from physical-radio testing, which remains unexecuted.

### 2 November 2026: Android APK startup reliability

[PR #24](https://github.com/austugal/lantern/pull/24) removes the test-helper data-clear/launch race behind the earlier failure email. A fresh install and exact package check replace data clearing; all 13 APK navigation gates and genuine-failure checks remain. Eight regression cases bring Python coverage to 126 tests, with the existing 165 Flutter tests and native/desktop checks passing. This is test infrastructure, with no phone application, permission or radio change. See [the development record](DEVELOPMENT-2026-11-02.md).

### 3 November 2026: bounded work-request completion status

Released through [PR #26](https://github.com/austugal/lantern/pull/26): a current foreground request can move from Accept/Decline to one final Completed/Unable status after a delivered acceptance. Every linked status uses the existing receipt, explicit retry and resource limits; invalid or out-of-order transitions receive no false acknowledgement. Statuses remain human-reported taps, clear with the session and do not prove task completion or supervisor approval. The full Flutter, Android, iOS, installed-APK, native-fixture and desktop gates passed, and matching [mobile](https://github.com/austugal/lantern/releases/tag/mobile-preview-ae0b65b85f6f) and [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-ae0b65b85f6f) previews were published. No persistence, transport, permission, group, signing or background capability was added. See [the development record](DEVELOPMENT-WORK-STATUS-2026-11-03.md).

### 3 November 2026: Android foreground-session design gate

The [Android foreground-session contract](../mobile/docs/ANDROID-FOREGROUND-SESSION-CONTRACT-2026-11-03.md) defines the smallest safe implementation slice before native work begins: explicit opt-in after one-peer verification, a private persistent notification and two Stop controls, `connectedDevice` service ownership, a 30-minute maximum, volatile buffering capped at 32 payloads and 256 KiB, and no application receipt before Dart validation. Location, media, check-ins, compass and torch still stop on background; iPhone remains foreground-only. This completes the design gate only. No service, permission, transport, runtime behaviour or background-delivery claim was added, and physical-device testing remains pending.

### 4 November 2026: downloaded APK integrity for physical-test records

The [offline baseline validator](DEVICE-EVIDENCE.md) can now hash a supplied downloaded APK before accepting a record. Chunked reads, a 512 MiB limit and mismatch rejection bind the local artifact to the independently supplied expected digest. This advances preparation for the physical reliability priority; it does not establish installation, signing, security or physical test results. Mobile transports and platform lifecycle behaviour are unchanged.

### 5 November 2026: Android session inbox

Implemented the [foreground-session contract's](../mobile/docs/ANDROID-FOREGROUND-SESSION-CONTRACT-2026-11-03.md) volatile inbox as a standalone Android component. It accepts bytes for one endpoint and one session generation, with limits of 32 payloads and 256 KiB total. A mismatch or overflow closes the inbox and drops its queued data. The operation does not issue a receipt. Service ownership, explicit opt-in, notification and Stop controls, lifecycle integration and two-phone validation are still pending. Neither mobile transport changed.

### 6 November 2026: Android inbox lifetime

The inbox now checks a fixed 30-minute lifetime before accepting or returning bytes, and when its owner checks whether it is closed. Traffic does not renew it. The Android clock counts time asleep. Expiry clears queued packets at the next access; an idle inbox does not wake the phone or stop a service. A service owner must still enforce expiry while idle, disconnect the peer and remove the notification. See the [verification record](../mobile/docs/VERIFICATION.md). The current phone app remains foreground-only.

### 7 November 2026: validated expiry and physical-baseline handoff

PR #31 completed the inbox expiry component after Android, iOS, Flutter and Python validation. Download links and the physical-baseline instructions now pin the fully published 6 November inbox-capacity build and its checked APK digest. That baseline predates expiry; it remains deliberately stable for hardware testing. This is a software-validation milestone, not a physical baseline pass. Service ownership and idle timeout enforcement remain required before background sessions. See [verification](../mobile/docs/VERIFICATION.md).

### 8 November 2026: strict Android packet decoding

Android now rejects malformed UTF-8 before forwarding a bounded nearby byte packet to Flutter, matching the existing iPhone rejection policy. Valid Unicode, including intentionally encoded replacement characters, remains intact. The existing 8 KiB boundary and verified-peer/generation checks remain. This advances input-validation consistency; it does not unify the native transports or prove mixed-phone communication.

### 9 November 2026: Android stale-callback isolation

Old connection-initiation and connection-result callbacks now have no endpoint actions or state changes after session generation changes. Current-session pending-peer, single-peer and running-state checks remain. This advances reconnection reliability without automatic reconnect, background delivery or a transport migration. Physical callback ordering and reuse require device testing.

### 10 November 2026: restore the main mobile release gate

The failed main WebView fixture build was traced to Maven Central HTTP 403 responses while resolving unchanged Kotlin dependencies. The unchanged-source retry passed emulator and iOS validation and published the mobile preview without weakening validation or changing transport dependencies. PR #35 remains a separate validated candidate. See [the failure and recovery record](DEVELOPMENT-2026-11-10.md); physical validation remains separate.

### 11 November 2026: complete callback-isolation validation

PR #35's Android callback fix passed Android/iOS, Flutter, native fixtures and Python validation. Documentation conflicts with the release recovery were resolved without changing the validated application code. Main publication remains a separate gate. See [the integration record](DEVELOPMENT-2026-11-11.md).

### 12 November 2026: Android pending-invitation ownership

A delayed outbound request failure now clears only the exact invitation that issued it, including its invitation token, session generation and endpoint. This closes a same-session retry race left outside the previous discovery-generation guard. The existing 30-second invitation timeout uses the same ownership predicate. Local regression checks passed; native PR builds remain a separate gate. See [development evidence](DEVELOPMENT-2026-11-12.md). No automatic reconnect or background operation is added.

Follow-up: distinguish late same-peer connection-result/disconnect callbacks across cancelled attempts within one discovery session. Request-failure ownership does not solve every SDK lifecycle ordering.

### 13 November 2026: iOS dependency compatibility repair

PR #37 passed Android/emulator, Flutter and Python but failed iOS with unknown `RawSpan` in SwiftProtobuf. Pin the transitive runtime to 1.39.0 for the existing compiler and preserve resolved dependency/toolchain evidence in CI. This release-readiness repair takes priority over new lifecycle work. Both iOS builds remain required before merge; no release gate is bypassed. See [repair evidence](DEVELOPMENT-2026-11-13.md).

### 14 November 2026: complete invitation and iOS recovery validation

[PR #37](https://github.com/austugal/lantern/pull/37) passed Android APK/emulator, Flutter, JVM, both iOS builds and Python CI and merged as `97b11baacd4d7611a3ef707a18b029a053286695`. This completes the pending-invitation ownership and iOS compatibility repair milestone. Main release publication remains a separate gate; the prior working preview stays available. Same-peer lifecycle callback ordering and physical validation remain open. See [integration evidence](DEVELOPMENT-2026-11-14.md).

### 15 November 2026: native disconnect ownership

Android now forwards a disconnect only for its current pending or connected endpoint while the discovery session is running. Unrelated endpoints, duplicate callbacks after cleanup and stopped-session callbacks are ignored before native mutation or Flutter emission. This aligns native admission with Flutter's existing peer check. It does not resolve ambiguity between two attempts reusing the same endpoint in one session; that follow-up remains open. See [development evidence](DEVELOPMENT-2026-11-15.md).

### 16 November 2026: complete disconnect-ownership validation

[PR #39](https://github.com/austugal/lantern/pull/39) passed Android APK/emulator, both iOS builds, Flutter, JVM and Python checks and merged as `621b32a185d964dca31c6ac2371e4e29c17087e7`. Current-peer disconnects still clear state; unrelated, duplicate-after-cleanup and stopped-session callbacks are filtered natively. Same-peer attempt ambiguity remains a separate open item. Main publication is a separate gate. See [integration evidence](DEVELOPMENT-2026-11-16.md).

### 17 November 2026: same-peer attempt-isolation design gate

Completed the [Android attempt-isolation contract](../mobile/docs/ANDROID-ATTEMPT-ISOLATION-2026-11-17.md): one admitted attempt per discovery generation, explicit restart after owned termination, bounded rejected-endpoint handling, native-to-Flutter generation fencing and a concrete regression/physical acceptance matrix. Primary SDK documentation and independent source review explain why a mutable invitation token alone cannot identify delayed lifecycle events. This is a design milestone only; runtime implementation and same-peer validation remain open.


### 18 November 2026: preserve established Android connection on duplicate result

Implemented the contract’s bounded duplicate-result rule: a current, running connection ignores another success or failure result for its connected endpoint before any endpoint-wide disconnect, mutation or event. Current pending results still progress and unrelated results retain their rejection path. This does not implement discovery retirement, event-generation fencing or same-peer retry disambiguation. See [development evidence](DEVELOPMENT-2026-11-18.md); Android/iOS PR validation remains a separate gate from local regression checks.


### 19 November 2026: complete duplicate-result validation

[PR #42](https://github.com/austugal/lantern/pull/42) passed [mobile CI attempt 2](https://github.com/austugal/lantern/actions/runs/44311137106/attempts/2), including both iOS builds after a hosted macOS capacity cancellation. Android APK/emulator, 168 Flutter tests, 87 JVM callback checks and [Python CI](https://github.com/austugal/lantern/actions/runs/44311137167) passed. It merged as `8be0e3ec3bea4fb3b670ac2c4b9e05aa3e0a52ab`. Main release publication remains a separate gate; the prior working release and pinned physical baseline are preserved. The broader same-peer retirement/fencing contract remains open. See [recovery evidence](DEVELOPMENT-2026-11-19.md).


### 20 November 2026: preserve established owner on repeated initiation

Source now ignores initiation callbacks for the current running connected Android endpoint, before endpoint rejection, pending/name mutation, timer renewal or consent emission. Pending initiation and different-registration collisions still require the coordinated attempt-isolation implementation. The 19 November mobile and desktop previews passed release validation and remain available. See [development evidence](DEVELOPMENT-2026-11-20.md) for tests and separate PR build gates.


### 21 November 2026: complete established-peer initiation validation

[PR #44](https://github.com/austugal/lantern/pull/44) passed [mobile CI](https://github.com/austugal/lantern/actions/runs/44743330055), including Android APK/emulator, both iOS builds, 168 Flutter tests and 110 JVM callback checks, plus [Python CI](https://github.com/austugal/lantern/actions/runs/44743329849). It merged on 21 November as `008645ebcb65aa29dd86349045450234b2a033d7`, with tree `01673487e41531f51baa71b0d9b5f058af046d22` identical to validated head `0d7f5a03cf444901265ca0333ecf8bb029a205e8`. Main release publication and physical validation remain separate. Full same-peer attempt isolation remains open. See [integration evidence](DEVELOPMENT-2026-11-21.md).


### 22 November 2026: transfer-error ownership

Android transfer-failure notices now require the current running discovery generation and connected endpoint, matching data admission. This prevents unrelated or cleared-peer errors from overwriting the visible session error. Current-peer failures and existing send/receipt deadlines remain. Same-peer attempt identity, queued-event fencing and payload-to-message correlation remain open. See [development evidence](DEVELOPMENT-2026-11-22.md); native PR validation is separate from local synthetic checks.


### 23 November 2026: complete transfer-error ownership validation

[PR #46](https://github.com/austugal/lantern/pull/46) passed [mobile CI](https://github.com/austugal/lantern/actions/runs/45026204865), including Android APK/emulator, both iOS builds, 168 Flutter tests and 124 JVM callback checks, plus [Python CI](https://github.com/austugal/lantern/actions/runs/45026204867). It merged on 23 November as `60efb9a279a0984b85281d52f57a990c7fa34c36`, with tree `a5b8adf2434bbf4e169fa12cec7c4793c6d8bfdb` identical to validated head `b805b01d35a6d5e6a1745dd6b9f206dc97f83ae6`. Main publication and physical validation remain separate. Same-peer attempt identity and queued-event fencing remain open. See [integration evidence](DEVELOPMENT-2026-11-23.md).


### 24 November 2026: main release validation recovery

The main mobile and desktop workflows were blocked when their macOS jobs could not acquire GitHub-hosted runners. Retrying only those jobs on the unchanged validated merge restores the existing release gates without a source workaround or weaker checks. Both retries and publication passed on 24 November, producing validated [mobile](https://github.com/austugal/lantern/releases/tag/mobile-preview-60efb9a279a0) and [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-60efb9a279a0) previews. The iOS simulator and unsigned device builds both passed. The previous working releases and pinned physical-test baseline remain preserved. See [failure and recovery evidence](DEVELOPMENT-2026-11-24.md). Broader attempt isolation and physical-device reliability remain open.


### 25 November 2026: bounded rejected-peer policy component

Implemented the attempt-isolation design's standalone rejected-endpoint ledger: at most 100 identifiers, no eviction, permanent closure at capacity, and bounded identifier storage. A new instance belongs to a new discovery generation. JVM regression coverage is part of Android CI. The phone adapter does not use this component yet; coordinated admission, generation retirement, Flutter event fencing and explicit restart UX remain required. See [development evidence](DEVELOPMENT-2026-11-25.md).


### 26 November 2026: complete rejected-ledger validation

[PR #49](https://github.com/austugal/lantern/pull/49) passed [mobile CI](https://github.com/austugal/lantern/actions/runs/45621012507), including Android APK/emulator, both iOS builds, 168 Flutter tests, 77 rejected-ledger assertions and 124 callback checks, plus [Python CI](https://github.com/austugal/lantern/actions/runs/45621012467). It merged on 26 November as `441b27b8636b99566b201c871ebe0bd146f55203`, with tree `d322149a6d0c30ebcf94cff4be520c8035259671` identical to validated head `bb91ecf2962d99590af570338f045d231147fc8c`. Main publication remains separate. The ledger is not used by the phone adapter; full attempt isolation remains open. See [integration evidence](DEVELOPMENT-2026-11-26.md).


### 27 November 2026: native foreground discovery admission

Add a native visible-activity check before discovery-start side effects, both at the method-channel entry and final SDK start boundary. This closes an admission gap for a call delivered after `onStop`; it does not add background execution. A real-activity instrumentation regression is added to the emulator gate. Native build/test validation remains required. See [development evidence](DEVELOPMENT-2026-11-27.md).


### 28 November 2026: repair lifecycle instrumentation build

PR #51 passed Android APK, iOS, Flutter and existing emulator fixtures, but its new lifecycle test APK could not resolve conflicting AndroidX runner versions. Repair the debug/test dependency alignment without weakening assertions or altering transport behavior. Keep the PR unmerged until the new lifecycle gate passes. See [repair evidence](DEVELOPMENT-2026-11-28.md).


### 29 November 2026: scope native lifecycle validation to the app

The AndroidX alignment resolved the test build and both app lifecycle tests passed. The root Gradle task then unintentionally built vendor-plugin instrumentation APKs and failed a file_picker minSdk conflict. Run `:app:connectedDebugAndroidTest` to retain all Lantern app tests and their build dependencies without invoking vendor test suites. Existing smoke/Flutter gates remain required. See [validation repair evidence](DEVELOPMENT-2026-11-29.md).


### 30 November 2026: complete native foreground-admission validation

PR #51 passed Android APK/emulator, both lifecycle tests, both iOS builds, Flutter checks and Python CI, then merged as `f76a94d7d7edfc7b241a01fbf0244ffce9e8742d` with the exact validated tree. Main release publication remains separate. This completes native stopped-activity discovery admission; broader attempt isolation and physical validation remain open. See [integration evidence](DEVELOPMENT-2026-11-30.md).


### 1 December 2026: recover main mobile publication

Main Android validation failed before compilation when Maven Central returned HTTP 429 for Kotlin dependencies. iOS, Flutter, Python and desktop release validation passed. Retry only failed jobs on the unchanged validated runtime; emulator and publication remain required. Recovery completed: attempt 3 passed every mobile gate and published on 1 December at 20:09:33 UTC, verified on 2 December. The release-readiness milestone is closed; full same-peer isolation and physical testing remain open. See [diagnosis and completion evidence](DEVELOPMENT-2026-12-01.md).

### 3 December 2026: guardian consent across reconnection

Guard failed guardian-response submission by the captured connection epoch and peer, so an old failure cannot revoke consent or overwrite errors in a later connection. Current-session failure still revokes the unconfirmed role. This is a bounded workplace/session reliability fix; native transport and broader same-peer callback isolation remain unchanged. See [development evidence](DEVELOPMENT-2026-12-03.md). On 4 December, full PR validation was verified: Android APK/emulator, both iOS builds, 174 Flutter tests and Python CI passed. This completes the guardian-response isolation validation milestone. Main publication and physical tests remain separate gates.

### 5 December 2026: location-send failure ownership

The 4 December guardian-isolation mobile and desktop releases passed publication. The next bounded reliability change guards a failed location-send completion by the sharing epoch and connected peer, so an earlier failure cannot cancel a later explicit sharing session or send it a stop notice. Current-session failure still stops sharing. On 6 December, full PR validation was verified: 178 Flutter tests, Android APK/emulator, both iOS builds and Python CI passed. This completes the bounded location-send ownership source/PR milestone. Main publication and physical tests remain separate. See [development evidence](DEVELOPMENT-2026-12-05.md).

### 7 December 2026: navigation permission lifecycle

The location-send ownership mobile and desktop releases passed publication on 6 December. The next bounded change prevents stale navigation permission failures from overwriting a newer attempt's state and prevents new authorisation after controller disposal. Current permission denial remains visible. No transport or background capability is added. See [development evidence](DEVELOPMENT-2026-12-07.md); native PR validation and physical tests remain separate gates.


### 8 December 2026: complete navigation-permission validation

[PR #56](https://github.com/austugal/lantern/pull/56) passed [mobile CI](https://github.com/austugal/lantern/actions/runs/47830858302): 183 Flutter tests, Android APK/emulator, both native lifecycle tests and both iOS builds, plus [Python CI](https://github.com/austugal/lantern/actions/runs/47830858435). This completes the bounded navigation permission ownership source/PR milestone. Main's independently validated README animation and release branding are preserved; runtime/test files remain identical to the validated PR source. Main publication and physical testing remain separate gates. See [completion evidence](DEVELOPMENT-2026-12-07.md).


### 9 December 2026: navigation stream terminal ownership

The navigation-permission fix passed main validation and published on 8 December. The next bounded reliability slice fences navigation stream error/done callbacks by foreground state and navigation epoch, preventing an old terminal callback from stopping a later explicit attempt. Normal current-stream error/closure must still stop navigation and release its GPS subscription. Synthetic stale-callback regression coverage is distinct from physical/platform evidence. No transport or background change is included; full PR validation remains required. See [development evidence](DEVELOPMENT-2026-12-09.md).


### 10 December 2026: complete navigation stream validation

[PR #58](https://github.com/austugal/lantern/pull/58) passed [mobile CI](https://github.com/austugal/lantern/actions/runs/48318346755) and [Python CI](https://github.com/austugal/lantern/actions/runs/48318346659): 193 Flutter tests, Android APK, 13 installed-APK scenarios, two lifecycle tests, two native Flutter fixtures, and iOS simulator/unsigned-device builds. This completes the bounded navigation terminal-callback ownership source/PR milestone. Main publication and physical validation remain separate. No transport, consent, background or desktop changes are included. See [completion evidence](DEVELOPMENT-2026-12-09.md).


### 11 December 2026: Android CI dependency-cache candidate

Release-readiness slice: separate Gradle dependency-cache lanes for Android APK and emulator jobs, preserving every existing native, Flutter, iOS and release gate. Cold miss/save and warm exact-restore runs are required before merge. This is build reliability work only; it adds no mobile capability or quota workaround. See [acceptance evidence](DEVELOPMENT-2026-12-11.md).


### 12 December 2026: complete two-lane cache acceptance

[PR #59](https://github.com/austugal/lantern/pull/59) has verified cold miss/save and warm exact restore in both APK and emulator lanes. The [warm run](https://github.com/austugal/lantern/actions/runs/48801860947) passed all existing APK smoke, lifecycle, WebView, Flutter and iOS gates; Python CI passed. Application and workflow are identical across cold/warm runs. Main publication remains separate, and a cold main cache can still require upstream downloads. See [exact acceptance evidence](DEVELOPMENT-2026-12-11.md).


### 13 December 2026: location-sharing stream ownership

The cache milestone passed main mobile/desktop publication on 12 December. The next bounded workplace-reliability slice checks ownership before sharing-stream error/closure changes state or stops sharing. The existing 15-minute limit, explicit consent and foreground-only session contract remain. Synthetic stale callback coverage and real current-stream controls are distinct from physical/platform evidence. PR #60 passed 207 Flutter tests, Android APK/emulator/lifecycle/WebView, both iOS builds and Python CI, with one failed-job retry after hosted runner shutdown. This completes the bounded source/PR milestone; main publication and physical validation remain separate. No transport or desktop-source change is included. See [development evidence](DEVELOPMENT-2026-12-13.md).


### 14 December 2026: sharing permission lifecycle

PR #60 passed main publication on 13 December. The next bounded workplace-reliability slice prevents sharing authorization or GPS startup after controller disposal, preserving current permission failure reporting and explicit consent. PR #61 passed 211 Flutter tests, Android APK/emulator/lifecycle/WebView, both iOS builds and Python CI. The bounded source/PR milestone is complete; main publication remains separate. No transport or desktop-source change. See [development evidence](DEVELOPMENT-2026-12-14.md).


### 15 December 2026: guardian disposal admission

PR #61 passed main publication on 14 December. The next bounded workplace-reliability slice rejects guardian/check-in action admission after disposal, preserving explicit consent, foreground-only operation and bounded timers. PR #62 passed 219 Flutter tests, Android APK/emulator/lifecycle/WebView, both iOS builds and Python CI. The bounded source/PR milestone is complete; main publication remains separate. See [development evidence](DEVELOPMENT-2026-12-15.md).


### 18 December 2026: guardian request completion ownership

PR #62 passed main mobile, desktop and Python validation and published previews on 15 December. This next bounded workplace-reliability slice prevents a late native guardian-request failure from cancelling a newer request or overwriting an accepted/declined response. Keep explicit peer consent, the existing 35-second request deadline and foreground-only operation. No wire protocol or transport changes are included; late peer responses are not newly correlated to request IDs. Verified on 20 December: PR #63 passed 227 Flutter tests, Android APK/emulator/lifecycle/WebView, both iOS builds and Python CI. This completes the bounded source/PR milestone; main publication remains separate. See [development evidence](DEVELOPMENT-2026-12-18.md).


### 21 December 2026: work-request cancellation design

Completed the [proposed cancellation contract](WORK-REQUEST-CANCELLATION-CONTRACT.md), a bounded design slice of workplace reliability. It defines explicit cancellation intent, separate human response, uncertain delivery, conflicting status handling, compatibility gates and acceptance tests. It adds no executable feature; protocol/controller/UI implementation and device validation remain required. PR #63 passed main validation and published mobile/desktop previews on 20 December. See [development evidence](DEVELOPMENT-2026-12-21.md).


### 22 December 2026: cancellation design validation complete

[PR #64](https://github.com/austugal/lantern/pull/64) passed mobile and Python CI: 227 Flutter tests, 13 installed-APK smoke scenarios, two lifecycle tests, two WebView fixtures and both iOS builds. Independent review found no design merge blocker. This completes the bounded design/PR validation slice; withdrawal is still unimplemented. Capability negotiation design/review must precede protocol/controller/UI implementation and its acceptance matrix. Main publication remains separate. See [exact evidence](DEVELOPMENT-2026-12-21.md#22-december--pr-validation-closeout).


### 23 December 2026: withdrawal capability-exchange design

PR #64 passed main mobile, desktop and Python validation and published previews on 22 December. The next bounded workplace-reliability slice specifies the [capability-exchange proposal](WORK-REQUEST-CAPABILITY-CONTRACT.md): exact schema, connection ownership, deadlines, resource admission and older-peer fallback. This is design only; no withdrawal or negotiation behavior is shipped. Parser, shared send-budget, controller and UI implementation and acceptance tests remain separate gates; existing native filters remain in place. See [development evidence](DEVELOPMENT-2026-12-23.md).


### 26 December 2026: capability design validation recovery

PR #65 remains the active bounded milestone. Android APK/smoke/lifecycle/WebView, 227 Flutter tests and Python CI passed; the cancelled iOS job is being retried alone on unchanged source. Keep the PR draft until both iOS builds pass. No runtime work or transport changes are included. See [recovery evidence](DEVELOPMENT-2026-12-23.md#26-december--validation-recovery).


### 27 December 2026: capability design blocked on hosted iOS runner

PR #65 remains the active milestone. GitHub annotations identify hosted-runner allocation failure before any iOS build step in attempt 2. One targeted retry is queued as attempt 3 on unchanged source. Keep all existing gates and the PR draft until both iOS builds pass; no competing runtime milestone is started. See [allocation evidence](DEVELOPMENT-2026-12-23.md#27-december--hosted-ios-runner-allocation-failure).


### 28 December 2026: capability design PR validation complete

[PR #65](https://github.com/austugal/lantern/pull/65) passed all mobile and Python gates after the unchanged targeted iOS retry. Independent review found no design blocker. This completes the bounded capability-design/PR-validation slice; negotiation and withdrawal remain unimplemented. Main publication is separate. Next implementation must generalize shared send admission, then implement the reviewed parser/controller/UI contract and acceptance matrix. See [closeout evidence](DEVELOPMENT-2026-12-23.md#28-december--pr-validation-closeout).
