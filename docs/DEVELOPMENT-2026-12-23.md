# Withdrawal capability design — 23 December 2026

## Inspection and bounded scope

Inspected main `7a54b31171648c6f3d6bf00007645a7bc357e72c`, README, roadmap, work records, CI and releases. No Lantern PR was open. Active-work context identifies Finish Flutter Repo PR #20 in the separate OPERA references workstream; no Lantern overlap was found. The completed 11 December cache candidate is not reopened.

Branch: `docs/withdrawal-capability-contract-20261223`. Specialist owns only the new capability contract; coordinator owns README, roadmap, verification and evidence. This addresses the explicit design prerequisite in the withdrawal contract, without changing runtime, transport, permissions, workflow or desktop code. No SDK transport changes are made.

The isolated local snapshot has the exact verified main tree `e690e93bd3d10cd88862be42ad59a156467d06be`; public commits are based directly on actual GitHub main. A local snapshot avoids changing certificate validation after the previously observed Git-fetch certificate-chain error.

## Prior release validation

[Mobile](https://github.com/austugal/lantern/actions/runs/51069319368), [desktop](https://github.com/austugal/lantern/actions/runs/51069319632) and [Python](https://github.com/austugal/lantern/actions/runs/51069319576) passed. Logs inspected today show these 22 December UTC results:

- 227 Flutter tests passed at 13:28:54; formatting and analyzer passed.
- iOS simulator built at 13:31:46; unsigned device built at 13:34:51.
- All 13 installed-APK scenarios passed through 13:37:57.
- Two Android lifecycle tests finished at 13:45:59; both WebView fixtures passed at 13:46:43.
- [Mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-7a54b3117164) published at 13:47:22; [desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-7a54b3117164) at 13:29:13.

Previous releases and pinned hardware-test baseline `mobile-preview-68b3a3233a49` remain preserved. This closes the prior release gate; it does not validate the proposed negotiation or withdrawal behavior.

## Validation and limitations

Review the new design against Dart and native parser/connection behavior, including old-peer rejection, bounded sends and late callbacks. Check changed Markdown links and whitespace. The contract acceptance matrix is future implementation work. Hosted PR CI is a separate gate; no local Dart execution or physical-device testing is claimed.

Contributor REST still lists only austugal (122); the refreshed rendered sidebar still lists Claude. Exact unsent Support evidence has been updated. No support message was sent.

The specialist supplied exact offer/confirmation schemas, a 15-second total deadline, at most two submissions per connection and shared eight-slot accounting. Source inspection confirms native filters check encoding/size/provenance, not a kind whitelist. Existing filters must remain; the text-attempt-specific native-send budget needs generalization before implementation. The design documents asymmetric readiness and delivery uncertainty, rather than claiming both peers necessarily agree.

Independent read-only review found no material blocker to design-only publication. Its clarification was incorporated: malformed negotiation is classified only after bounded JSON parsing and an exact known kind; unparseable/over-limit/unrelated input cannot disable capability through substring matching. The withdrawal contract now links this companion proposal. Seven changed files are Markdown only; whitespace passed and all 170 relative file links resolve. No executable acceptance tests were added or run for this design.

## 26 December — validation recovery

Fresh inspection found main unchanged at `7a54b31171648c6f3d6bf00007645a7bc357e72c`, with PR #65 the only open Lantern PR. Finish Flutter Repo remains a separate OPERA references workstream. Continue this existing milestone; no competing runtime change is started.

At PR source `4b13291ea8068a3da854bcbe1c24600643b62fe1`, [Python CI](https://github.com/austugal/lantern/actions/runs/51340254097) succeeded. [Mobile attempt 1](https://github.com/austugal/lantern/actions/runs/51340254412/attempts/1) passed Android, formatting/analyzer and 227 Flutter tests (23 December 13:11:39 UTC), all 13 installed-APK scenarios (through 13:21:41), two lifecycle tests (13:30:15) and both WebView fixtures (13:30:51). Its iOS job `158609416047` was cancelled. No job log was retrievable (GitHub log storage returned 404 BlobNotFound), so no cancellation cause is asserted.

On 26 December, requested a retry of that iOS job only on the unchanged source. [Attempt 2](https://github.com/austugal/lantern/actions/runs/51340254412/attempts/2) is pending; replacement iOS job `160636810709` was queued at inspection. Successful Android/Flutter jobs are retained. The PR stays draft and unmerged until iOS simulator and unsigned-device builds pass. Existing validated 22 December releases and the pinned hardware baseline are preserved.

A fresh independent read-only review found no material design merge blocker once iOS validation passes. The shared-send accounting implementation remains future work; no runtime or physical test is claimed. Final documentation changes record evidence only.

## 27 December — hosted iOS runner allocation failure

Main remains `7a54b31171648c6f3d6bf00007645a7bc357e72c`; PR #65 remains the only open Lantern PR. No overlapping Lantern work was found in the active-work context. The 11 December cache milestone is already complete and is not reopened.

[Attempt 2 iOS job 160636810709](https://github.com/austugal/lantern/actions/runs/51340254412/job/160636810709) was cancelled on 26 December, from 13:37:57 to 13:52:58 UTC, before any steps ran. The job REST response has `steps: []`, `runner_id: 0`, an empty runner name and label `macos-15`; job logs still return 404 BlobNotFound. The [check annotations](https://api.github.com/repos/austugal/lantern/check-runs/160636810709/annotations), retrieved on 27 December, report:

> The job was not acquired by Runner of type hosted even after multiple attempts

A second annotation reports macOS arm64 runner capacity constraints and longer queues. This establishes an allocation failure before build execution, not an observed app build failure. It does not establish a service-wide outage.

Requested one targeted retry on 27 December. [Attempt 3](https://github.com/austugal/lantern/actions/runs/51340254412/attempts/3), replacement iOS job `161142423579`, is queued at inspection. It runs the original PR source `4b13291ea8068a3da854bcbe1c24600643b62fe1`; the 26 December and current updates change documentation only. Successful Android/Flutter jobs are retained, not new executions. Keep the PR draft and unmerged until both simulator and unsigned-device builds pass.

A CI specialist independently reviewed the workflow and allocation evidence and recommended retaining `macos-15`, Flutter 3.35.7 and all existing checks and publication dependencies. No runner, architecture, toolchain, runtime, native adapter or transport changes are justified by this failure. Existing mobile/desktop releases and pinned hardware baseline remain preserved. No new runtime tests, device testing, signing or background behavior are claimed.

The refreshed signed-out contributor sidebar still displays austugal and Claude; the REST response still lists only austugal (122). Exact Support evidence is updated and remains unsent.

Local evidence checks passed: all seven PR files remain Markdown only, whitespace checks passed and all 174 relative file links resolve. No executable, native, dependency or workflow files differ from the verified main snapshot.

## 28 December — PR validation closeout

Fresh inspection found main unchanged at `7a54b31171648c6f3d6bf00007645a7bc357e72c`, only PR #65 open and no conflicting active Lantern work. Prior mobile/desktop releases remain successful. This run completes the existing capability-design milestone, not a second runtime slice.

[Mobile attempt 3](https://github.com/austugal/lantern/actions/runs/51340254412/attempts/3) succeeded on original source `4b13291ea8068a3da854bcbe1c24600643b62fe1`. Logs for iOS job `161142423579` show Xcode 16.4, simulator build success at **27 December 13:22:10 UTC** and unsigned-device success at **13:25:18 UTC**. The unchanged targeted retry resolves the hosted-runner allocation blocker. Existing successful Android APK, 13 installed-APK scenarios, two lifecycle tests, both WebView fixtures and 227 Flutter tests are retained from attempt 1; Python CI also passed. These checks cover the unchanged application, not the proposed feature's acceptance matrix.

Independent read-only specialist review found no material design merge blocker. Final closeout changes are Markdown only. Main publication remains a separate gate; retain validated 22 December releases and pinned hardware baseline `mobile-preview-68b3a3233a49` until those checks finish. No runtime, native adapter, transport, permission or workflow changes are included. No physical testing or production signing is claimed.
