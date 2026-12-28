# Withdrawal capability exchange — 23 December 2026

**Design only. No negotiation or withdrawal feature is implemented or tested by this document.** This specifies the bounded compatibility prerequisite left open by the [withdrawal contract](WORK-REQUEST-CANCELLATION-CONTRACT.md). Source inspected: main `7a54b31171648c6f3d6bf00007645a7bc357e72c`. It proposes application messages over existing confirmed, foreground connections; no native transport, permission or identity change is proposed.

## Existing admission boundary

The [Dart decoder](../mobile/lib/src/protocol.dart) rejects unknown kinds. Android's [NearbyPacketText](../mobile/android/app/src/main/java/org/austugal/lantern/NearbyPacketText.java) checks strict UTF-8 and the 8,192-byte limit, not a kind whitelist; [MainActivity](../mobile/android/app/src/main/kotlin/org/austugal/lantern/MainActivity.kt) checks callback generation and connected endpoint before forwarding data. The [iOS adapter](../mobile/ios/Runner/AppDelegate.swift) checks size, UTF-8, current MCSession and connected peer. Therefore the proposed kinds require Dart parser/controller changes, not removal of native filters. Keep all existing provenance checks. An unchanged old Dart decoder should silently discard these new kinds without app receipts; this is a source-derived expectation requiring compatibility tests, not a measured result.

## Exact proposed schema

Retain the version-1 envelope, `{"v":1,"kind":...,"id":...,"body":...}`. For these two new kinds require exactly those four envelope keys, integer `v: 1`, a fresh 32-lowercase-hex packet ID and exactly the listed body keys/types. IDs use the existing `newId()` facility. They are correlation identifiers, not credentials or a replacement for transport peer confirmation. Keep the 8,192-byte bound before parsing.

| Kind | Exact body | Meaning |
| --- | --- | --- |
| `workCapabilityOffer` | `{"withdrawalRevision":1}` | This implementation offers the entire withdrawal revision 1 contract. Its packet ID is the local offer ID for this connection. |
| `workCapabilityConfirm` | `{"localOfferId":"<32 lowercase hex>","peerOfferId":"<32 lowercase hex>","withdrawalRevision":1}` | Sender refers to its own offer and the received peer offer, in that order. |

All IDs in one exchange must be distinct: local offer, peer offer and each confirmation ID. Reject extra/missing keys, nulls, numeric strings, booleans in numeric fields, fractional revisions, unknown revisions or self-links. There is no capability list, free text, device identifier, name, location or persistent version record. Implementations lacking the full withdrawal contract do not advertise revision 1. Generic app receipts are neither requested nor sent for these negotiation packets and cannot enable the feature.

## Per-connection state machine

1. After an explicitly accepted native connection enters the controller's current foreground conversation, create a fresh local offer ID. Capture the controller epoch, text-session generation and exact connected-peer object. Start one **15-second monotonic total deadline**, measured from this event, before attempting any send. An offer is automatically sent once as protocol metadata after connection consent; it is not consent to withdraw a task or acknowledge a notice.
2. Reserve shared send capacity before dispatch. If unavailable, enter `unavailable` immediately, with no waiting queue. Submit the one local offer. A native submission has a **10-second deadline**, also bounded by the remaining total deadline. Submission error/timeout disables negotiation for this connection; it does not disconnect the peer or retry.
3. While `pending`, accept at most one valid peer offer from the current connected endpoint. Retain its exact encoded representation and ID. An exact duplicate is ignored without sending anything; a changed packet with the same ID, or a second different offer, makes negotiation `unavailable`. Receipt may precede local offer completion: retain the one offer, but dispatch confirmation only after local offer submission succeeds.
4. After a valid peer offer and successful local offer submission, reserve shared capacity and submit exactly one confirmation containing the local and peer offer IDs. No capacity, error or timeout makes negotiation unavailable. A duplicate offer must never trigger another confirmation.
5. A peer confirmation is valid only when its `localOfferId` equals the retained peer offer ID and its `peerOfferId` equals our local offer ID, revision is exactly 1, and all current-session guards still pass. It may arrive before our confirmation's native completion: retain at most one valid confirmation. Confirmations arriving before a peer offer are rejected without buffering. A conflicting second confirmation makes negotiation unavailable; exact duplicates are ignored.
6. Enter `ready` only after local offer and confirmation submissions succeeded and a matching peer confirmation arrived before the total deadline. This establishes local eligibility, **not certainty that the other peer entered ready**. Cancel the negotiation timer. A malformed/conflicting negotiation packet from the current peer while pending or ready makes the feature unavailable for the rest of the connection. The current decoder collapses invalid packets to null, so implementation needs a bounded classification result: only a successfully parsed JSON object within the existing byte limit whose exact string `kind` equals one of these two kinds is negotiation traffic. Schema-invalid objects in that category disable capability. Unparseable JSON, over-limit input, non-object input, missing/non-string kind and other kinds are ignored by this classifier; never use substring matching. Unrelated ordinary malformed traffic must not be reclassified as negotiation or change this state.
7. On deadline, interruption, background, disconnect, peer replacement or disposal, disable/clear negotiation. Ready does not expire during an otherwise unchanged foreground connection; it is never reused across connections. Late packets or completions cannot revive unavailable state. There is no manual or automatic negotiation retry within a connection. An explicit new connection starts with fresh IDs.

