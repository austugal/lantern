# Mobile verification record

## 28 December 2026 — capability design PR validated

[PR #65](https://github.com/austugal/lantern/pull/65) passed [mobile attempt 3](https://github.com/austugal/lantern/actions/runs/51340254412/attempts/3) and Python CI on original source `4b13291ea8068a3da854bcbe1c24600643b62fe1`. The targeted iOS retry built simulator and unsigned-device apps on 27 December at 13:22:10 and 13:25:18 UTC. Earlier successful 227 Flutter tests, Android APK, 13 installed-APK scenarios, two lifecycle tests and both WebView fixtures are retained. Final evidence updates are documentation only. This validates the unchanged application, not negotiation or withdrawal implementation. Main publication remains separate; validated 22 December releases and the pinned hardware baseline remain preserved. See [closeout evidence](../../docs/DEVELOPMENT-2026-12-23.md#28-december--pr-validation-closeout).

## 27 December 2026 — iOS hosted runner unavailable

PR #65 remains draft and unmerged. Its second iOS attempt was cancelled before executing any step; GitHub check annotations confirm that a hosted runner never acquired the job and report macOS arm64 capacity constraints. One targeted retry is queued as [attempt 3](https://github.com/austugal/lantern/actions/runs/51340254412/attempts/3), job `161142423579`, on unchanged original PR source. Prior Android APK/smoke/lifecycle/WebView, 227 Flutter tests and Python results remain successful; no new execution of those checks is claimed. Both iOS builds remain required. Runner configuration and release gates are unchanged, and the validated 22 December releases and pinned hardware baseline remain preserved. See [exact allocation evidence](../../docs/DEVELOPMENT-2026-12-23.md#27-december--hosted-ios-runner-allocation-failure).

## 26 December 2026 — PR #65 iOS validation pending

[PR #65](https://github.com/austugal/lantern/pull/65) passed Android APK, 13 installed-APK smoke scenarios, two lifecycle tests, both WebView fixtures, 227 Flutter tests and Python CI. The iOS job was cancelled without a retrievable log; [its targeted retry](https://github.com/austugal/lantern/actions/runs/51340254412/attempts/2) is pending on unchanged source. The PR remains draft and unmerged. Existing validated 22 December mobile/desktop releases and the pinned physical-test baseline are preserved. This is design documentation only; negotiation and withdrawal remain unimplemented. See [recovery evidence](../../docs/DEVELOPMENT-2026-12-23.md#26-december--validation-recovery).

## 23 December 2026 — PR #64 main release verified

Main `7a54b31171648c6f3d6bf00007645a7bc357e72c` passed [mobile](https://github.com/austugal/lantern/actions/runs/51069319368), [desktop](https://github.com/austugal/lantern/actions/runs/51069319632) and [Python](https://github.com/austugal/lantern/actions/runs/51069319576) validation. Logs confirm 227 Flutter tests, 13 installed-APK smoke scenarios, two lifecycle tests, two WebView fixtures and both iOS builds. Mobile and desktop previews published on 22 December. This closes PR #64 main publication; existing releases and the pinned hardware baseline remain preserved.

The next [capability-exchange design](../../docs/WORK-REQUEST-CAPABILITY-CONTRACT.md) is not runtime implementation. Its acceptance scenarios are future tests, not passes. No device, signing, transport or background capability is added. See [development evidence](../../docs/DEVELOPMENT-2026-12-23.md).

## 22 December 2026 — withdrawal design PR validated

[PR #64](https://github.com/austugal/lantern/pull/64) passed [mobile CI](https://github.com/austugal/lantern/actions/runs/50814652098) and [Python CI](https://github.com/austugal/lantern/actions/runs/50814651661) at `34409e797bf3b0a9b999cd9774beae2ee7d92b9b`: 227 Flutter tests, Android APK, 13 installed-APK smoke scenarios, two lifecycle tests, two WebView fixtures and iOS simulator/unsigned-device builds. Final evidence updates change Markdown only. Independent review found no blocker to the design. These are checks of the unchanged application, not executed withdrawal acceptance tests. Capability negotiation and implementation remain required. Main publication is a separate gate; existing releases and the pinned hardware baseline remain preserved. See [closeout evidence](../../docs/DEVELOPMENT-2026-12-21.md#22-december--pr-validation-closeout).

## 21 December 2026 — guardian fix released; cancellation design only

Main `f3f1f95a2fd835fca67fafb90d89cf40be2cb07e` passed [mobile](https://github.com/austugal/lantern/actions/runs/50629837578), [desktop](https://github.com/austugal/lantern/actions/runs/50629837593) and [Python](https://github.com/austugal/lantern/actions/runs/50629837596) validation. Mobile and desktop previews published on 20 December. Logs confirm 227 Flutter tests, 13 installed-APK smoke scenarios, two lifecycle tests, two WebView fixtures and both iOS builds. This closes PR #63 main publication. The pinned physical-test baseline remains unchanged.

The [cancellation contract](../../docs/WORK-REQUEST-CANCELLATION-CONTRACT.md) is a reviewed design, not an implemented or tested mobile feature. Existing application and native sources are unchanged. Its acceptance matrix describes future tests, not passes. See [development evidence](../../docs/DEVELOPMENT-2026-12-21.md).

## 18 December 2026 — guardian request completion ownership

Main `f47d3e613422753675196bc083afeb8fc7a9ad02` passed [mobile](https://github.com/austugal/lantern/actions/runs/49553567156), [desktop](https://github.com/austugal/lantern/actions/runs/49553567281) and [Python](https://github.com/austugal/lantern/actions/runs/49553567145) validation. The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-f47d3e613422) published 15 December at 14:01:22 UTC, and [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-f47d3e613422) at 13:42:36 UTC. Logs confirm 219 Flutter tests, 13 installed-APK scenarios, two lifecycle tests and two WebView fixtures. Both iOS simulator and unsigned-device builds passed. This closes PR #62's main publication gate. The pinned physical-test baseline remains unchanged.

The next bounded change associates a pending guardian request with an identity token so a delayed native send failure cannot cancel a later request or overwrite a received response. Tests use held Futures and simulated timer advancement; no physical/native radio race is claimed. Guardian wire responses still have no request ID; late peer-response correlation remains outside this fix. [PR #63](https://github.com/austugal/lantern/pull/63) passed 227 Flutter tests and all Android/iOS/Python gates, verified on 20 December. Main publication remains separate. See [development evidence](../../docs/DEVELOPMENT-2026-12-18.md).

## 15 December 2026 — guardian disposal admission

PR #61 passed main mobile, desktop and Python validation and published [mobile](https://github.com/austugal/lantern/releases/tag/mobile-preview-3b43678d9dbd) and [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-3b43678d9dbd) previews on 14 December. The next bounded change rejects guardian/check-in actions after disposal. [PR #62](https://github.com/austugal/lantern/pull/62) passed formatting, analyzer, 219 Flutter tests, Android APK/emulator/lifecycle/WebView, both iOS builds and Python CI. Main publication remains separate. See [development evidence](../../docs/DEVELOPMENT-2026-12-15.md).

## 14 December 2026 — sharing permission lifecycle

PR #60 passed main mobile, desktop and Python validation and published [mobile](https://github.com/austugal/lantern/releases/tag/mobile-preview-a419e0893168) and [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-a419e0893168) previews on 13 December. The pinned physical-test baseline remains unchanged. The next bounded change prevents a disposed controller requesting sharing permission or starting GPS; [PR #61](https://github.com/austugal/lantern/pull/61) passed formatting, analyzer, 211 Flutter tests, Android APK/emulator/lifecycle/WebView, both iOS builds and Python CI. Main publication remains separate. See [development evidence](../../docs/DEVELOPMENT-2026-12-14.md).

## 13 December 2026 — published cache milestone; sharing stream ownership

Main `20d0087da098cdc3e7305155ea47f79e3a7076f9` passed [mobile](https://github.com/austugal/lantern/actions/runs/48978537580), [desktop](https://github.com/austugal/lantern/actions/runs/48978537588) and [Python](https://github.com/austugal/lantern/actions/runs/48978537528) validation. The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-20d0087da098) published on 12 December at 13:37:15 UTC; [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-20d0087da098) at 13:16:10 UTC. Logs confirm 193 Flutter tests, 13 installed-APK scenarios, two lifecycle tests and two native WebView fixtures; both iOS builds passed. This closes PR #59's main publication gate. The existing releases and pinned physical-test baseline are preserved.

The next bounded workplace-reliability slice adds ownership checks to location-sharing stream error/closure callbacks. Synthetic stale-callback replay is defensive coverage, not evidence that compliant Dart streams deliver after cancellation or that physical devices reproduced a race. Current-stream error/closure must still stop GPS, clear the sharing deadline and notify the current peer. [PR #60](https://github.com/austugal/lantern/pull/60) passed formatting, analyzer, 207 Flutter tests, Android APK/JVM checks, both iOS builds and Python CI. The first emulator attempt passed all 13 APK scenarios but was interrupted by runner shutdown during instrumentation build. The [failed-job-only retry](https://github.com/austugal/lantern/actions/runs/49117870833/attempts/2) passed all 13 scenarios, both lifecycle tests and both WebView fixtures on unchanged source. PR acceptance is complete; main publication remains separate. See [development evidence](../../docs/DEVELOPMENT-2026-12-13.md).

## 11–12 December 2026 — CI dependency-cache validation complete

Main `8862127a45a5493eada82b296f58aec1bd002a7f` has successful mobile, desktop and Python validation and published previews. The new CI-only candidate adds separate Gradle dependency reuse to APK and emulator jobs. It does not change application behaviour. [Draft PR #59](https://github.com/austugal/lantern/pull/59) passed 193 Flutter tests, Python CI, Android APK/JVM checks and both iOS builds. The [first attempt](https://github.com/austugal/lantern/actions/runs/48795202016/attempts/1) confirmed a cold APK cache miss and save. Maven Central returned HTTP 429 before the emulator's lifecycle and WebView builds could complete. The [failed-job retry](https://github.com/austugal/lantern/actions/runs/48795202016/attempts/2) passed all 13 installed-APK scenarios, both Android lifecycle tests, and both native WebView fixtures with the unchanged test gates. It also confirmed a cold emulator cache miss and save. Verified on 12 December: [warm run 48801860947](https://github.com/austugal/lantern/actions/runs/48801860947) restored both exact cache keys and passed all checks, including 193 Flutter tests, all 13 APK scenarios, both lifecycle tests, both WebView fixtures and both iOS builds. Python CI also passed. Cold/warm PR acceptance is complete; main publication remains separate and main may start cold. See [acceptance evidence](../../docs/DEVELOPMENT-2026-12-11.md). The working releases and pinned hardware-test baseline remain unchanged.

## 9–10 December 2026 — navigation stream ownership validated

Main `41e28e9721e032af8b8eb4cb48d04b1b8af69b87` passed [mobile](https://github.com/austugal/lantern/actions/runs/48067592396), [desktop](https://github.com/austugal/lantern/actions/runs/48067592522) and [Python](https://github.com/austugal/lantern/actions/runs/48067592300) validation. The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-41e28e9721e0) published on 8 December at 13:32:46 UTC; [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-41e28e9721e0) at 13:14:16 UTC. Working releases and the pinned physical baseline are preserved.

The next source change isolates navigation stream terminal callbacks across stop/restart/background/disposal. Current-stream closure/error cleanup remains required. Synthetic callback injection does not establish that compliant Dart streams emit after cancellation, or that a native device reproduced this race. Hosted formatting, analyzer and 193 Flutter tests passed after correcting the test fixture type; Python CI passed. Verified on 10 December: [PR #58 mobile CI](https://github.com/austugal/lantern/actions/runs/48318346755) also passed Android APK/emulator, both lifecycle tests, two native Flutter fixtures and both iOS builds. Runtime/test commit `628b60c68e94c53e1291a5649bc80a948cf4c55b` remains unchanged; later commits update documentation only. Main publication remains a separate gate. See [development evidence](../../docs/DEVELOPMENT-2026-12-09.md).

## 8 December 2026 — navigation validation complete; current releases preserved

Current main `479f955a040b87739b165b039ede775f8eb2a147` passed [mobile](https://github.com/austugal/lantern/actions/runs/47886671597), [desktop](https://github.com/austugal/lantern/actions/runs/47886671517) and [Python](https://github.com/austugal/lantern/actions/runs/47886671512) validation. Its [mobile release](https://github.com/austugal/lantern/releases/tag/mobile-preview-479f955a040b) published on 7 December at 18:29:55 UTC; the [desktop release](https://github.com/austugal/lantern/releases/tag/desktop-preview-479f955a040b) at 18:13:08 UTC. These working releases and the pinned physical baseline are preserved.

PR #56 navigation source/tests retain their fully validated content while integrating main’s README animation and publication-title/notes changes. Both specialists found no blocker. No transport, permission or build-gate changes are introduced by this integration; main publication will rerun the gates. The PR validation does not establish physical-device reliability, cross-platform communication, background execution or production signing.

## 7 December 2026 — published location fix; navigation permission ownership

Main [mobile](https://github.com/austugal/lantern/actions/runs/47653165131), [Python](https://github.com/austugal/lantern/actions/runs/47653165115) and [desktop](https://github.com/austugal/lantern/actions/runs/47653165055) workflows passed at `a58833174bc4558b0756a01216f7499c1bf0adfd`. The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-a58833174bc4) published on 6 December at 13:28:34 UTC; desktop at 13:09:45 UTC. The pinned physical baseline stays unchanged.

The navigation change fences permission completion and prevents new navigation after disposal. Verified on 8 December: [PR #56 mobile CI](https://github.com/austugal/lantern/actions/runs/47830858302) passed formatting, analyzer, 183 Flutter tests (including all five new cases), Android APK/emulator and both iOS builds at `4bd0f4f4e61bcd69e2b7463c56e48f4d605b9830`. Main publication remains separate. See [development evidence](../../docs/DEVELOPMENT-2026-12-07.md).

## 5 December 2026 — published guardian fix; location-send ownership

Main [mobile CI](https://github.com/austugal/lantern/actions/runs/47343976232), [Python CI](https://github.com/austugal/lantern/actions/runs/47343976305) and [desktop CI](https://github.com/austugal/lantern/actions/runs/47343976039) passed at `6f6f6b89f849a0a94c271af3d72611ae1ac6c952`. The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-6f6f6b89f849) published 4 December at 13:45:52 UTC; desktop published at 13:29:32 UTC. The pinned physical baseline stays unchanged.

The location-send ownership fix passed [mobile CI](https://github.com/austugal/lantern/actions/runs/47527060522) and [Python CI](https://github.com/austugal/lantern/actions/runs/47527060475) at `728367a2cf90b09344cf1674abe5754da97366ae`, verified 6 December: analyzer, 178 Flutter tests, Android APK/emulator and both iOS builds passed. Later PR commits change documentation only. Main publication remains separate. See the [development record](../../docs/DEVELOPMENT-2026-12-05.md); no physical or background result is claimed.

## 3 December 2026 — guardian-response failure isolation

The proposed controller change fences delayed guardian-response failures by connection epoch and peer. Regression checks cover same/different-peer reconnection after accept/decline and current-session failure. Hosted Flutter analyzer and 174 tests passed, including all six new regression cases. Full [mobile CI](https://github.com/austugal/lantern/actions/runs/47120292770) passed at `e5039252f694dd2a0952f9a33b78f8c8849bfbe0`, including Android APK/emulator and both iOS builds, verified on 4 December. Later PR commits change documentation only. Main publication remains separate; no physical testing or new background capability is claimed. See [development evidence](../../docs/DEVELOPMENT-2026-12-03.md).

## 1 December 2026 — main release retry after Maven rate limiting

Main Android job failed on dependency-download HTTP 429 responses before compilation; emulator/publication were skipped. Both iOS builds and Flutter checks passed, as did Python and desktop publication. Recovery verified on 2 December: [attempt 3](https://github.com/austugal/lantern/actions/runs/46428834285/attempts/3) passed Android build/emulator, Flutter, both iOS builds and publication on unchanged commit `f76a94d7d7edfc7b241a01fbf0244ffce9e8742d`. Attempt 2 had a cancelled emulator job. The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-f76a94d7d7ed) published on 1 December at 20:09:33 UTC. See [recovery evidence](../../docs/DEVELOPMENT-2026-12-01.md).

## 30 November 2026 — native foreground-admission milestone validated

[PR #51](https://github.com/austugal/lantern/pull/51) passed full [mobile CI](https://github.com/austugal/lantern/actions/runs/46268556082) and [Python CI](https://github.com/austugal/lantern/actions/runs/46268556102), including both lifecycle instrumentation tests, Android emulator fixtures and both iOS builds. Merge `f76a94d7d7edfc7b241a01fbf0244ffce9e8742d` has the exact validated tree. Main publication and physical validation remain separate. See [integration evidence](../../docs/DEVELOPMENT-2026-11-30.md).

## 29 November 2026 — app lifecycle tests pass; task scope repaired

[Run 46152098146](https://github.com/austugal/lantern/actions/runs/46152098146) passed Android APK, iOS and Flutter checks. Its emulator log confirms both app lifecycle tests completed with zero skipped/failed; the overall job subsequently failed while building a vendor-plugin test APK. Scope Gradle to the app task, preserving all app tests and existing gates. Fresh full CI remains required before merge. See [repair evidence](../../docs/DEVELOPMENT-2026-11-29.md).

## 28 November 2026 — lifecycle instrumentation dependency repair

[PR #51 mobile run](https://github.com/austugal/lantern/actions/runs/46007265911) passed Android APK, both iOS builds and Flutter checks. The downloaded-APK smoke and existing Flutter native fixtures passed, but lifecycle instrumentation failed during dependency resolution before tests ran. No lifecycle pass is claimed. The repair preserves the gate and working releases; see [diagnosis and verification](../../docs/DEVELOPMENT-2026-11-28.md).

## 27 November 2026 — foreground start boundary

The 26 November [mobile](https://github.com/austugal/lantern/releases/tag/mobile-preview-441b27b8636b) and [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-441b27b8636b) previews passed publication. The next source change rejects Android discovery-start calls while the native activity is stopped, before permission or SDK effects. New instrumentation and Android/iOS PR checks remain validation gates; no physical lifecycle result is claimed. See [development evidence](../../docs/DEVELOPMENT-2026-11-27.md).

## 26 November 2026 — rejected-ledger component validated and merged

[PR #49](https://github.com/austugal/lantern/pull/49) passed [mobile CI](https://github.com/austugal/lantern/actions/runs/45621012507), including Android APK/emulator, both iOS builds, 168 Flutter tests, 77 rejected-ledger assertions and 124 callback checks, plus [Python CI](https://github.com/austugal/lantern/actions/runs/45621012467). It merged on 26 November as `441b27b8636b99566b201c871ebe0bd146f55203`, with tree `d322149a6d0c30ebcf94cff4be520c8035259671` identical to validated head `bb91ecf2962d99590af570338f045d231147fc8c`.

The ledger is not integrated into MainActivity. Main publication and physical validation remain separate; working previews and the pinned baseline are preserved. See [integration evidence](../../docs/DEVELOPMENT-2026-11-26.md).

## 25 November 2026 — rejected-endpoint ledger component

The standalone ledger bounds rejected-peer storage and closes admission at capacity without eviction. It is not integrated into MainActivity and does not change phone connection behavior. 77 local JVM assertions and 136 Python tests passed; a delayed-closure mutation failed as expected. JVM regression checks are added to Android CI; new native PR builds are a separate gate. See [development evidence](../../docs/DEVELOPMENT-2026-11-25.md).

## 24 November 2026 — main release validation recovery

[Mobile attempt 1](https://github.com/austugal/lantern/actions/runs/45181646746/attempts/1) passed Android APK/emulator and Flutter checks but could not acquire a hosted iOS runner. The desktop macOS job failed for the same capacity reason. Only the cancelled jobs were retried, on unchanged `60efb9a279a0984b85281d52f57a990c7fa34c36`; successful checks were retained. Both retries and publication passed on 24 November, producing validated [mobile](https://github.com/austugal/lantern/releases/tag/mobile-preview-60efb9a279a0) and [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-60efb9a279a0) previews. The iOS simulator and unsigned device builds both passed.

Main logs confirm 168 Flutter tests, 124 callback checks, 33 strict-decoder checks, the inbox fixture, all 13 installed-APK scenarios and two native integration fixtures passed. Main Python CI passed, including 136 tests. This is automated validation, not physical-device radio evidence. The pinned 6 November baseline remains unchanged. See [recovery evidence](../../docs/DEVELOPMENT-2026-11-24.md).

## 23 November 2026 — transfer-error ownership validated and merged

[PR #46](https://github.com/austugal/lantern/pull/46) passed [mobile CI](https://github.com/austugal/lantern/actions/runs/45026204865), including Android APK/emulator, both iOS builds, 168 Flutter tests and 124 JVM callback checks, plus [Python CI](https://github.com/austugal/lantern/actions/runs/45026204867). It merged on 23 November as `60efb9a279a0984b85281d52f57a990c7fa34c36`, with tree `a5b8adf2434bbf4e169fa12cec7c4793c6d8bfdb` identical to validated head `b805b01d35a6d5e6a1745dd6b9f206dc97f83ae6`.

Current-peer transfer failures remain visible; unrelated and cleared-peer failures are filtered before Flutter emission. Main publication is separate from the successful PR builds; the previous release and physical baseline remain preserved. See [integration evidence](../../docs/DEVELOPMENT-2026-11-23.md).

## 22 November 2026 — published initiation guard and transfer-error ownership

[Main mobile](https://github.com/austugal/lantern/actions/runs/44911277672), [desktop](https://github.com/austugal/lantern/actions/runs/44911277691) and [Python](https://github.com/austugal/lantern/actions/runs/44911277682) gates passed for `008645ebcb65`; matching previews published on 21 November. The pinned physical baseline is unchanged.

The next source change checks current connected-peer ownership before Android payload-transfer failure notices, preventing unrelated or cleared-peer errors from reaching Flutter. Data admission uses the same predicate with equivalent behavior. Current-peer failures remain visible. 124 local synthetic callback checks and 136 Python tests passed; these are separate from native PR builds and physical validation. See [development evidence](../../docs/DEVELOPMENT-2026-11-22.md).

## 21 November 2026 — established-peer initiation validated and merged

[PR #44](https://github.com/austugal/lantern/pull/44) passed [mobile CI](https://github.com/austugal/lantern/actions/runs/44743330055), including Android APK/emulator, both iOS builds, 168 Flutter tests and 110 JVM callback checks, plus [Python CI](https://github.com/austugal/lantern/actions/runs/44743329849). It merged on 21 November as `008645ebcb65aa29dd86349045450234b2a033d7`, with tree `01673487e41531f51baa71b0d9b5f058af046d22` identical to validated head `0d7f5a03cf444901265ca0333ecf8bb029a205e8`.

Current-peer callbacks no longer invoke rejection or consent effects after connection. This does not complete the broader attempt-isolation contract. Main release publication is a separate gate; prior working releases and the pinned physical baseline remain preserved. See [integration evidence](../../docs/DEVELOPMENT-2026-11-21.md).

## 20 November 2026 — release publication and established-peer initiation

The 19 November [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-8be0e3ec3bea) and [desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-8be0e3ec3bea) passed main release gates and are published. The prior pinned physical-test baseline is preserved.

The next source change ignores initiation callbacks for an already connected Android owner before endpoint rejection or consent effects. It adds no automatic acceptance and does not solve duplicate pending initiation or same-peer attempt ambiguity. 110 JVM callback checks (23 added) and 136 Python tests passed; new Android/iOS PR builds remain separate gates. See [development evidence](../../docs/DEVELOPMENT-2026-11-20.md).

## 19 November 2026 — duplicate-result fix validated and merged

[PR #42](https://github.com/austugal/lantern/pull/42) passed [mobile CI attempt 2](https://github.com/austugal/lantern/actions/runs/44311137106/attempts/2), including both iOS builds after a hosted macOS capacity cancellation. Android APK/emulator, 168 Flutter tests, 87 JVM callback checks and [Python CI](https://github.com/austugal/lantern/actions/runs/44311137167) passed. It merged as `8be0e3ec3bea4fb3b670ac2c4b9e05aa3e0a52ab`. Main release publication remains a separate gate; the prior working release and pinned physical baseline are preserved.

The failed first attempt had no assigned iOS runner or executed steps. GitHub annotations identify runner acquisition and macOS capacity; retrying the cancelled job on unchanged source recovered validation. No source workaround or weaker gate was needed. See [recovery evidence](../../docs/DEVELOPMENT-2026-11-19.md).

## 18 November 2026 — duplicate connection-result guard

The source now ignores repeat success or failure results for an already connected Android endpoint in the current running discovery session. This prevents the existing rejection branch from disconnecting its owner; normal pending-result handling and unrelated-peer rejection remain. It implements only the duplicate-result rule of the attempt-isolation contract.

**87 JVM callback checks** passed locally, including 34 new assertions; the new regression fails against the old helper. **136 Python tests passed**. These are synthetic policy checks and desktop tests, not physical radio tests. Native Android/emulator, Flutter and iOS PR checks remain separate validation gates. The last published mobile/desktop preview is `621b32a185d9`; the physical-test baseline remains pinned to 6 November. See [development evidence](../../docs/DEVELOPMENT-2026-11-18.md).

## 17 November 2026 — published disconnect fix and recovery design

[Main mobile run](https://github.com/austugal/lantern/actions/runs/43875157163), [desktop run](https://github.com/austugal/lantern/actions/runs/43875156953) and [Python run](https://github.com/austugal/lantern/actions/runs/43875157053) passed. Matching mobile/desktop previews for `621b32a185d9` published on 16 November at 13:42 and 13:34 UTC respectively. The physical baseline remains deliberately pinned to 6 November.

The [attempt-isolation contract](ANDROID-ATTEMPT-ISOLATION-2026-11-17.md) records source/API review, lifecycle decisions and required tests. No runtime code changed or new native/physical tests ran for this documentation-only milestone. The contract makes implementation and physical SDK-ordering gates explicit; the current app still has same-peer retry ambiguity. See [development evidence](../../docs/DEVELOPMENT-2026-11-17.md).

## 16 November 2026 — disconnect ownership validated and merged

[PR #39 mobile CI](https://github.com/austugal/lantern/actions/runs/43721377990) passed Android APK and installed-emulator checks, both iOS builds, Flutter checks and JVM fixtures including the 53 callback checks. [Python CI](https://github.com/austugal/lantern/actions/runs/43721377963) passed. It merged as `621b32a185d964dca31c6ac2371e4e29c17087e7` with a tree identical to validated head `7921e1a781d7c935e21564ceeb2472d6b49fd929`.

This completes the native endpoint-ownership slice. It does not disambiguate successive attempts using the same endpoint and discovery generation. Main release publication must complete separately; the [working preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-97b11baacd4d) and pinned physical-test baseline are preserved. No physical observations were added. See [integration record](../../docs/DEVELOPMENT-2026-11-16.md).

## 15 November 2026 — release publication and disconnect ownership

[Main mobile run](https://github.com/austugal/lantern/actions/runs/43598540201) passed all native/Flutter/emulator gates and published [mobile-preview-97b11baacd4d](https://github.com/austugal/lantern/releases/tag/mobile-preview-97b11baacd4d) on 14 November at 13:27 UTC. [Desktop run](https://github.com/austugal/lantern/actions/runs/43598540222) also passed and published its matching preview. This confirms main release recovery; it does not complete physical validation.

The next bounded change suppresses Android disconnect callbacks unless the current running session owns their pending or connected endpoint. Flutter's existing endpoint guard remains. Synthetic callback checks exercise cleanup and emission; actual SDK ordering and same-peer attempt disambiguation remain outside this result. See [development details](../../docs/DEVELOPMENT-2026-11-15.md). Native PR validation is separate from prior main evidence.

Local verification: **53 JVM callback checks** (33 retained and 20 new) passed with Java 17 source/target on OpenJDK 21 and warnings treated as errors. **136 Python tests passed**. Native Android/iOS builds remain PR gates; these local checks do not establish physical callback ordering.


## 14 November 2026 — iOS recovery and invitation fix validated

[PR #37 mobile run](https://github.com/austugal/lantern/actions/runs/43432182508) passed Flutter checks, Android APK, installed-emulator checks, JVM fixtures, iOS simulator and unsigned-device builds. [Python run](https://github.com/austugal/lantern/actions/runs/43432182431) passed Python 3.10, 3.12 and 3.13. The successful iOS log records Xcode 16.4, Swift 6.1.2, simulator completion at 13:21 UTC and device completion at 13:25 UTC on 13 November. This confirms the pin repairs compilation on that toolchain.

Merged on 14 November as `97b11baacd4d7611a3ef707a18b029a053286695`, with a tree identical to the validated PR head `00e5bd9cd7ce95feaa330ec95f4f9d3f5b8cc59b`. Main packaging/publication is separate. The [working mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-0b73e672202f) remains available; download instructions retain the stable physical-test baseline. No new physical radio, background or mixed-platform result is claimed. [Integration record](../../docs/DEVELOPMENT-2026-11-14.md).

## 13 November 2026 — iOS compiler/dependency repair

[PR #37 attempt 1](https://github.com/austugal/lantern/actions/runs/43227545151/attempts/1) passed Flutter, Android APK, installed-emulator and JVM checks; [Python CI](https://github.com/austugal/lantern/actions/runs/43227545225) passed all three versions. The simulator build failed with `Cannot find type 'RawSpan' in scope` in SwiftProtobuf; the unsigned-device build did not run. The failed job did not retain Podfile.lock, so the exact resolved pod version cannot be directly recovered from its log.

Upstream SwiftProtobuf 1.40.0, released after the successful main build, dropped Swift 6.1 support and removed the compiler guards around these APIs. The runner image defaults to Xcode 16.4. Pinning 1.39.0 retains those guards without upgrading the toolchain or changing transport code. CI now logs toolchain versions and retains resolved dependency locks even on failure. Local YAML validation and 136 Python tests passed; native recovery still requires a new successful CI run. [Detailed evidence](../../docs/DEVELOPMENT-2026-11-13.md).

## 12 November 2026 — pending invitation ownership

Main `0b73e672202f56eb065d9ee49f70c629cd115f4c` passed [mobile CI](https://github.com/austugal/lantern/actions/runs/43033832374), including Android/emulator and both iOS builds, and published [the mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-0b73e672202f) on 11 November at 14:15 UTC. [Desktop CI](https://github.com/austugal/lantern/actions/runs/43033832568) and [Python CI](https://github.com/austugal/lantern/actions/runs/43033832578) passed. No failed release remains from the earlier Maven download error.

The next fix prevents an old request failure from clearing a newer pending invitation in the same discovery generation. Its cleanup and timeout guard require matching session generation, invitation token, endpoint and running state. The original method call still receives its failure. The JVM fixture passed **33 checks** (19 existing, 14 added) on OpenJDK 21 with Java 17 source/target and warnings treated as errors; **136 Python tests passed**. Native compilation, Flutter and installed-emulator checks must pass in the PR before merge. These are synthetic callback tests, not physical radio observations.

[Google connection management](https://developers.google.com/nearby/connections/android/manage-connections) was rechecked on 12 November for asynchronous request failure and mutual acceptance semantics. No transport, SDK version, consent policy, resource limit or background capability changes. The pinned 6 November physical-test APK and reported initial Samsung trial remain unchanged; the complete physical checklist remains pending. See [the development record](../../docs/DEVELOPMENT-2026-11-12.md).

## 11 November 2026 — callback-isolation integration

[PR #35 mobile CI](https://github.com/austugal/lantern/actions/runs/42633056610) passed Android APK/emulator, Flutter, JVM and both iOS builds; [Python CI](https://github.com/austugal/lantern/actions/runs/42633056441) passed. Integration retained both the callback documentation and successful 10 November recovery record. Application/test/workflow contents are unchanged from the validated PR head. Local rechecks passed 19 callback checks, 33 decoder checks, the inbox fixture and 136 Python tests. [Integration details](../../docs/DEVELOPMENT-2026-11-11.md) distinguish these checks from main release publication and physical testing.


## 10 November 2026 — dependency-download failure and recovery

[Main run 42632639391 attempt 1](https://github.com/austugal/lantern/actions/runs/42632639391/attempts/1) passed APK compilation and installed smoke checks, then failed the separate WebView fixture rebuild when Maven Central returned HTTP 403 for Kotlin 2.0.21 dependencies. iOS was cancelled and no release was published. A retry of unsuccessful jobs on unchanged main completed successfully on 10 November: Android emulator and both iOS builds passed, and [the mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-59df59a4c131) was published. Successful Flutter and Android compilation results from attempt 1 were reused. See [the recovery record](../../docs/DEVELOPMENT-2026-11-10.md) for outcome and limits. The [PR #35 mobile run](https://github.com/austugal/lantern/actions/runs/42633056610) passed all mobile gates with the same dependency configuration; this is separate PR evidence, not a replacement for the failed main gate.

## 9 November 2026 — Android stale connection callbacks

The receive/input change in [PR #34](https://github.com/austugal/lantern/pull/34) passed [mobile CI](https://github.com/austugal/lantern/actions/runs/42484744962) (Android APK/emulator, Flutter, JVM and both iOS builds) and [Python CI](https://github.com/austugal/lantern/actions/runs/42484745008), then merged as `59df59a4c1319a61ddff800ddbd38e368f153b74`.

The next change separates obsolete callbacks from current-session rejection. Previously an old callback could call the shared Nearby client's rejectConnection or disconnectFromEndpoint using an endpoint ID after a new session began. A tested gate now returns IGNORE before any endpoint action or state mutation when the epoch differs. Current running, pending-peer and one-peer rules remain, with no automatic acceptance or reconnect.

Primary Google documentation checked on 9 November: [connection lifecycle callbacks](https://developers.google.com/android/reference/com/google/android/gms/nearby/connection/ConnectionLifecycleCallback) and [connection management](https://developers.google.com/nearby/connections/android/manage-connections). These describe initiation/result callbacks and mutual acceptance; they do not establish that the problematic ordering occurred on physical phones. The regression fixture supplies synthetic delayed callbacks and a reused endpoint ID. Native build and installed-emulator checks are separate CI gates. iOS, desktop, permission prompts, transport SDK versions and the pinned physical-test APK are unchanged.



## 8 November 2026 — strict Android packet decoding

The Android receive callback now uses a strict decoder instead of silently replacing malformed UTF-8. The standalone JVM fixture passed 33 checks locally (OpenJDK 21, Java 17 source/target); all 136 Python tests passed. The fixture covers valid multilingual text, exact 8 KiB limits, intentionally encoded U+FFFD, overlong/surrogate/out-of-range encodings and truncated sequences. Invalid input produces no data event, so it cannot reach Dart admission or trigger an app receipt through that event. Existing peer/session guards precede decoding. iOS already rejects undecodable UTF-8. No claim of complete protocol or security auditing follows from these tests.

Primary references checked on 8 November: [Java CharsetDecoder](https://docs.oracle.com/en/java/javase/17/docs/api/java.base/java/nio/charset/CharsetDecoder.html) documents reporting malformed input; [Google Nearby byte payloads](https://developers.google.com/nearby/connections/android/exchange-data) documents complete BYTES delivery in onPayloadReceived. The adapter and transport SDK are unchanged.

The expiry source from PR #31 passed [main mobile CI and publication](https://github.com/austugal/lantern/actions/runs/42377399023), with [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-7ff14fe4777d) and [desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-7ff14fe4777d) published. The physical baseline remains pinned to the 6 November APK, deliberately unchanged alongside active PR #33. Physical devices and background delivery remain unverified.

## 7 November 2026 — validated inbox and expiry handoff

PR #30 passed all main mobile gates and publication in [run 42229209369](https://github.com/austugal/lantern/actions/runs/42229209369). The [pinned mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-68b3a3233a49) contains the inbox capacity component; it does not include PR #31 expiry. The downloaded APK matches GitHub’s SHA-256, recorded with the source commit in [the physical baseline instructions](../../docs/DEVICE-EVIDENCE.md). The baseline validator verified the file but correctly returned incomplete (exit 1) for an empty physical-test record. No physical observations were filled in.

[PR #31](https://github.com/austugal/lantern/pull/31) passed [mobile CI](https://github.com/austugal/lantern/actions/runs/42229717738), including the JVM expiry fixture, Flutter checks, Android APK, installed-emulator checks, iOS simulator and unsigned-device build. [Python CI](https://github.com/austugal/lantern/actions/runs/42229717714) passed all three versions. It merged as `7ff14fe4777d0bcca20ccd764d9985e88bcf2fdc`, with the exact validated tree `21f19917f7ccd25438acc8f37cc886c8eb1824cb`. Its [main mobile build/publication](https://github.com/austugal/lantern/actions/runs/42377399023) is separate; do not infer release publication from the PR tests.

The existing [desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-68b3a3233a49) passed Windows, macOS and Linux builds. Physical phones, mixed-platform communication, service-owned expiry, visible Stop controls and actual background communication remain pending. No transport, permission or live lifecycle code changed in these inbox components.

## 6 November 2026 — Android inbox expiry on access

[PR #30](https://github.com/austugal/lantern/pull/30) merged as `68b3a3233a49ef04d42a0ae27e46fd448fa103ff` with the same Git tree as its validated head. Its [PR mobile CI](https://github.com/austugal/lantern/actions/runs/42035157663) passed Flutter checks, the JVM inbox fixture, Android APK and installed emulator checks, and both iOS builds; [Python CI](https://github.com/austugal/lantern/actions/runs/42035157793) passed. [Main mobile CI and publication](https://github.com/austugal/lantern/actions/runs/42229209369) are tracked separately.

The [inbox fixture](../tool/SessionInboxCheck.java) now advances an injected elapsed clock. It checks that activity cannot renew the lifetime, queued data cannot be drained at the deadline or after a long pause, and a fresh generation does not reopen the previous inbox. Android's [elapsedRealtime](https://developer.android.com/reference/android/os/SystemClock#elapsedRealtime()) counts deep sleep and does not depend on the wall clock. The [Android factory](../android/app/src/main/java/org/austugal/lantern/AndroidSessionInbox.java) selects that clock; it does not start a timer, wake the device or disconnect a radio. The first access at or after 30 minutes closes the inbox. A future service must create it at opt-in and independently stop at expiry even if no packets arrive. The fixture passed locally on OpenJDK 21 using Java 17 source/target settings. All 136 desktop/Python tests passed. No device sleep, physical delivery or functioning background service was tested.

## 5 November 2026 — Android session inbox component

The [standalone JVM check](../tool/SessionInboxCheck.java) exercises the [inbox](../android/app/src/main/java/org/austugal/lantern/SessionInbox.java) with synthetic bytes. It covers FIFO order, ownership of accepted bytes, both capacity limits, mismatched endpoints and session generations, and terminal closure. The Android build workflow compiles and runs this check before building the APK. The fixture passed locally with Java 17 source/target settings on OpenJDK 21. All 136 Python tests passed. These synthetic tests do not use a phone, a radio, the UI or a persistent queue. The inbox does not send receipts or authenticate peers; a future session owner must supply the already verified endpoint and terminate the connection on failure. No service or background behaviour was enabled.

## 3 November 2026 — Android foreground-session design gate

The [implementation contract](ANDROID-FOREGROUND-SESSION-CONTRACT-2026-11-03.md) records the Android platform requirements and Lantern product limits that must be satisfied before foreground-session code is added. It follows the primary Android foreground-service, notification and stopping guidance and Google's Nearby Connections permission documentation, alongside a current-code lifecycle audit.

The first candidate is Android-only and explicitly enabled after one verified peer connects. Its service must be non-exported, `connectedDevice`, `START_NOT_STICKY` and bounded to 30 minutes. It may hold complete byte payloads from that exact peer only, in volatile memory, capped at 32 payloads and 256 KiB. Overflow disconnects. It sends no application receipt until resumed Dart code validates and accepts a packet. Notification permission, an in-app Stop control and a notification Stop action are required. There is no automatic start, restart, discovery, reconnection, retry or disk persistence. Location, navigation, check-ins, media, compass and torch continue to stop on background; iPhone remains foreground-only.

This is a documentation and implementation-gate milestone. No Android service or permission was added, no transport or application behaviour changed, and the current validated mobile and desktop previews remain unchanged. Documentation validation includes `git diff --check` and the repository-relative Markdown link check. The existing 3 November main mobile, Python and desktop runs below remain the current application evidence. No physical phone, Android-to-iPhone communication, background execution, production signing, measured battery behaviour or security audit was established.

## 3 November 2026 — bounded work-request completion status

The released scope permits a current foreground request to move from waiting to Accepted or Declined, then from a delivered acceptance to one terminal Completed or Unable status. Each linked response uses the existing bounded text receipt, explicit retry, stable-ID and resource-limit path. Unknown, conflicting, repeated, cross-session or out-of-order transitions do not update the request or receive a false app receipt.

The statuses are human-reported button taps, not independent proof that work occurred or that a supervisor approved it. Disconnecting or backgrounding clears the in-memory request and responses. This slice changes no native transport, platform permission, persistent queue, group capability, production signing or background execution.

Local Dart 3.9.2 formatting, 10,019 standalone packet checks, Ruff lint/format, strict mypy and all 126 Python tests passed. A separate read-only review found no blocker.

[PR #26](https://github.com/austugal/lantern/pull/26) validated head `2e8f10f9296728c4df3c6fdd6e84e4fad58cceb0` and merged as `ae0b65b85f6fc68a8c29b13ca2de1244284ef817`, with identical tree `f3432b3205bc061599767e6a9babecea7c1fa55a`. [PR mobile run 41648787264](https://github.com/austugal/lantern/actions/runs/41648787264) passed formatting, analysis, **168 Flutter tests**, Android APK, iOS simulator and unsigned-device builds, **13 installed-APK scenarios** and **two native fixtures**. [PR Python CI 41648787420](https://github.com/austugal/lantern/actions/runs/41648787420) passed on Python 3.10/3.12/3.13.

[Main mobile run 41652190175](https://github.com/austugal/lantern/actions/runs/41652190175) passed every gate and publication on attempt 3. Attempt 1 hit `No space left on device` in the GitHub-hosted runner's own diagnostic log. Attempt 2 passed Android compilation but SDK Manager received an `unknown archive` while installing the emulator system image, before Lantern launched. The targeted emulator retry used unchanged source and passed all 13 APK checks and both native fixtures. [Main Python CI 41652190243](https://github.com/austugal/lantern/actions/runs/41652190243) and [desktop builds/publication 41652190315](https://github.com/austugal/lantern/actions/runs/41652190315) also passed.

[Mobile preview `mobile-preview-ae0b65b85f6f`](https://github.com/austugal/lantern/releases/tag/mobile-preview-ae0b65b85f6f) was published 3 November 2026 at 14:45:49 UTC. The Android testing APK digest is `f5ad4e33d6cf93d9827db6001deca3ed0e44447389fc1ea4d33e056c5abb0b00`; iOS simulator and unsigned-device archives are attached. The matching [desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-ae0b65b85f6f) contains Windows, Linux and macOS packages.

No physical phone, radio delivery, mixed Android-iPhone operation, background execution, production signing, independent security audit or independently verified work completion was established.

## 2 November 2026 — Android APK smoke startup repair

[PR #24](https://github.com/austugal/lantern/pull/24) validated head `f15459352a7ababc375376d2a3131e875e3b1757` and merged as `a59edf05c3bccb712775a8a7abc8f5b98e166f85`, with identical tree `51b643ce5aa39c1862d2691a093678ec055d085d`. The APK helper now requires a fresh emulator without Lantern installed, installs without replacement or permission grants, and checks the exact registered package before launch. It no longer clears app data immediately before startup. Existing installations and genuine install/launch/app failures still stop the gate.

[PR mobile validation](https://github.com/austugal/lantern/actions/runs/41462939265) passed formatting/analysis, **165 Flutter tests**, Android APK, iOS simulator and unsigned-device builds, **13 actual-APK navigation checks** and **two native fixtures**. The repaired emulator gate passed on its first attempt. [PR Python CI](https://github.com/austugal/lantern/actions/runs/41462940344) passed **126 tests** on Python 3.10/3.12/3.13, including eight startup regression cases; [PR desktop packages](https://github.com/austugal/lantern/actions/runs/41462939616) passed on Linux, Windows and macOS.

[Main mobile run 41466114554](https://github.com/austugal/lantern/actions/runs/41466114554) repeated all mobile gates successfully, including all 13 APK navigation checks and both native fixtures on the first attempt. [Main Python CI](https://github.com/austugal/lantern/actions/runs/41466114604) and [desktop packages](https://github.com/austugal/lantern/actions/runs/41466114536) also passed. [Mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-a59edf05c3bc), published 2 November at 15:12:06 UTC, and [desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-a59edf05c3bc) both target `a59edf05c3bccb712775a8a7abc8f5b98e166f85`. The published Android APK's GitHub SHA-256 digest is `a7379adc261d28bfcf8a4f01cb95901518cc3d26cfaa34ac1e0a5ec2b9e30922`. At publication on 2 November, download links and the physical-baseline artifact example referred to this release.

Phone application code, radio behaviour, permissions and licence terms are unchanged. Physical phones/radios remain untested; the iPhone device archive still requires Apple signing and provisioning. See [the repair record](../../docs/DEVELOPMENT-2026-11-02.md).

## 1 November 2026 — MeshCore companion and ownership milestone

[PR #22](https://github.com/austugal/lantern/pull/22) merged validated head `14ca1561536fc91706911a9c272c41c7a05a3a35` as `d9538c0445a2a78063c2e42a5ba488da2c204e06`, with identical tree `e533edffb98a5a06968d32c6d100f6fc2a17cb58`. [PR mobile validation](https://github.com/austugal/lantern/actions/runs/41324733436) passed **165 Flutter tests**, formatting/analysis, Android APK, iOS simulator and unsigned device builds, **13 navigation checks on the actual APK** and **two native fixtures**. The new radio/ownership screens were opened without starting BLE discovery. [Python CI](https://github.com/austugal/lantern/actions/runs/41324733321) passed all **118 tests** on three Python versions; [desktop packaging](https://github.com/austugal/lantern/actions/runs/41324733365) passed Linux/Windows/macOS and executable checks.

[Main mobile run 41326475834](https://github.com/austugal/lantern/actions/runs/41326475834) passed 165 tests, both platform builds, 13 APK checks, two native fixtures and publication. The first emulator attempt failed before onboarding with the launcher visible and no app crash; a targeted retry passed without source or gate changes. [Published mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-d9538c0445a2), 1 November at 16:56:54 UTC, includes the Android testing APK, simulator and unsigned-device ZIPs, licence notices and checksums. The exact published APK digest is `23531cdee9a7ddeca69c92d96edd58831c515483218b1d344800632b09faa50b`. [Main Python CI](https://github.com/austugal/lantern/actions/runs/41326475941) and [desktop packages/publication](https://github.com/austugal/lantern/actions/runs/41326475869) passed; the [desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-d9538c0445a2) is also available.

The mode is a bounded MeshCore channel-text client requiring external LoRa hardware. No physical BLE pairing, MTU/notification behaviour, real radio delivery/range/battery or real-iPhone operation was tested. Inbox consumption and unsupported message types are disclosed before reads. The licence change preserves prior MIT grants and third-party terms; no registration was verified or filed by this workflow. See [protocol/setup limits](MESHCORE.md), [development evidence](../../docs/DEVELOPMENT-MESHCORE-2026-11-01.md) and [unexecuted physical tests](DEVICE_TESTS.md).

## 1 November 2026 — physical baseline preparation tool

[Offline evidence tooling](../../docs/DEVICE-EVIDENCE.md) now prepares and validates human-reported two-Android-phone baseline records. It checks bounded JSON/schema, required observations and artifact fields against supplied expected hashes; it does not operate phones, verify installed binaries or prove that a test occurred. The full device checklist remains unexecuted. No Android/iPhone app code, SDK, permission, entitlement or background behavior changed.

[PR #20](https://github.com/austugal/lantern/pull/20) passed [Python CI 41314763843](https://github.com/austugal/lantern/actions/runs/41314763843): 118 tests across Python 3.10/3.12/3.13, including 27 new synthetic CLI cases. [Desktop packaging 41314763839](https://github.com/austugal/lantern/actions/runs/41314763839) passed all three platforms after the GitHub macOS 14 brownout was addressed by pinning macOS 15. [Main CI 41314937847](https://github.com/austugal/lantern/actions/runs/41314937847) repeated all 118 tests on three Python versions; [main desktop packaging 41314937712](https://github.com/austugal/lantern/actions/runs/41314937712) passed Linux/Windows/macOS 15 builds, executable checks and publication. Details are in [the development record](../../docs/DEVELOPMENT-2026-11-01.md). These are tooling checks, not new physical-device or Flutter execution. Existing mobile Android/iOS/emulator run 41068600810 remains green on the unchanged [30 October preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-b810cdf371a5); its 147 Flutter tests remain prior release evidence.


## 31 October 2026 — SDK evaluation only

Reviewed main `275d9801dd5a6b9c833faa51a4ef12da758ee321`, both native adapters, channel contract, current Google SDK documentation and upstream package/source. The [evaluation](NEARBY-SWIFT-EVALUATION-2026-10-31.md) and [adapter contract](NEARBY-ADAPTER-CONTRACT.md) distinguish documented APIs, inspected source, proposed mapping and unexecuted physical gates. No SDK was installed or compiled; no transport, app source, dependency, entitlement or permission changed.

Inspected existing mobile CI run [41068600810](https://github.com/austugal/lantern/actions/runs/41068600810), desktop CI [41068600774](https://github.com/austugal/lantern/actions/runs/41068600774) and packaging [41068601103](https://github.com/austugal/lantern/actions/runs/41068601103): all successful on release source `b810cdf371a52e92c3d3a5af2d964a526fcd17f9`. Its 147 Flutter tests, native builds, emulator checks and 91 desktop tests are previous release evidence, not new tests run for this evaluation. Markdown/link/scope checks and specialist review validate this documentation milestone. No new binary release is needed.

## 30 October 2026 — bounded attachment delivery status

Validated source adds a 30-second app-receipt deadline after complete attachment submission, honest uncertainty, late-receipt recovery, callback isolation and a four-call unresolved native attachment budget across reconnects. It retains the existing transport, packet format, foreground-only behaviour and explicit media/location/notification consent. No automatic resend or attachment retry is added.

Regression tests cover final-submission timing, missing/late/wrong-peer receipts, independent deadlines, early receipts racing native completion/error/timeout, native budget across reconnects, stale session results, teardown and trimming; a conversation widget test checks the visible unconfirmed status and absence of retry. Local Dart 3.9.2 formatting and full-repository Ruff lint/format passed. A read-only specialist review found no blocker.

[PR #17](https://github.com/austugal/lantern/pull/17) validated head `bc352f927a4f2fabf1aa51b450d4c0ba9650854e` in [mobile run 41066100434](https://github.com/austugal/lantern/actions/runs/41066100434) and [desktop CI 41066100401](https://github.com/austugal/lantern/actions/runs/41066100401), then merged as `b810cdf371a52e92c3d3a5af2d964a526fcd17f9`. The merge and validated head have the identical tree `5b7bb97139810d85ff9c05d94b9b3cb61144fafd`.

- Formatting, static analysis and **147 Flutter tests** passed, including **17 new cases**.
- Android APK, iOS simulator and unsigned iOS device builds passed.
- All **11 installed-APK navigation checks** and **both native integration fixtures** passed on Android API 35. The PR smoke result is true and all check exit codes are zero; no system launcher ANR recovery was needed.
- Desktop lint, formatting, strict typing and **91 tests** passed on Python 3.10, 3.12 and 3.13.

[Main mobile run 41068600810](https://github.com/austugal/lantern/actions/runs/41068600810) passed every gate again: clean analysis, all 147 tests, Android/iOS builds, all 11 installed-APK navigation checks, both native fixtures and publication. [Main desktop CI 41068600774](https://github.com/austugal/lantern/actions/runs/41068600774) and [desktop packaging 41068601103](https://github.com/austugal/lantern/actions/runs/41068601103) passed. [Desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-b810cdf371a5), published 30 October at 14:05:53 UTC, contains Linux, macOS and Windows packages. [Download the validated mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-b810cdf371a5), published **30 October 2026 at 14:19:52 UTC**: Android testing APK, iOS simulator ZIP, unsigned iOS device ZIP and SHA256SUMS.txt. All four assets are uploaded and target the validated merge commit. Previous releases remain available.

No physical devices, radio delivery, mixed Android–iPhone operation, background execution, production signing or independent security audit were used or established.

## 28 October 2026 — field instruments

Scope: explicit local magnetic compass, offline arithmetic, length/area/volume conversions and rectangle/box calculations. Existing opt-in GPS/true-north waypoint bearings remain separate. No new permission, transport, GPS sharing or background service is added. Primary SDK sources are recorded in [ARCHITECTURE.md](ARCHITECTURE.md).

New tests cover compass lifecycle, stale and delayed readings, bounded polling, unavailable sensors, native channel stop/clear, arithmetic precedence/errors/bounds, unit factors, geometry, small-screen enlarged text and entry from Field tools. The Android installed-APK smoke adds the compass-off and calculator screens. The completed PR and main-release checks are recorded below. Local direct Dart formatting and the extracted 148-check calculation harness passed; no physical compass accuracy, orientation, GPS or range test is claimed.

[PR #13](https://github.com/austugal/lantern/pull/13) validated source `f828ba9191e88bb2a9e7ad5ce9bbc5014c03f5c8` in [mobile run 40776050809](https://github.com/austugal/lantern/actions/runs/40776050809), then merged as `7060afce7e971fec67824e8f562510e00bf2b98c`. The main desktop package gate found Python formatting in the APK harness; [PR #14](https://github.com/austugal/lantern/pull/14) corrected only whitespace, with identical before/after Python ASTs, and merged as `3b9a0e88899008b7e72fa0f69b617b49c5a1e5c0`.

[Final main mobile run 40778887313](https://github.com/austugal/lantern/actions/runs/40778887313) passed:

- Formatting, static analysis and **130 Flutter tests**.
- Android testing APK, iOS simulator and unsigned iOS device builds.
- All **11 installed-APK navigation checks**, including the compass-off and calculator screens, on Android API 35.
- Both native integration fixtures: compass capability/Stop clearing and offline reading.

[Main desktop CI 40778887394](https://github.com/austugal/lantern/actions/runs/40778887394) passed **91 tests**, lint and strict typing on Python 3.10, 3.12 and 3.13. [Desktop packaging run 40778887458](https://github.com/austugal/lantern/actions/runs/40778887458) passed formatting, builds and executable checks on Linux, macOS and Windows.

[Download the validated mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-3b9a0e888990), published **28 October 2026 at 22:37:07 UTC**: Android testing APK, iOS simulator ZIP, unsigned iOS device ZIP and SHA256SUMS.txt. [Desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-3b9a0e888990) contains the three desktop packages.

These checks do not establish physical compass accuracy, real-device orientation or interference behaviour, GPS/radio performance, battery use, mixed Android–iPhone communication, background execution, production signing, independent security assurance or emergency-service contact. Physical checks remain pending in [DEVICE_TESTS.md](DEVICE_TESTS.md).

## 28 October 2026 — explicit foreground reconnection recovery

Scope: foreground recovery guidance over the existing native session. Background, unexpected native stop and peer connection loss clear current-session state and display a reason. Restarting discovery requires a tap; reconnecting requires fresh peer choice and confirmation. No message, request, location, guardian or check-in state is queued or restored. No native transport, permission or background execution change was included.

[PR #11](https://github.com/austugal/lantern/pull/11) validated code source `39a99c457443c7018129d76ef889373b3ca89061` in [mobile run 40697447557](https://github.com/austugal/lantern/actions/runs/40697447557) and [desktop CI run 40697445599](https://github.com/austugal/lantern/actions/runs/40697445599).

[PR #11](https://github.com/austugal/lantern/pull/11) final head `d812730f730d0d861c73c01ced78e8f0e7c540ab` passed [mobile run 40700274716](https://github.com/austugal/lantern/actions/runs/40700274716) and [desktop CI run 40700274439](https://github.com/austugal/lantern/actions/runs/40700274439), then merged as `966ecdf1c0f61233e2624f74ec804e5e8e93a2d4`. [Main release run 40703204234](https://github.com/austugal/lantern/actions/runs/40703204234) repeated the mobile checks, native builds and actual-APK emulator gate before publication. [Main desktop CI 40703204218](https://github.com/austugal/lantern/actions/runs/40703204218) and [desktop preview run 40703204474](https://github.com/austugal/lantern/actions/runs/40703204474) passed. [Download the validated preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-966ecdf1c0f6): Android testing APK, iPhone simulator ZIP, unsigned iPhone device ZIP and SHA256SUMS.txt.

- Formatting and static analysis passed; **111 Flutter tests passed**.
- Android testing APK, iPhone simulator and unsigned iPhone device builds passed.
- The Android API 35 emulator installed and exercised the actual APK successfully.
- Desktop lint, strict typing and **91 tests** passed on Python 3.10, 3.12 and 3.13.
- New coverage includes background and native-stop recovery, deliberate stop/disconnect suppression, explicit restart failure, renewed consent, late callback rejection, delayed native failure isolation and a 320-pixel-wide UI at 1.5× text scale.

The first candidate run exposed narrow-screen banner and app-title overflow. The final source shortens the notice and collapses the title at constrained widths; the full gate then passed. Automated checks did not use physical phones and do not establish real lifecycle behaviour, radio delivery, mixed Android/iPhone operation, battery use, production signing, security assurance, background messaging or emergency-service contact. Physical checks remain pending in [DEVICE_TESTS.md](DEVICE_TESTS.md).

## 27 October 2026 — bounded work-request acknowledgement

Scope: an ordinary, non-expiring text may explicitly request a human response. The connected recipient may accept or decline once, and that linked response uses the existing bounded text receipt and retry path. Unknown, late, conflicting or cross-session responses do not update a request or receive a false acknowledgement. No native transport, permission or background change was included.

[PR #9](https://github.com/austugal/lantern/pull/9) was validated on source `1c6ec9fadac7416a83ef72aef2a171c76ea4b0d6` in [mobile run 40515912420](https://github.com/austugal/lantern/actions/runs/40515912420) and [desktop CI run 40515912477](https://github.com/austugal/lantern/actions/runs/40515912477), then merged at `2baaffd3d1e2a140e2bb25167940c950e6229929`.

- Formatting and static analysis passed; **93 Flutter tests passed**.
- Android testing APK, iPhone simulator and unsigned iPhone device builds passed.
- The Android API 35 emulator installed and exercised the actual APK successfully.
- Desktop lint, strict typing and **91 tests** passed on Python 3.10, 3.12 and 3.13.
- New coverage includes strict request/response packet combinations, current-session target checks, first-decision finality, changed same-ID rejection, response receipts and retry metadata, disappearing-message exclusion, resource bounds, reconnect cleanup, stale callbacks and narrow-screen confirmation UI.

[Main release run 40518535828](https://github.com/austugal/lantern/actions/runs/40518535828) repeated the mobile checks, native builds and actual-APK emulator gate before publication. [Main desktop CI 40518535861](https://github.com/austugal/lantern/actions/runs/40518535861) and [desktop preview run 40518535910](https://github.com/austugal/lantern/actions/runs/40518535910) passed. [Download the validated preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-2baaffd3d1e2): Android testing APK, iPhone simulator ZIP, unsigned iPhone device ZIP and SHA256SUMS.txt.

These checks establish app behaviour in automated tests and an Android emulator. They cannot establish that a person completed work, physical radio delivery, battery use, mixed Android/iPhone operation, production signing or independent security assurance. Physical checks remain pending in [DEVICE_TESTS.md](DEVICE_TESTS.md).

## 26 October 2026 — bounded text retry

Scope: ordinary text only, 10-second native submission deadline, 30-second receipt deadline, explicit same-ID retry up to three submissions, bounded session duplicate records and unresolved native-call accounting. No native transport, permission or background changes were made.

[PR #7](https://github.com/austugal/lantern/pull/7) was validated in [run 40335605064](https://github.com/austugal/lantern/actions/runs/40335605064) and merged at `2c05cf8828df6ddb48eac3243fea58b4a06dba79`.

- Formatting and static analysis passed; **83 Flutter tests passed**.
- Android testing APK, iPhone simulator and unsigned iPhone device builds passed.
- The actual Android API 35 emulator installed and exercised the APK successfully.
- Desktop lint, strict typing and **91 tests** passed on Python 3.10, 3.12 and 3.13 in [run 40335605021](https://github.com/austugal/lantern/actions/runs/40335605021).

The new tests cover missing and late receipts, native deadlines, unchanged retry IDs, the three-submission limit, stale completion races, same-endpoint reconnection, both eight-operation budgets, receiver-history trimming, mixed-traffic deduplication and the 1,024-ID receive limit. Manual retry deliberately excludes relative-expiry text and media.

[Main release run 40338496400](https://github.com/austugal/lantern/actions/runs/40338496400) passed the same checks, native builds, actual-APK emulator gate and publication. [Download the validated preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-2c05cf8828df): Android testing APK, iPhone simulator ZIP, unsigned iPhone device ZIP and SHA256SUMS.txt.

These checks cannot establish radio delivery, battery use, mixed-platform operation, production signing or an independent security audit. Physical checks remain pending in [DEVICE_TESTS.md](DEVICE_TESTS.md).

## Mobile 0.3.0 web reading

[Validation run 38902303778](https://github.com/austugal/lantern/actions/runs/38902303778) passed on source `1308ce82b57a160dd4c28df4264e143b848fd54d`, merged through PR #6 at `e99ac83ace6f9eebc33a463515239559f1420420`.

- Formatting and static analysis passed; **67 Flutter tests passed**.
- Android APK, iPhone simulator and unsigned iPhone device builds passed.
- Actual Android API 35 emulator: APK installation and all nine onboarding/navigation/browser checks passed, with no app crash detected.
- Native integration test passed: page scripts remained disabled, bounded fixture text was parsed, saved and rendered using Flutter without a WebView. The deterministic download fixture makes no external website request.
- Emulator screenshots, UI XML and logs are in the run’s **Android-emulator-evidence** artifact (14-day retention).

Earlier test runs found an Android WebView extraction limitation, a test selector mismatch and a Pixel Launcher system ANR. The app now downloads text separately without browser cookies; the test matches actual Android semantics and handles only the exact system-launcher dialog. App crashes still fail the gate.

This establishes automated emulator behaviour, not physical radio reliability, arbitrary website compatibility or independent security certification. Real websites, physical phones and iPhone runtime testing remain required.

[Main release run 38904352555](https://github.com/austugal/lantern/actions/runs/38904352555) passed all checks, native builds, emulator tests and publication. [Download mobile 0.3.0](https://github.com/austugal/lantern/releases/tag/mobile-preview-e99ac83ace6f): Android testing APK, iPhone simulator ZIP, unsigned iPhone device ZIP and SHA256SUMS.txt.

## Mobile 0.2.0 media and maps

[Validation run 38893649362](https://github.com/austugal/lantern/actions/runs/38893649362) passed on source `13fd0ce75d70e85ac43ad25249f70154936c3033`:

- Formatting and Flutter analysis: no issues.
- **53 automated tests passed.**
- Android testing APK compiled.
- iOS simulator and unsigned device apps compiled.
- Desktop CI passed for the same changes.

The source was merged through PR #5 at `adfd2c230f06e763ae72861c846b5298caabe8f9`. New checks cover attachment bounds and cleanup, torch timing/cancellation, notification channel arguments, photo resizing, emoji entry and offline-map parsing. Actual camera, microphone, torch, notifications, map downloads and mixed OS lifecycle behaviour still need physical-device testing.

[Main release run 38894662274](https://github.com/austugal/lantern/actions/runs/38894662274) passed all checks, native builds and publication. [Download mobile 0.2.0](https://github.com/austugal/lantern/releases/tag/mobile-preview-adfd2c230f06): Android testing APK, iOS simulator ZIP, unsigned iOS device ZIP and SHA256SUMS.txt.

## Earlier preview evidence

## Completed automated checks

The root [Mobile workflow](../../.github/workflows/mobile.yml) uses Flutter 3.35.7.

[Build run 38889566714](https://github.com/austugal/lantern/actions/runs/38889566714) completed:

- Dart formatting and Flutter static analysis.
- **28 automated tests**, covering the protocol, controller and mobile widgets.
- Android testing APK compilation.
- iOS simulator app compilation.
- Unsigned iOS device app compilation.

The changes were merged into `main` at `928a3c3c4bed`. Downloads are listed on the [release page](https://github.com/austugal/lantern/releases); the [main release run](https://github.com/austugal/lantern/actions/runs/38890303698) records publication status.

Local offline checks also passed: **10,019 packet checks**, direct Dart formatting/parsing, Android XML parsing and iOS plist parsing. These supplement the CI builds; they do not replace device tests.

## What the tests establish

The tests exercise explicit connection consent, rejection of unsolicited peers, malformed packet rejection, duplicate suppression, matching delivery receipts, location opt-in and expiry, stop/background handling, permission races, disappearing messages, guardian consent and timeout, timer cancellation, local-only navigation, coordinate validation, distance/bearing calculations, help dialogs and small-screen layouts.

Earlier CI found and prompted fixes for lint errors, narrow-screen overflows and off-screen test navigation. Use the successful run above rather than an earlier failed run.

## What remains untested

- Communication between two physical Android phones or two physical iPhones.
- GPS accuracy, denied permissions and lifecycle behaviour on real OS/device combinations.
- Range through walls, interference, battery use and prolonged sessions.
- Screen-reader usability and full accessibility testing on devices.
- Independent security review.

A simulator build cannot validate nearby radios. An unsigned iOS device build cannot be installed directly on an iPhone; it needs Apple signing and provisioning. Android downloads are development-signed testing APKs. Neither platform has a store release or security certification.

Use the [device checklist](DEVICE_TESTS.md). Desktop checks are recorded separately in [desktop QA](../../docs/DESKTOP-QA-2026-10-16.md).

## Published preview

Main commit `928a3c3c4bedb7747d685322e2540ae689897bf3` passed checks, Android, iOS and publication in [run 38890303698](https://github.com/austugal/lantern/actions/runs/38890303698). [Download the published developer preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-928a3c3c4bed): Android testing APK, iOS simulator ZIP, unsigned device ZIP and SHA256 checksums.
