# Location-send completion ownership — 5 December 2026

Inspected main `6f6f6b89f849a0a94c271af3d72611ae1ac6c952`, README, roadmap, recent work records, open PRs and CI. There were no open PRs or competing ownership in retrieved repository records. Main mobile, desktop and Python validation passed; the [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-6f6f6b89f849) published 4 December at 13:45:52 UTC, with APK, simulator, unsigned-device, checksum and licence assets. The [desktop preview](https://github.com/austugal/lantern/releases/tag/desktop-preview-6f6f6b89f849) published at 13:29:32 UTC. Existing releases and pinned physical baseline remain preserved.

## Bounded change

A delayed location packet submission failure could unconditionally set an error and stop a fresh sharing session after Stop/Start or reconnection. The failure handler must still own the captured sharing epoch and connected peer before mutating state or sending a stop notice. Current-session send failures retain their stop/error behavior. A fresh sharing session still requires explicit opt-in and retains the 15-minute limit and existing rate/resource bounds.

Specialist ownership: controller implementation and its tests only. Coordinator ownership: documentation, verification and publication. Work is isolated on `fix/reliability-20261205`. No native transport, SDK, permission, workflow or desktop source change is included. This does not claim to solve every location-source callback or same-peer native lifecycle race.

## Validation

Four regression cases cover Stop/Start sharing in one connection, reconnecting to the same/different peer, and current-session failure. They check consent remains explicit, fresh sharing/deadline/subscription remain active, stale failure sends no new stop notice, and current failure still cancels sharing. Regression execution and Android/iOS builds remain required before merge. Local Flutter bootstrap is not retried following the prior metadata-access approval block; hosted CI will provide mobile execution evidence. Test results are recorded only once observed. No physical-device testing, background delivery, cross-platform interoperability, production signing or security audit is claimed.

The contributor API lists only austugal; public HTML does not establish whether the sidebar refreshed. [Support evidence](CONTRIBUTOR-SUPPORT-EVIDENCE-2026-10-29.md) is prepared and unsent.

Local verification: 136 Python tests, Ruff lint/format and strict mypy passed. Whitespace checks passed. Mobile tests await hosted execution; no local Flutter result is claimed.

[PR #55](https://github.com/austugal/lantern/pull/55) is draft. Initial mobile run 47526850027 stopped at Dart formatting in the new test helper, before analysis/tests. The standalone Dart 3.9.2 formatter (no Flutter bootstrap, analytics disabled) inserted the required blank line; formatting then passed for both changed Dart files. The standalone protocol runner passed 10,019 checks; this is not Flutter/native/device evidence. Hosted validation is restarted at `728367a2cf90b09344cf1674abe5754da97366ae`. Independent read-only review found no code/test blocker. All 128 relative documentation links resolve.
