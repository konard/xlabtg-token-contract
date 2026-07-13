# TON Security Bug Report — L-4

## Summary

The draft editable NFT's `transfer_editorship` applies `force_chain`, so the editor cannot
use `addr_none` as an explicit permanent renunciation value.

- Claimed severity: Low
- Affected commit: `1182ad99413242f09925d50e70ccb7e0e09f94d4`
- Evidence: `nft/nft-item-editable-DRAFT.fc:98-127`

## Prerequisites, result, and impact

The current editor attempts to finalize an editable NFT. The contract provides role transfer,
not an explicit finalization feature. A production design could add a lock/renounce operation.
No untrusted exploit or live target is involved.
