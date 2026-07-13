# Security audit index — `xlabtg/token-contract`

**Review date:** 2026-07-13

**Target commit:** `1182ad99413242f09925d50e70ccb7e0e09f94d4` (`main`)

**Rules commit:** `fc351b9a114922ef5dd704ab53711f583df18df5`

**Related issue:** [xlabtg/token-contract#1](https://github.com/xlabtg/token-contract/issues/1)

This index records a static review of all FunC sources in the repository. In accordance
with the current TON Bug Bounty rules, every candidate finding is kept in its own
directory as exactly two submission artifacts:

- `bug-report.md` — the original candidate report;
- `self-check-report.md` — the required official TON self-check result.

The current rules explicitly say that sale, ICO, and other supplementary contracts in
this repository are examples and are out of scope. They also exclude draft/preliminary
implementations. The remaining collection/item candidates require owner or collection
authority and do not give an untrusted attacker a privilege boundary to cross. Therefore
none of the reviewed candidates is ready for submission to `@ton_bugs_bot`.

## Candidate reports

| ID | Candidate | Self-check status | Verdict |
|---|---|---|---|
| H-1 | Editable NFT editor remains independent of owner | incorrect | REJECTED |
| M-1 | Collection owner can mutate royalty parameters | incorrect | REJECTED |
| M-2 | Misconfigured example sale can fail price arithmetic | out-of-scope but technically valid | REJECTED |
| M-3 | Example sale assumes successful asynchronous NFT transfer | incorrect | REJECTED |
| L-1 | Example ICO under-provisions a newly deployed wallet | out-of-scope but technically valid | REJECTED |
| L-2 | Collection owner can assign an unusable successor | incorrect | REJECTED |
| L-3 | Collection can initialize an NFT with a cross-workchain owner | incorrect | REJECTED |
| L-4 | Draft editable NFT has no explicit editorship renunciation | incorrect | REJECTED |
| L-5 | Example sale cancel assumes successful NFT return | incorrect | REJECTED |
| L-6 | Example sale rejects a second NFT notification | incorrect | REJECTED |

See [`reports/README.md`](reports/README.md) for links and concise reasons.

## Verified security properties

The review did not identify a submission-ready vulnerability in the production Jetton
wallet/minter or base NFT item/collection contracts. In particular:

- Jetton transfers and burns require the wallet owner; incoming transfers authenticate
  either the master or the deterministic sender wallet.
- Jetton bounce handling restores balances for failed internal transfers and burn
  notifications.
- Minter administration is sender-authenticated, and burn notifications authenticate
  the deterministic wallet address.
- NFT initialization is one-shot and collection-gated; subsequent transfers require the
  current owner and enforce the configured workchain.
- Collection mutation and minting operations require the collection owner.

These checks are negative audit evidence, not a guarantee that no vulnerability exists.

## Method and limitations

The audit covered every `.fc` source using code-path review, trust-boundary analysis,
message authorization checks, arithmetic review, and comparison with the current default
branches of `ton-blockchain/token-contract`, `ton-blockchain/nft-contract`, and
`ton-blockchain/jetton-contract`. The audited source is identical to the latest
`ton-blockchain/token-contract` commit above.

No exploit was run against mainnet or testnet. No submission-ready candidate remained
after self-check, so no live-target or local exploit execution was appropriate. `acton`
and the acton skills were not installed in this environment; the official self-check
recommends installing them for any future smart-contract submission.
