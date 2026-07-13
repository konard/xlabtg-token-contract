# TON Security Bug Report — M-2

## Summary

The example `nft-sale.fc` does not require `marketplace_fee + royalty_amount <=
full_price`. A deployment violating that invariant can make the seller payout passed to
`store_coins` negative and prevent purchases.

- Claimed severity: Medium
- Affected commit: `1182ad99413242f09925d50e70ccb7e0e09f94d4`
- Affected function: `buy`
- Evidence: `nft/nft-sale.fc:36-47`

## Prerequisites and trigger

The marketplace/operator must deploy a sale with inconsistent trusted configuration. A
buyer then sends at least `full_price + min_gas_amount`.

## Expected and actual result

Expected: initialization rejects fees above price. Actual: the failure occurs while
serializing a negative seller payout; the purchase transaction aborts.

## Impact and remediation

The configured sale cannot complete until its authorized owner/marketplace cancels it. The
buyer does not lose the purchase value in the compute-phase failure. Validate the invariant
at deployment. No live target was used.
