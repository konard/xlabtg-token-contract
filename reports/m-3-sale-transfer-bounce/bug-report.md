# TON Security Bug Report — M-3

## Summary

The example sale queues non-bounceable payouts and then a bounceable NFT transfer carrying
the remaining balance with destroy-if-zero. If the later NFT transaction fails, payouts
cannot be rolled back across TON's asynchronous transaction boundary.

- Claimed severity: Medium
- Affected commit: `1182ad99413242f09925d50e70ccb7e0e09f94d4`
- Affected function: `buy`
- Evidence: `nft/nft-sale.fc:41-81`

## Prerequisites and trigger

The sale must be initialized yet not be able to transfer the specified NFT. In the normal
flow, the NFT itself initializes the sale only after ownership has transferred to it.

## Expected and actual result

The candidate expected atomic settlement across contracts. TON transactions are
asynchronous; downstream execution cannot roll back prior successful transactions.

## Impact and remediation

Only an abnormal/operator-created state was identified. A hardened design could retain the
sale until completion and handle a bounce. No live target was used.
