# TON Security Bug Report — L-6

## Summary

Once initialized, the example sale has no handler for another `ownership_assigned` message,
so it throws on that notification. The candidate claims an NFT sent to the wrong existing
sale could remain owned by it.

- Claimed severity: Low
- Affected commit: `1182ad99413242f09925d50e70ccb7e0e09f94d4`
- Evidence: `nft/nft-sale.fc:96-158`

## Prerequisites, result, and impact

Someone must transfer a second, unrelated NFT to an address-specific sale. That NFT's own
transfer semantics and notification behavior determine the result; the report contains no
local trace proving permanent stranding. An explicit rejection/return handler could harden
the example. No live target was used.
