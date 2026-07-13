# TON Security Bug Report — H-1

## Summary

`nft/nft-item-editable-DRAFT.fc` stores ownership and editorship as independent roles.
After an ownership transfer, the editor can still replace the NFT content.

- Claimed severity: High
- Affected component: editable NFT draft
- Affected commit: `1182ad99413242f09925d50e70ccb7e0e09f94d4`
- Affected functions: `transfer_ownership`, `edit_content`
- Evidence: `nft/nft-item-editable-DRAFT.fc:67-96,170-174`

## Prerequisites and trigger

The actor must already be the stored editor. The owner transfers the NFT to another
address, after which the editor submits `op::edit_content` with replacement content.

## Expected and actual result

The candidate report expected editorship to follow ownership. The contract instead keeps
the explicitly separate editor role and authorizes that role to edit content.

## Impact and remediation

A buyer who assumes ownership implies immutability can receive an NFT whose content remains
editable. A design choosing owner-bound content could transfer editorship with ownership or
expose a permanent lock operation. This is a source-level scenario; no live target was used.
