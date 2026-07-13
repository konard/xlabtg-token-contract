# TON Security Bug Report — L-5

## Summary

The example sale's cancel path sends the NFT transfer with carry-all-balance and
destroy-if-zero. The candidate claims a later bounce could leave the NFT owned by a deleted
sale contract.

- Claimed severity: Low
- Affected commit: `1182ad99413242f09925d50e70ccb7e0e09f94d4`
- Evidence: `nft/nft-sale.fc:136-155`

## Prerequisites, result, and impact

An authorized seller/marketplace cancels, and the NFT transfer must then fail despite the
sale being the verified owner in the normal initialization flow. No realistic untrusted
trigger or local trace was identified. Retaining state for bounce handling is a possible
hardening design. No live target was used.
