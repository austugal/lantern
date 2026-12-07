# Navigation permission completion ownership — 7 December 2026

Inspected main `a58833174bc4558b0756a01216f7499c1bf0adfd`, README, roadmap, work records, open PRs and CI. There were no open PRs or competing ownership in retrieved repository records. Main mobile, desktop and Python validation passed. The [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-a58833174bc4) published 6 December at 13:28:34 UTC with APK, simulator, unsigned-device, checksum and licence assets; the [desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-a58833174bc4) published at 13:09:45 UTC. Working releases and the pinned physical baseline remain preserved.

## Bounded change

Navigation previously checked ownership after permission success but not failure. A delayed permission rejection could overwrite the error after Stop, background interruption or a fresh navigation attempt. The entry point also lacked a disposal guard, allowing new authorisation/subscription work after disposal. Guard entry and permission success by disposal; only the current foreground navigation epoch may report a permission failure. Current denial still reports its error. No automatic location restart, sharing or background operation is added.

Specialist owns controller source/tests; coordinator owns documentation, validation and publication on isolated branch `fix/reliability-20261207`. Native transports, SDKs, permissions, workflows and desktop code are unchanged. Location-source terminal callback ownership remains outside this slice.

## Validation

Regression execution and Android/iOS builds remain required before merge. The standalone Dart formatter is used directly with analytics disabled; no Flutter bootstrap retry is attempted following the earlier metadata-access approval block. Hosted CI must provide Flutter/native evidence. No physical-device testing, background delivery, Android-iPhone interoperability, production signing or security audit is claimed.

Contributors REST lists only austugal; public HTML does not establish whether the sidebar refreshed. [Support evidence](CONTRIBUTOR-SUPPORT-EVIDENCE-2026-10-29.md) is prepared and unsent.

Five regression cases cover delayed denial after Stop, restart and background, current denial, and disposal (including a later Start call). They verify no stale error/notification/subscription, preservation of a fresh fix and continued fixes after restart, and no new authorisation after disposal. Hosted execution remains required.

Local verification: 136 Python tests, Ruff lint/format and strict mypy passed. Standalone Dart protocol checks: 10,019 passed; these are not Flutter/native/device tests.

[PR #56](https://github.com/austugal/lantern/pull/56) is draft. [Python CI](https://github.com/austugal/lantern/actions/runs/47830858435) passed at `4bd0f4f4e61bcd69e2b7463c56e48f4d605b9830`; [mobile CI](https://github.com/austugal/lantern/actions/runs/47830858302) passed formatting, analyzer and **183 Flutter tests**, including all five navigation cases, in checks job 146669052429 (test completion 13:29:32 UTC on 7 December). Android is building and iOS remains queued; no native pass is claimed yet. Independent read-only review found no code/test blocker, including notification timing and disposal ownership. Direct Dart formatting, whitespace and 131 relative links passed. Published PR tree matches the locally checked tree. Main and working releases remain unchanged pending native validation.
