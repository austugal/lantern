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
