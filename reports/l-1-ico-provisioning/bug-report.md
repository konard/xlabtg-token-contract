# TON Security Bug Report — L-1

## Summary

The example ICO forwards `0.01 TON` to the newly deployed jetton wallet while the wallet's
receiver accounts for `0.01 TON` storage plus `0.015 TON` gas. The token credit can succeed,
but no positive excess remains for a response and the wallet is poorly provisioned.

- Claimed severity: Low
- Affected commit: `1182ad99413242f09925d50e70ccb7e0e09f94d4`
- Affected functions: ICO empty-body purchase, wallet `receive_tokens`
- Evidence: `ft/jetton-minter-ICO.fc:50-69`, `ft/jetton-wallet.fc:124-149`

## Prerequisites, result, and impact

Any user invokes the intended public-mint demo. The wallet receives tokens, but the response
path is skipped after fee/storage accounting. Forward enough TON and document the example's
economics. No live target was used.
