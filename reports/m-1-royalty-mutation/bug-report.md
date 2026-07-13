# TON Security Bug Report — M-1

## Summary

The owner-only `change content` operation in `nft/nft-collection-editable.fc` replaces
both content and the royalty cell without validating its encoding or rate.

- Claimed severity: Medium
- Affected component: editable NFT collection
- Affected commit: `1182ad99413242f09925d50e70ccb7e0e09f94d4`
- Affected functions: op 4 handler, `royalty_params`, `send_royalty_params`
- Evidence: `nft/nft-collection-editable.fc:87-92,132-135,153-157`

## Prerequisites and trigger

The actor must control the collection owner address. It submits op 4 with an arbitrary
royalty cell, potentially encoding a factor above the base or malformed data.

## Expected and actual result

The candidate report expected immutable or bounded royalty settings. The editable
collection intentionally lets its owner replace the royalty cell verbatim.

## Impact and remediation

An owner can change royalty economics or make royalty parsing fail. Consumers should treat
an editable collection as owner-controlled. A stricter design could validate the cell and
bound the factor. This is source-level evidence; no live target was used.
