# Security Audit — `xlabtg/token-contract`

**Audit type:** Static source-code security review (manual, multi-reviewer)
**Date:** 2026-07-13
**Auditor:** Automated AI security review (Claude Code), cross-verified by multiple independent review passes
**Commit audited:** `8b188f6` (branch `issue-1-c3792a863c73`)
**Related issue:** [#1 — Smart Contract Security Audit Request](https://github.com/xlabtg/token-contract/issues/1)
**Bug-bounty scope reference:** [TON Bug Bounty Program](https://github.com/xlabtg/bug-bounty)

---

## 1. Scope

All FunC smart contracts in the repository were reviewed:

| Area | Files |
|------|-------|
| Jetton (FT) | `ft/jetton-wallet.fc`, `ft/jetton-minter.fc`, `ft/jetton-minter-discoverable.fc`, `ft/jetton-minter-ICO.fc`, `ft/jetton-discovery.fc`, `ft/jetton-utils.fc`, `ft/discovery-params.fc`, `ft/op-codes.fc`, `ft/params.fc` |
| NFT (immutable) | `nft/nft-item.fc`, `nft/nft-collection.fc` |
| NFT (editable) | `nft/nft-collection-editable.fc`, `nft/nft-item-editable-DRAFT.fc` |
| NFT (trading) | `nft/nft-sale.fc`, `nft/nft-marketplace.fc` |
| NFT shared | `nft/op-codes.fc`, `nft/params.fc` |
| Misc | `misc/forward-fee-calc.fc` |

**Baseline.** This repository is the historical / "old" version of the canonical
`ton-blockchain/token-contract` reference implementations of the TEP-74 (Jetton),
TEP-89 (Jetton discovery) and TEP-62/TEP-64/TEP-66 (NFT) standards. The `README.md`
itself flags the repo as outdated and points to the current
`ton-blockchain/jetton-contract` and `ton-blockchain/nft-contract` repositories.
Findings are assessed against these standards and against the current reference code.

### Methodology

1. **Comprehension** — read every contract, mapped storage layouts, entry points
   (`recv_internal` / `recv_external`), op-code dispatch and message flows.
2. **Threat modeling** — identified trusted parties (admin/owner/editor/collection,
   the master↔wallet trust chain) vs. untrusted senders, and the critical assets
   (jetton balances, `total_supply`, NFT ownership, escrowed sale funds).
3. **Per-function analysis** — input validation, authorization, sender authentication,
   coin arithmetic (overflow/underflow), bounce handling, gas/exception handling.
4. **Cross-verification** — each area was reviewed independently and findings were
   deduplicated; "verified-correct" behaviors are documented to prevent false positives.

> ⚠️ No exploits were deployed or tested on mainnet/testnet. This is a static review.
> Where a Proof-of-Concept is described, it is a written attack scenario only.

---

## 2. Executive summary

The **core security model is sound**. Across the Jetton wallet/minter and the base NFT
item/collection, authorization, sender authentication, the mint/init trust chain,
op-code dispatch, coin accounting, bounce handling and slice parsing all follow the
TON standards correctly.

**No Critical or High severity issues were found in the production Jetton or base-NFT
contracts.** The most notable findings are concentrated in the *example / draft / trading*
contracts (`jetton-minter-ICO.fc`, `nft-item-editable-DRAFT.fc`, `nft-sale.fc`,
`nft-collection-editable.fc`), plus hardening opportunities that are shared with the
upstream reference design.

### Findings overview

| ID | Severity | Contract | Summary |
|----|----------|----------|---------|
| H-1 | High (contextual) | `nft-item-editable-DRAFT.fc` | Editor role is decoupled from ownership → editor can tamper with an NFT's content after it is sold ("rug after sale") |
| M-1 | Medium | `nft-collection-editable.fc` | Owner can arbitrarily & unboundedly mutate royalty (rate can exceed 100%, address redirectable, malformed cell DoSes royalty getters) |
| M-2 | Medium | `nft-sale.fc` | No `marketplace_fee + royalty_amount ≤ full_price` invariant → `store_coins` underflow permanently bricks the sale (DoS) |
| M-3 | Medium | `nft-sale.fc` | Bounceable NFT transfer sent after non-bounceable payouts + self-destruct → in abnormal states funds settle but NFT delivery can fail unrecoverably |
| L-1 | Low | `jetton-minter-ICO.fc` | ICO forwards only 0.01 TON for mint while the wallet needs ~0.025 TON → newly minted wallet is under-provisioned and excess/response is silently dropped |
| L-2 | Low | `nft-collection.fc`, `nft-collection-editable.fc` | `change owner` (op 3) accepts `addr_none` / unvalidated address → owner mistake permanently bricks all collection admin |
| L-3 | Low | `nft-item.fc`, `nft-item-editable-DRAFT.fc` | Initial owner written at item init is not `force_chain`-validated (transfers are) |
| L-4 | Low | `nft-item-editable-DRAFT.fc` | Editorship cannot be renounced (`force_chain` rejects `addr_none`) → content can never be made permanently immutable |
| L-5 | Low | `nft-sale.fc` | `cancel` (op 3) self-destructs before confirming the NFT return; a bounce strands the NFT |
| L-6 | Low | `nft-sale.fc` | A post-init `ownership_assigned` falls through to `throw(0xffff)`, potentially stranding a second NFT |
| I-* | Info | various | Best-practice / centralization / documentation notes (see §5) |

**Design/scope note.** `jetton-minter-ICO.fc` is an unauthenticated public-mint example
(no admin, no supply cap, hard-coded 1:1 price). This is intended demo behavior, not a
bug, but it must **never** be shipped as a real token minter — see I-1.

---

## 3. Verified-correct (explicitly NOT vulnerabilities)

To avoid false positives, the following were checked and confirmed safe:

- **Jetton sender authentication (anti-mint).** `jetton-wallet.fc:117-121`
  (`receive_tokens`) accepts an incoming `internal_transfer` only if the sender is the
  jetton master **or** the legitimately-derived wallet of `from_address`
  (`calculate_user_jetton_wallet_address(...)`). An attacker cannot credit an arbitrary
  wallet balance out of thin air — they would have to *be* the victim's real wallet.
- **Jetton outgoing transfer / burn authorization.** `send_tokens` and `burn_tokens`
  gate on `equal_slices(owner_address, sender_address)` (`:58`, `:173`) and enforce
  `balance >= 0` (`:59`, `:174`) — no unauthorized spend, no balance underflow.
- **Jetton fee sufficiency checks** before forwarding (`:86-91`, `:175`) keep the action
  phase from failing on an internal_transfer (which would break bounce semantics).
- **Jetton `on_bounce`** (`:197-206`) restores balance for `internal_transfer` and
  `burn_notification`, correctly recovering funds when a downstream send fails.
- **Minter authorization.** `mint` / `change-admin` / `change-content` all gate on
  `equal_slices(sender_address, admin_address)`; `burn_notification` gates on the
  derived wallet address (`jetton-minter.fc:60,75,94,101`).
- **NFT item init is one-shot and collection-gated.** `nft-item.fc:118-122` — only the
  genuine collection (baked into `state_init` via `my_address()`) can initialize; once
  initialized, `init?` flips and the init branch is unreachable (no re-init/hijack).
- **NFT transfer is owner-gated** and `force_chain`-checks the recipient
  (`nft-item.fc:66,69`), reserving `min_tons_for_storage` and enforcing `rest_amount ≥ 0`.
- **Sale init cannot be spoofed.** `nft-sale.fc:104` requires the `ownership_assigned`
  sender to equal the stored `nft_address`; the new owner is taken from the trusted NFT's
  message. Re-init is blocked by the `slice_bits() > 2` gate (`:96`).
- **Marketplace deploy is owner-gated** (`nft-marketplace.fc:33`); `recv_external` is an
  empty no-op (no unauthenticated external surface; no replayable seqno path).
- **Coin values are bounded** (`VarUInteger 16`), so no integer overflow is reachable in
  balance/amount arithmetic; bounced messages are ignored via the `flags & 1` check in
  every contract.
- **Op codes** in `ft/op-codes.fc` and `nft/op-codes.fc` match the published standard
  values (TEP-74 / TEP-62).

---

## 4. Detailed findings

### H-1 — Editor decoupled from ownership: post-sale content tampering
**Severity:** High (contextual — depends on marketplace/buyer diligence)
**CWE:** CWE-284 (Improper Access Control), CWE-668 (Exposure of Resource to Wrong Sphere)
**File:** `nft/nft-item-editable-DRAFT.fc` — `edit_content` `:170-174`, `transfer_editorship` `:98-127`, storage `:19-27`

**Description.** Content edits are authorized against an independent `editor_address`
storage field (`throw_unless(410, equal_slices(sender_address, editor_address))`),
which is **not** coupled to ownership. `transfer_ownership` (`:68`, checks `owner_address`)
does not touch `editor_address`, and nothing forces editorship to move with the NFT.

**Impact.** Whoever holds the editor role can rewrite the NFT's `content` cell
(image / metadata / URI) at any time, regardless of who currently owns it.

**Attack scenario ("rug after sale").** A seller mints with `editor_address = seller`,
sells the NFT (ownership transfers to the buyer), then calls `op::edit_content` and swaps
the artwork/metadata to worthless or scam content while the buyer owns it. The buyer has
no way to detect or prevent this from the ownership transfer alone.

**Remediation.** Bind `edit_content` to the *current owner*, or auto-transfer editorship on
ownership transfer, per intended semantics. For immutable assets, editorship must be
renounceable before sale (see L-4). At minimum, marketplaces/buyers must verify
`get_editor()` equals a trusted/locked value before purchase.

---

### M-1 — Unbounded, unvalidated royalty mutation
**Severity:** Medium
**CWE:** CWE-20 (Improper Input Validation), CWE-284
**File:** `nft/nft-collection-editable.fc` — op 4 `:132-135`; consumers `:153-157`, `:58-68`, `:87-90`

**Description.** Op 4 ("change content") rewrites both `content` and `royalty_params` in a
single call, storing the new royalty cell verbatim: no bounds check on
`royalty_factor / royalty_base`, no structural validation, no immutability guarantee.

**Impact.**
- Royalty is mutable post-mint/post-sale; the owner can redirect `royalty_address` or
  zero the rate, breaking economic assumptions of holders and marketplaces.
- `royalty_factor > royalty_base` is permitted → consumers computing
  `price * factor / base` can derive a royalty **exceeding 100%** of sale price.
- A malformed royalty cell makes `royalty_params()` and the public `get_royalty_params`
  handler throw on parse → permanent DoS of royalty queries.
- Footgun: op 4 is named "change content" but silently overwrites royalty too.

**Remediation.** Make royalty immutable, or split royalty edits into a dedicated op with
validation (`royalty_factor ≤ royalty_base`, well-formed `MsgAddress`), optionally behind
a timelock. Document the mutability explicitly.

---

### M-2 — Missing `fee + royalty ≤ price` invariant bricks the sale
**Severity:** Medium (data-integrity DoS; no theft)
**CWE:** CWE-682 (Incorrect Calculation), CWE-20
**File:** `nft/nft-sale.fc` — computation `:44`, price check `:37`, init `:110`

**Description.** `buy()` computes the seller payout as
`full_price - marketplace_fee - royalty_amount + (my_balance - msg_value)` and passes it to
`store_coins`, which throws a range-check exception on any negative argument. Neither deploy
nor the init branch validates `marketplace_fee + royalty_amount ≤ full_price`.

**Impact.** If a sale is configured with `fee + royalty > full_price` (and the pre-existing
balance can't cover the deficit), **every** `buy()` reverts in the compute phase. The buyer's
bounceable message bounces back (no buyer loss), but the sale can never complete and the NFT
is escrowed until an authorized `cancel`. Permanent DoS from misconfiguration.

> Verified NOT exploitable for theft: `my_balance ≥ msg_value` always holds (incoming value
> is already included in `my_balance`), so `(my_balance - msg_value) ≥ 0`; extra balance is
> paid to the *seller*, and change to the buyer is `msg_value - full_price - fees` — the
> contract cannot be drained by inflating its balance.

**Remediation.** Enforce `marketplace_fee + royalty_amount ≤ full_price` at initialization
(preferred) or in `buy()`.

---

### M-3 — Async bounce after non-bounceable payouts + self-destruct
**Severity:** Medium (abnormal-state fund loss)
**CWE:** CWE-703 (Improper Handling of Exceptional Conditions)
**File:** `nft/nft-sale.fc` — payouts `:41-65` (mode `1`, `0x10` nobounce), NFT transfer `:67-81` (mode `128+32`, `0x18` bounceable)

**Description.** The three payouts (seller/royalty/marketplace) are **non-bounceable** and
queued *before* the **bounceable** NFT-transfer message, which carries the remaining balance
with `+32` (destroy-if-zero). Intra-transaction this is atomic and safe; the risk is
cross-transaction: if the NFT-transfer later **bounces** at the NFT contract, the payouts have
already settled irreversibly, the sale contract has self-destructed, and the bounced value
returns to a non-existent address → lost.

**Impact.** Buyer pays, everyone is paid, buyer receives no NFT and cannot recover — but only
if the NFT transfer fails at destination. In the normal flow the sale *is* the NFT owner
(init via `ownership_assigned`), so the transfer succeeds; realistic triggers are abnormal
states (e.g. a sale deployed pre-initialized without actually owning the NFT — see I-4).

**Remediation.** Ensure sales are only ever initialized via `ownership_assigned` (guaranteeing
ownership); consider not using `+32` self-destruct so a bounce can be handled; document that
pre-initialized deployment is unsafe.

---

### L-1 — ICO under-provisions the minted wallet
**Severity:** Low (example contract)
**File:** `ft/jetton-minter-ICO.fc:52-68`

**Description.** On an empty-body buy, the minter reserves `amount = 0.01 TON` for the mint
message and forwards it to the new jetton wallet. The wallet's `receive_tokens`
(`jetton-wallet.fc:124-126`) needs `min_tons_for_storage (0.01) + gas_consumption (0.015) ≈
0.025 TON`. Thus `msg_value` goes negative, the `excesses`/response is silently skipped
(`if (msg_value > 0)` is false), and the new wallet is left near-empty.

**Impact.** Buyers get their jettons, but the freshly created wallet may sit below the storage
reserve and no change is returned. Robustness/UX defect in demo code.

**Remediation.** Forward enough TON to cover the receiver's storage + gas (and to return
excess), or document the ICO as illustrative only.

---

### L-2 — `change owner` accepts `addr_none` → collection can be bricked
**Severity:** Low (owner footgun, not third-party exploitable)
**File:** `nft/nft-collection.fc:127-130`, `nft/nft-collection-editable.fc:127-131`

**Description.** `slice new_owner = in_msg_body~load_msg_addr();` is stored with no
non-`addr_none` / workchain check. Setting the owner to `addr_none` (or an unreachable
address) permanently disables every admin op — no `sender_address` can ever satisfy
`equal_slices(sender_address, owner_address)` again. There is no recovery path.

**Remediation.** Reject `addr_none` and/or `force_chain(new_owner)`; consider a two-step
ownership handover.

---

### L-3 — Item init owner not chain-validated
**Severity:** Low
**File:** `nft/nft-item.fc:120`, `nft/nft-item-editable-DRAFT.fc:151`

**Description.** Transfers validate the recipient chain (`force_chain`), but the initial owner
written by the collection at init is not. The collection could mint an item whose first owner
lives in a different workchain, deviating from the same-workchain invariant the transfer path
enforces.

**Remediation.** Optionally `force_chain` the owner in the init branch.

---

### L-4 — Editorship cannot be renounced
**Severity:** Low
**File:** `nft/nft-item-editable-DRAFT.fc:101-102`

**Description.** The only way to change the editor is `transfer_editorship`, which calls
`force_chain(new_editor_address)`; `parse_std_addr` throws on `addr_none`. So `editor_address`
can never be set to a null/unspendable value → content is forever mutable by *some* editor,
and (with H-1) a buyer can never obtain a guarantee that the content is frozen.

**Remediation.** Add an op to set the editor to `addr_none` (bypassing `force_chain`) to permanently
lock content / finalize the NFT.

---

### L-5 — `cancel` self-destructs before confirming NFT return
**Severity:** Low
**File:** `nft/nft-sale.fc:136-155`

**Description.** Same async-bounce shape as M-3: cancel sends the NFT back with mode `128+32`
(destroy) and returns immediately. If that transfer bounces, the contract is gone and the NFT
is stranded. Authorization itself is correct (`sender == nft_owner_address || sender ==
marketplace_address`, `:138`).

**Remediation.** As M-3.

---

### L-6 — Post-init `ownership_assigned` reverts and can strand an NFT
**Severity:** Low
**File:** `nft/nft-sale.fc:116-158`

**Description.** Once initialized, an incoming `op::ownership_assigned` (0x05138d91) matches no
handler and hits `throw(0xffff)` (`:158`). If a second NFT is ever sent to an already-initialized
sale, the notification reverts; depending on that NFT's bounce handling it can be left owned by
the sale with no way to act on it.

**Remediation.** In the initialized branch, explicitly accept-and-ignore `ownership_assigned`.

---

## 5. Informational / best-practice notes

- **I-1 — `jetton-minter-ICO.fc` is a public-mint demo.** No admin, no supply cap, no start/end,
  hard-coded 1:1 price. Anyone can mint by sending TON. This is intended example behavior but
  must never be used as a production minter.
- **I-2 — Marketplace centralization / no withdraw.** `nft-marketplace.fc` has a single owner key
  and no dedicated withdraw function; owner-key compromise gives full control (funds routable via
  op==1 `amount`/`state_init`). Trust note, not a code defect.
- **I-3 — Hard-coded workchain 0.** `nft-marketplace.fc:40` (`store_int(0, 8)`) and the
  `params.fc` `workchain() = 0` / `force_chain` design restrict operation to the basechain — a
  documented limitation, not a bug.
- **I-4 — Sale deployment integrity.** A sale deployed already-initialized without actually owning
  the NFT feeds M-3; deployment is owner/marketplace-controlled, so this is an operational note.
- **I-5 — `total_supply` integrity relies on the admin.** In `jetton-minter*.fc`, the minted amount
  credited to the wallet lives inside the admin-supplied `master_msg`, while `total_supply` is
  updated from a separately-parsed `jetton_amount`; the admin is trusted to keep them consistent.
- **I-6 — Batch-deploy guard is all-or-nothing.** `nft-collection*.fc:113` caps at 249 successful
  deploys (`counter >= 250` throw, after `counter += 1`) and reverts the whole batch beyond that —
  correct and DoS-resistant, but note the effective max is 249, not 250.
- **I-7 — Re-deploy of a minted index is a silent no-op with fee loss** (`nft-collection*.fc`):
  `item_index < next_item_index` is permitted; the deploy message to a live item is parsed as an op
  and bounces (minus fees). No corruption.
- **I-8 — Fixed fee/storage constants.** `min_tons_for_storage`, `gas_consumption`,
  `provide_address_gas_consumption`, `min_gas_amount` are hard-coded; a material change in TON
  pricing may under-provision. `fwd_fee` is a `× 3/2` heuristic that may under-cover very large
  `forward_payload` cells.
- **I-9 — Zero-amount transfers/burns** are accepted in the jetton wallet (no `amount > 0` check) —
  harmless spam potential only.
- **I-10 — Integration trust.** For both jettons and NFTs, a look-alike contract with attacker-chosen
  master/collection fields deploys at a *different* address; integrators must always verify a
  wallet/item address via the master/collection get-method before trusting it. Standard TON behavior.

---

## 6. Recommendations (priority order)

1. **Do not deploy `nft-item-editable-DRAFT.fc` as-is** — resolve H-1 (couple editor↔owner) and
   L-4 (allow editorship renouncement) and fully specify the editorship lifecycle first.
2. **Make royalty immutable or validated** (M-1); split royalty edits from content edits.
3. **Add the `fee + royalty ≤ full_price` invariant** at sale initialization (M-2).
4. **Validate admin/owner-change targets** — reject `addr_none`, apply `force_chain` (L-2, L-3).
5. **Harden sale finalization** against async NFT-transfer bounces (M-3, L-5, L-6).
6. **Treat `jetton-minter-ICO.fc` strictly as an example** (I-1) and fix its wallet provisioning
   (L-1) if it is ever adapted.
7. **Prefer the current upstream contracts** (`ton-blockchain/jetton-contract`,
   `ton-blockchain/nft-contract`) for any new deployment, as the README already recommends.

---

## 7. Disclaimer

This is a best-effort static security review of the provided source at commit `8b188f6`. It is
not a guarantee of the absence of vulnerabilities. No code was deployed or exploited on any
network. Severity ratings are qualitative and context-dependent. Findings and remediations should
be validated by the maintainers with on-chain sandbox tests before any production use.