`Unavailable` preserves ordinary messaging and existing work responses and displays “Withdrawal unavailable with this peer; contact them directly.” It does not declare the peer old, malicious or disconnected. `Pending` does not expose withdrawal actions. Both outgoing and incoming withdrawal/seen admission require local `ready` plus the original contract's retained-target, role and resource checks. Existing work decisions remain independent.

Loss or reordering can leave one peer ready and the other unavailable, including a confirmation delivered before its offer or a native completion lost after delivery. Do not promise symmetric readiness or reliable negotiation. A subsequently rejected withdrawal gets no false receipt and follows the original delivery-uncertainty policy; the UI still tells users to confirm the situation directly. Availability is deliberately sacrificed instead of adding resend loops. Already retained withdrawal history must not be erased if capability becomes unavailable; stop new sends/retries, preserve received work reports and show unresolved delivery accurately until normal session cleanup.

## Bounded resources and ownership

- At most **two outbound negotiation submissions per connection**, no retries, receipt packets or duplicate-triggered responses. Each is at most 8,192 bytes; use one retained local offer, one peer offer and one peer confirmation. Keep fixed state, not maps keyed by arbitrary offers.
- Negotiation submissions must share the existing **eight unresolved native text-send slots** with ordinary text and future withdrawal messages. The current `_nativeTextSends` collection holds text-attempt objects; implementation must generalize its ownership accounting before adding negotiation. Calling the unbounded generic `_sendPacket` path directly is not sufficient. No separate negotiation allowance and no increased limit.
- A timed-out/reset operation retains its own slot until its native Future actually settles. Reconnection cannot release it. Late completion may release that operation's slot only; it cannot change another session's capability state. At most eight such operations across the controller lifetime remain unresolved. No queued sends wait for slots.
- Negotiation data consumes fixed per-connection storage and no conversation notes. Do not add it to the 1,024-entry accepted-work-packet ledger: it has its own fixed one-offer/one-confirmation duplicate checks and emits no receipts. Withdrawal packets still share the work ledger and 200-note cap as specified in their contract.
- Validate native endpoint, captured epoch/session/peer, active foreground state and current state-machine ownership at every asynchronous boundary. Do not take identity from `localOfferId`, `peerOfferId`, revision, name or platform. No persistence, analytics, notifications, GPS/media access or background continuation is introduced.

## Required acceptance before implementation ships

These are future checks, **not executed passes**.

| Area | Required result |
| --- | --- |
| Parser | Exact valid schema; invalid types/IDs/revisions/keys/envelopes and byte overflow rejected; old parser unchanged rejects both new kinds. |
| Compatibility | Old/new in both directions retains ordinary text, receipts, work responses and attachments; no withdrawal sent without matching peer confirmation; timeout does not disconnect. |
| Ordering | Offer-before-confirmation, confirmation-before-offer, peer confirmation before local completion, lost offer/confirm and simultaneous connection events obey the state machine; asymmetric ready is handled as uncertainty. |
| Duplicate/conflict | Exact duplicates produce no sends; changed same-ID or second logical offer/confirm disables capability without disrupting ordinary traffic; no unbounded state or reply amplification. |
| Admission | No partial implementation advertises revision 1; incoming/outgoing withdrawal and retries require ready, role and retained target; generic receipts never enable readiness. |
| Resource bounds | Two submissions maximum; negotiate with seven/eight occupied slots; hanging native operations survive resets in the shared eight-slot count; total deadline cannot be restarted by traffic. |
| Lifecycle | Background/disposal/disconnect/reconnect with reused native endpoint ID clears negotiation; old packets/Futures cannot enable a replacement session or release its slots. |
| Existing gates | Formatter/analyzer, Flutter regression tests, installed-APK smoke, Android lifecycle/WebView and both iOS builds remain required; desktop validation unchanged. |
| Hardware | Same-platform mixed old/new and new/new pairs with exact artifacts, devices and OS versions; interruption/loss behavior recorded separately. Android–iPhone support remains outside this design. |

## Remaining gates

This supplies a concrete candidate schema, state machine and limits for review. Implementation remains gated on reviewing this contract together with the withdrawal contract, generalizing shared native-call admission without weakening existing tests, implementing parser/controller/UI changes, and passing the acceptance matrix and native CI. Physical testing and production signing remain separate. Existing releases and the pinned hardware-test baseline stay unchanged.
