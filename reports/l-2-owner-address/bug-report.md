# TON Security Bug Report — L-2

## Summary

The owner-only op 3 in both NFT collection variants stores any parsed `MsgAddress`, including
`addr_none`. Choosing an unusable successor can permanently remove collection administration.

- Claimed severity: Low
- Affected commit: `1182ad99413242f09925d50e70ccb7e0e09f94d4`
- Evidence: `nft/nft-collection.fc:92,127-130` and editable equivalent

## Prerequisites, result, and impact

The trusted owner must deliberately send op 3 with an unusable address. Future owner checks
cannot succeed. A stricter contract could reject `addr_none` or implement two-step handover.
No untrusted exploit or live target is involved.
