# Scope lifecycle instrumentation to Lantern — 29 November 2026

Inspected main `ed5a2a2f55819a54eaf1d106ba4ae65168b06137`, README, roadmap, recent work records, PRs and CI. PR #51 remains the sole open PR and owns this milestone. No fresh conflicting Finish Flutter Repo ownership was retrieved. Work is isolated on `fix/foreground-validation-20261129`, based on PR head `250d0be41f29bd2c52de88f6d09b6c17a92b4694`.

## Evidence and smallest repair

[Mobile run 46152098146](https://github.com/austugal/lantern/actions/runs/46152098146) passed Android compilation, both iOS builds and Flutter checks; [Python CI](https://github.com/austugal/lantern/actions/runs/46152098067) passed. The AndroidX alignment resolved the earlier test classpath conflict. Emulator job `141002354359` records `:app:connectedDebugAndroidTest`, two tests started, then two completed with zero skipped and zero failed at 14:15:44 UTC on 28 November.

The same root Gradle invocation then selected plugin instrumentation tasks. `:file_picker:processDebugAndroidTestManifest` failed because that plugin's test APK has minSdk 21 while flutter_plugin_android_lifecycle requires 24. This occurred after the Lantern lifecycle tests passed. The APK smoke and existing Flutter integration fixture exits were zero; the overall lifecycle shell command correctly failed.

Replace the bare `connectedDebugAndroidTest` selector with `:app:connectedDebugAndroidTest`. [Gradle task-path documentation](https://docs.gradle.org/current/userguide/command_line_interface.html#sec:executing_tasks_in_multi_project_builds) explains that a bare selector traverses subprojects, whereas an explicit path selects the named project's task and its dependencies. This keeps every app instrumentation test, app/plugin compilation dependencies, downloaded-APK smoke checks and Flutter native fixtures. It excludes accidentally selected vendor-plugin test APKs. Do not override manifests, lower minimum SDKs, remove assertions or ignore failures.

## Verification and limits

A specialist independently reviewed the task path, source and failure log; no blocker found. Four stubbed executions of the actual emulator script passed: success, Gradle failure, Flutter build failure and Flutter fixture failure. The Gradle stub rejects any argument other than exactly `:app:connectedDebugAndroidTest`; checks verify exit propagation, retained log output and separate JSON statuses. Shell syntax and whitespace pass. These are script regressions, not a fresh emulator run. Fresh full PR CI is still required before merge.

No runtime source, test assertion, dependency version, permission, transport or consent behavior changes in this repair. The primary agent owns script/docs; the Gradle specialist is read-only and the attribution specialist owns only a temporary evidence appendix. The [working mobile](https://github.com/austugal/lantern/releases/tag/mobile-preview-441b27b8636b), [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-441b27b8636b) and pinned physical baseline remain preserved. No physical-device, mixed Android/iPhone, background-delivery, production-signing or independent security-audit result is claimed.

The 29 November attribution check still shows Claude in the signed-out sidebar despite austugal-only API/history across 107 commits. Exact timestamps and the unsent Support request are retained in the [evidence packet](CONTRIBUTOR-SUPPORT-EVIDENCE-2026-10-29.md).
