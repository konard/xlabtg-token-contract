# TON Security Bug Report — L-3

## Summary

NFT transfer validates the recipient workchain, but initial NFT setup stores the
collection-supplied owner without calling `force_chain`.

- Claimed severity: Low
- Affected commit: `1182ad99413242f09925d50e70ccb7e0e09f94d4`
- Evidence: `nft/nft-item.fc:66-69,118-123`; editable draft equivalent

## Prerequisites, result, and impact

The trusted collection must initialize its own item with a cross-workchain owner. This can
create behavior inconsistent with later transfers, but an untrusted sender cannot initialize
the item. Validate the initial address if same-workchain ownership is a required policy. No
live target was used.
