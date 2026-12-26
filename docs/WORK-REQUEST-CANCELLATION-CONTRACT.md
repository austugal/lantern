# Work-request withdrawal contract — 21 December 2026

**Design only; not implemented or device-tested.** This is the bounded cancellation-design slice of [roadmap priority 4](ROADMAP.md). The current app still supports only Accept/Decline and Completed/Unable responses. It has no Cancel or Withdraw control. This contract does not add a mobile capability.

## Existing behavior and selected scope

Source baseline: main `f3f1f95a2fd835fca67fafb90d89cf40be2cb07e`.

- [Controller](../mobile/lib/src/controller.dart) permits one connected foreground peer, ordinary non-expiring work requests, and one acceptance/decline followed by one completion/unable report after delivered acceptance.
- [Decoder](../mobile/lib/src/protocol.dart) admits four exact decision strings and rejects unknown text fields. Unknown packet kinds are rejected. Adding a cancellation word to ordinary text does not create structured cancellation.
- [Existing completion contract](DEVELOPMENT-WORK-STATUS-2026-11-03.md) distinguishes app receipts from human decisions and independently verified work.

Select **withdrawal notice with explicit human acknowledgement**, not remote enforcement. Only the original requester may ask the current recipient to stop a request. A receiver cannot undo work already performed; neither an app receipt nor acknowledgement proves the work stopped. Handover, reassignment, groups, durable tasks and supervisory authority remain outside this slice.

## Interaction and status

A proposed **Ask to withdraw** action is available only for a retained, locally authored, ordinary non-expiring request in the same foreground connection, with confirmed peer support. It is unavailable after locally known Declined, Completed or Unable, while another withdrawal for that request exists, or when resource admission fails. A request with unconfirmed delivery may still be withdrawn: explain that it may already have arrived.

Confirmation text: “Ask this colleague to stop this request? They may already be working on it. A receipt does not confirm they stopped.” Cancel sends nothing. Confirm creates exactly one linked notice; no coordinates, media, private reason or added permission is involved.

Display the original work status and withdrawal status separately:

| Withdrawal state | Display and meaning |
| --- | --- |
| Submitting | “Withdrawal notice sending”; no remote claim |
| Submitted, no receipt yet | “Awaiting app receipt”; native submission alone is insufficient |
| Receipt deadline/failure | “Withdrawal delivery unconfirmed”; notice may have arrived |
| App receipt | “Withdrawal delivered — awaiting colleague acknowledgement” |
| Human acknowledgement | “Colleague acknowledged withdrawal notice — stopping not verified” |

Recipient sees the original request and “The requester asks you to stop. If already started or completed, confirm the situation directly.” The only new response button is **Acknowledge notice**. Its confirmation states that it reports seeing the notice, not successful cessation. The recipient may send a normal message for explanation. No automatic acknowledgement of human understanding is generated.

Never replace the request status with an unconditional “Cancelled”. The sender retains both the original work history and notice/acknowledgement state. This is an in-memory conversation feature, not an audit log or emergency dispatch control.

## Race policy

Treat withdrawal as an orthogonal exchange; do not extend or overwrite `WorkDecision`.

| Event order | Required behavior |
| --- | --- |
| Withdrawal arrives before recipient accepts | Disable new Accept; Decline remains available. Acknowledge-notice is separate. |
| Acceptance was already submitted when withdrawal arrives | Preserve acceptance and its receipt/retry path; show withdrawal alongside it. |
| Completion/Unable is submitted or received during withdrawal | Preserve the terminal work report and notice independently; no last-writer-wins replacement. |
| Terminal report is already known when sender opens confirmation | Do not offer withdrawal. Recheck admission after confirmation in case state changed. |
| Sender confirmed before terminal report arrives | Retain and deliver the notice; terminal report remains visible. Receiver may acknowledge seeing it even after completing work. |
| Human acknowledgement arrives before app receipt | A valid linked acknowledgement proves notice arrival for this session; resolve notice delivery, not cessation. |
| Original request has not arrived or was trimmed | Reject unknown linked notice without receipt or state creation; never buffer it for later. Sender sees delivery uncertainty. |
| Disconnect, background, disposal or peer replacement | Clear workflow state; late completions cannot mutate a new session. No replay or automatic restart. |

A received withdrawal must also suppress retries of an original request that would otherwise present it as new actionable work. Existing exact duplicates remain receipt-only and must not reopen an acceptance control. Sender-side ordinary request retry after committing a withdrawal is disabled; retrying the withdrawal itself remains explicit.

## Proposed wire semantics and compatibility gate

These are proposed additions to the app protocol, **not shipped packet kinds**. Retain the native Android and iOS adapters and authenticated endpoint provenance. Do not infer identity or authority from packet body fields.

| Proposed kind | Exact body | Admission |
| --- | --- | --- |
| `workWithdrawal` | `{"requestId":"<32 lowercase hex>"}` | Target is a retained incoming work request from this connected peer; sender is original requester |
| `workWithdrawalSeen` | `{"withdrawalId":"<32 lowercase hex>"}` | Target is a retained outgoing withdrawal for a retained local request; sender is its recipient |

