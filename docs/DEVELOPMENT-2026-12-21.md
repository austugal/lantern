# Work-request cancellation design — 21 December 2026

Inspected main `f3f1f95a2fd835fca67fafb90d89cf40be2cb07e`, README, roadmap, work records, open PRs and CI. No Lantern PR is open. Context search found no new overlapping work; prior Finish Flutter Repo ownership was in a different repository. The completed 11 December cache candidate is not reopened.

Main [mobile](https://github.com/austugal/lantern/actions/runs/50629837578), [desktop](https://github.com/austugal/lantern/actions/runs/50629837593) and [Python](https://github.com/austugal/lantern/actions/runs/50629837596) passed. The [mobile release](https://github.com/austugal/lantern/releases/tag/mobile-preview-f3f1f95a2fd8) published on 20 December at 13:35:12 UTC; [desktop](https://github.com/austugal/lantern/releases/tag/desktop-preview-f3f1f95a2fd8) at 13:16:10 UTC. Logs show 227 Flutter tests at 13:15:47, iOS simulator/device builds at 13:17:47/13:19:43, 13 APK scenarios through 13:26:28, two lifecycle tests at 13:33:53 and two WebView tests at 13:34:28 UTC. Previous releases and pinned hardware baseline `mobile-preview-68b3a3233a49` remain preserved.

## Scope and ownership

Branch `docs/work-request-cancellation-contract-20261221`. Specialist owns only the new cancellation contract; coordinator owns README, roadmap, verification and evidence. This is the design slice of roadmap priority 4. No runtime, protocol, transport, permission or workflow changes. No device/signing/background/interoperability/security-audit claim.

The isolated local checkout uses a temporary local snapshot commit of GitHub main's exact tree `a4bb69b74640122251e044abaf525da493a4ed28`, because normal Git fetch previously encountered a certificate-chain error. Public commits are based directly on verified GitHub main; no certificate check or released history is changed.

## Validation

Review the contract against current protocol/controller/UI and verify Markdown links, whitespace and documentation-only diff. The contract acceptance matrix is future implementation work, not executed tests. Existing mobile/iOS/desktop CI is inspected above; no claim that documentation alone validates cancellation.

## Contributor limitation

REST HTTP 200 on 21 December at 13:45:49 GMT lists only austugal (121 contributions), request ID `3DF5:23687C:1054586:2F28105:6B292D8C`. The previous browser tab is no longer available, so the latest independently rendered observation remains 20 December: austugal and claude. No refreshed sidebar or removal is claimed. Exact unsent Support evidence remains available; retained legacy history is disclosed and preserved.

Coordinator review checked parser strictness, 8,192-byte packet bound, eight pending sends, 1,024 accepted IDs, 200 notes and existing submission/receipt deadlines against source. The proposal keeps withdrawal status separate from work decisions and explicitly blocks shipment until capability negotiation is designed and reviewed. Whitespace and all changed Markdown relative links passed.
