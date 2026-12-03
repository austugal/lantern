# Guardian response completion ownership — 3 December 2026

Inspected main `672f8214c1821b81b01c9e38a4dde60dc51188b5`, README, roadmap, recent development records, open PRs/issues and CI. No open PRs/issues or competing ownership appeared in retrieved repository records. Main mobile run 46428834285, Python 46428834179 and desktop 46428834151 passed. The working [mobile preview](https://github.com/austugal/lantern/releases/tag/mobile-preview-f76a94d7d7ed) and pinned physical baseline remain preserved.

## Change

A delayed failed `guardianResponse` submission could clear `_servingGuardian` and set an error after a disconnect/reconnect and a new explicit consent. Capture connection epoch and peer before submission; ignore stale/disposed failures and suppress stale success notifications. Current-session failure still clears the unconfirmed role and reports its error. Reconnecting never restores consent automatically.

A specialist owns only controller source and regression tests; the coordinating agent owns documentation and publication on isolated branch `fix/mobile-reliability-20261203`. No SDK, transport, permission, workflow or desktop source changes are included. This does not correlate multiple guardian negotiations within one unchanged connection; the wire protocol has no request identifier. It is not the coordinated native same-peer callback-isolation milestone.

## Validation

Six regression cases cover delayed accept/decline failures after reconnecting to the same or a different peer, plus two current-session failure controls. Each reconnection case checks that fresh consent is required before a guardian alert is accepted. Local Flutter execution was blocked by automatic approval review because SDK bootstrap attempted cloud instance metadata access; it was not bypassed, and the waiting local validation command was stopped. [PR #54](https://github.com/austugal/lantern/pull/54) remains draft while [mobile CI](https://github.com/austugal/lantern/actions/runs/47120292770) and [Python CI](https://github.com/austugal/lantern/actions/runs/47120292621) run. Local Python: 136 tests passed; Ruff lint/format and strict mypy passed.

No physical-device tests, mixed Android/iPhone communication, production signing, background delivery or independent security audit is claimed. Guardian alerts still lack app-receipt confirmation. The contributor API lists only austugal; public HTML does not establish whether the sidebar refreshed. [Support evidence](CONTRIBUTOR-SUPPORT-EVIDENCE-2026-10-29.md) is prepared and unsent.

Dart formatting, whitespace and 126 relative documentation links passed. Hosted checks job 144302183142 passed formatting, analyzer and all 174 Flutter tests, including the six new cases; the log records completion at 13:53:45 UTC. Python CI passed on 3.10, 3.12 and 3.13. Android APK/emulator and both iOS builds remain required before merge. A separate read-only review confirmed valid protocol fixtures, isolated delayed completions and preserved current-session failure handling.