Use a new valid 32-lowercase-hex packet ID per logical notice/acknowledgement. No self-reference, unknown keys, TTL, free text, sender field, optional status, attachment or location is accepted. Keep the existing 8,192-byte packet bound. Existing `ack` identifies the accepted notice/acknowledgement packet ID; receipt never implies a human tap. Only one withdrawal and one human acknowledgement per request are admitted, each with a stable ID for retries.

**Implementation gate:** ship neither action until a separately reviewed, bounded, per-connection capability exchange explicitly confirms both peers support the same withdrawal contract revision. Absence, timeout, malformed data or version mismatch disables the feature and explains “Withdrawal unavailable with this peer; contact them directly.” Do not infer support from a display name, operating system, ordinary receipt or locally installed version. Do not send speculative withdrawal packets to an old peer. Existing messaging must keep working when capability negotiation fails.

The capability exchange's exact schema, connection binding and timeout are proposed in the [23 December companion contract](WORK-REQUEST-CAPABILITY-CONTRACT.md); both contracts require review together before implementation. This is a declared blocker to shipment, not permission to insert an unbounded or unauthenticated shortcut. An older app's strict decoder must be tested unchanged alongside an upgraded peer.

## Delivery, duplicate and resource invariants

1. Reuse the text delivery policy: 10-second native submission deadline, 30-second app-receipt deadline after submission, at most three total submissions per logical packet, and explicit confirmation for each retry. No automatic resending, background delivery or retry after reconnection.
2. Notices and human acknowledgements must share the existing eight-pending-send admission budget with text, including unresolved native calls retained across reconnections. Do not create a parallel eight-call allowance. A Dart timeout is not native cancellation.
3. Accepted notice/acknowledgement packet bytes must share the session's 1,024-entry accepted-packet ledger with text. Exact duplicate bytes receive only another app receipt; they do not repeat UI actions or human acknowledgements. Reusing an ID with changed bytes is rejected without receipt.
4. Admission validates endpoint, session, capability revision, linked retained target and role before recording bytes or sending a receipt. Conflicting second logical IDs for the same withdrawal/acknowledgement are rejected; retry preserves the original ID.
5. Keep the 200-note cap. Notice/acknowledgement notes consume that cap. Additional links/state are bounded by retained requests (at most 200), not an unbounded map. Trimming a target removes actionable links and cancels visible pending attempts; the duplicate ledger remains until session end so exact old retries cannot recreate actions.
6. All asynchronous completions check session epoch, peer identity, retained target and current attempt identity before mutation. A stale completion may release its own unresolved-call slot but must not mark a later notice delivered/failed or cancel its deadline.
7. Clear notice/acknowledgement state on the same connection-reset paths as work requests. Do not persist notices, names, acknowledgements or retry queues. No notification, location, microphone or camera authorization changes.

## Acceptance matrix for implementation

These are **required future tests**, not executed results from this design milestone.

| Layer | Required scenarios and pass condition |
| --- | --- |
| Strict parser | Valid two kinds; reject bad IDs/self-links, extra fields, TTL, unknown revision and over-limit packets; existing text fixtures unchanged |
| Compatibility | Upgraded/upgraded admits only after negotiated revision; old/upgraded in both directions retains ordinary messaging and disables withdrawal; absent/malformed/late capability state cannot enable new sessions |
| Role/target | Local vs remote ownership, wrong peer, unknown/trimmed target, non-request text and expiring message all reject without receipt |
| User consent | Cancel confirmation sends zero packets; confirm rechecks state; recipient acknowledgement requires a separate tap; no automatic human-response claim |
| Races | Both arrival orders for acceptance and terminal reports; valid seen-before-receipt; unanswered request suppresses Accept; no rollback of existing work status |
| Delivery | Submission error/timeout, missing/late receipt, lost acknowledgement receipt, same-ID explicit retry and exhausted third submission show uncertainty accurately |
| Deduplication | Exact duplicate notice/seen re-acks only; mutated same-ID and conflicting new-ID packets do not alter status or receive false receipts |
| Bounds | Eight total pending calls across mixed text/notices/seen; unresolved calls retained across reconnect; ledger full at 1,024; 200-note trimming releases actionable state |
| Lifecycle | Background, disconnect, peer replacement and disposal while confirmations/sends/receipts are pending; no state leaks, GPS/media access or auto-resume |
| Native/build gates | Flutter formatter/analyzer/regressions, real APK smoke, Android lifecycle/WebView, iOS simulator/unsigned-device builds and desktop CI remain required |
| Physical validation | Two Android phones, two signed iPhones separately: loss of connectivity, interruption, simultaneous work responses and compatibility pairs; record models, versions, exact artifacts and observations |

## Completion and remaining gates

This document completes the design slice: selected user semantics, race policy, proposed packet links, resource rules and acceptance matrix. No runtime source, adapter, permission, workflow or release artifact changes are part of it.

Implementation remains blocked on the capability-exchange design/review, concrete parser/controller/UI changes, automated acceptance and native CI. Physical testing and production signing are separate gates; Android–iPhone interoperability remains unavailable. Preserve the current validated previews and pinned hardware-test baseline throughout that work.
