# Navigation permission completion ownership — 7 December 2026

Inspected main `a58833174bc4558b0756a01216f7499c1bf0adfd`, README, roadmap, work records, open PRs and CI. There were no open PRs or competing ownership in retrieved repository records. Main mobile, desktop and Python validation passed. The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-a58833174bc4) published 6 December at 13:28:34 UTC with APK, simulator, unsigned-device, checksum and licence assets; the [desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-a58833174bc4) published at 13:09:45 UTC. Working releases and the pinned physical baseline remain preserved.

## Bounded change

Navigation previously checked ownership after permission success but not failure. A delayed permission rejection could overwrite the error after Stop, background interruption or a fresh navigation attempt. The entry point also lacked a disposal guard, allowing new authorisation/subscription work after disposal. Guard entry and permission success by disposal; only the current foreground navigation epoch may report a permission failure. Current denial still reports its error. No automatic location restart, sharing or background operation is added.

Specialist owns controller source/tests; coordinator owns documentation, validation and publication on isolated branch `fix/reliability-20261207`. Native transports, SDKs, permissions, workflows and desktop code are unchanged. Location-source terminal callback ownership remains outside this slice.

## Validation

Initial gate (7 December): regression execution and Android/iOS builds were required before merge; completion is recorded below. The standalone Dart formatter is used directly with analytics disabled; no Flutter bootstrap retry is attempted following the earlier metadata-access approval block. Hosted CI must provide Flutter/native evidence. No physical-device testing, background delivery, Android-iPhone interoperability, production signing or security audit is claimed.

Contributors REST lists only austugal; public HTML does not establish whether the sidebar refreshed. [Support evidence](CONTRIBUTOR-SUPPORT-EVIDENCE-2026-10-29.md) is prepared and unsent.

Five regression cases cover delayed denial after Stop, restart and background, current denial, and disposal (including a later Start call). They verify no stale error/notification/subscription, preservation of a fresh fix and continued fixes after restart, and no new authorisation after disposal. Hosted execution subsequently passed, as recorded below.

Local verification: 136 Python tests, Ruff lint/format and strict mypy passed. Standalone Dart protocol checks: 10,019 passed; these are not Flutter/native/device tests.

Initial 7 December status: [PR #56](https://github.com/austugal/lantern/pull/56) was draft. [Python CI](https://github.com/austugal/lantern/actions/runs/47830858435) passed at `4bd0f4f4e61bcd69e2b7463c56e48f4d605b9830`; [mobile CI](https://github.com/austugal/lantern/actions/runs/47830858302) passed formatting, analyzer and **183 Flutter tests**, including all five navigation cases, in checks job 146669052429 (test completion 13:29:32 UTC on 7 December). Android is building and iOS remains queued; no native pass is claimed yet. Independent read-only review found no code/test blocker, including notification timing and disposal ownership. Direct Dart formatting, whitespace and 131 relative links passed. Published PR tree matches the locally checked tree. Main and working releases remain unchanged pending native validation.


## Completion review — 8 December 2026

Fetched current main `479f955a040b87739b165b039ede775f8eb2a147`, README, roadmap, work records, open PRs and workflows before continuing. PR #56 was the only open PR. Main had incorporated the independent animated README work (PR #57) and release-display branding; these changes are preserved. No additional Finish Flutter Repo ownership record was retrieved, so no work outside this existing PR was started. Two specialists independently reviewed controller/tests and release integration with read-only ownership; the coordinator owns documentation and publication in isolated worktree `integration/navigation-20261208`.

The full navigation PR [mobile run 47830858302](https://github.com/austugal/lantern/actions/runs/47830858302) succeeded at `4bd0f4f4e61bcd69e2b7463c56e48f4d605b9830`: formatting, analysis, 183 Flutter tests, Android APK, 13 installed-APK scenarios, native lifecycle instrumentation, two Flutter native fixtures, and iOS simulator/unsigned-device builds. Android also passed the session inbox fixture, 33 strict-decoder checks, 124 callback checks and 77 rejected-ledger assertions. [Python run 47830858435](https://github.com/austugal/lantern/actions/runs/47830858435) succeeded. Test logs confirm 183 Flutter passes at 13:29:32 UTC on 7 December and emulator fixture completion at 13:50:00 UTC. No runtime/test change was made during completion review.

Main's [mobile](https://github.com/austugal/lantern/actions/runs/47886671597), [desktop](https://github.com/austugal/lantern/actions/runs/47886671517) and [Python](https://github.com/austugal/lantern/actions/runs/47886671512) runs also succeeded. The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-479f955a040b) published 7 December at 18:29:55 UTC; [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-479f955a040b) at 18:13:08 UTC. No earlier release validation is outstanding.

Integration preserves the validated navigation runtime/test tree and current main's separately validated workflow files. The only workflow differences from the navigation PR's test run are existing release titles/notes; validation commands and dependencies are unchanged. Documentation-only completion and this clean integration do not rerun equivalent PR tests. Main publication must run its own validation; no new release is claimed before those gates complete. Working releases and the pinned physical baseline remain available. Physical-device testing, Android–iPhone interoperability, source-stream terminal callback ownership, continuous background operation and production signing remain open.

The 8 December contributor REST response lists only austugal (114 contributions). Main shortlog contains 109 austugal and five Tiago Fitas commits, the same owner. Public HTML still exposes only a loading skeleton; removal of the rendered Claude entry is unverified. Exact Support evidence is updated and remains unsent.
