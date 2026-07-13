# Separate candidate reports

Each directory contains one candidate report and its own official-format self-check.
Every self-check concludes `DO NOT SEND!!!`; the table states the blocking reason.

| ID | Report pair | Blocking reason |
|---|---|---|
| H-1 | [`h-1-editor-role`](h-1-editor-role/) | Explicit draft/editor-role semantics; no authorization bypass |
| M-1 | [`m-1-royalty-mutation`](m-1-royalty-mutation/) | Only the trusted collection owner controls the mutation |
| M-2 | [`m-2-sale-fee-invariant`](m-2-sale-fee-invariant/) | Sale is explicitly an out-of-scope example; operator configuration only |
| M-3 | [`m-3-sale-transfer-bounce`](m-3-sale-transfer-bounce/) | Out-of-scope example and no realistic attacker-controlled failure path |
| L-1 | [`l-1-ico-provisioning`](l-1-ico-provisioning/) | ICO is explicitly an out-of-scope example |
| L-2 | [`l-2-owner-address`](l-2-owner-address/) | Trusted owner must deliberately surrender control |
| L-3 | [`l-3-init-workchain`](l-3-init-workchain/) | Trusted collection chooses the initial owner |
| L-4 | [`l-4-editor-renunciation`](l-4-editor-renunciation/) | Missing optional feature in a draft, not an attacker exploit |
| L-5 | [`l-5-cancel-bounce`](l-5-cancel-bounce/) | Out-of-scope example and no realistic attacker-controlled failure path |
| L-6 | [`l-6-second-nft`](l-6-second-nft/) | Out-of-scope example; requires sending an NFT to the wrong sale |
