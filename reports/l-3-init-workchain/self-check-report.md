# TON Bug Bounty Self-Check Report

## Short Assessment

DO NOT SEND!!!
Status: incorrect.
Confidence: 99.
Fit bug bounty confidence: 99.
Component: NFT item initialization.
Class: not attacker controlled.
Self-check report: reports/l-3-init-workchain/self-check-report.md.

## Repository State

- Analysis date UTC: 2026-07-13 15:00 UTC
- Input: `reports/l-3-init-workchain/bug-report.md`
- Bug bounty rules repository: https://github.com/ton-blockchain/bug-bounty
- Bug bounty rules commit: `fc351b9a114922ef5dd704ab53711f583df18df5`
- Repositories analyzed:
  - https://github.com/ton-blockchain/token-contract, branch `main`, commit `1182ad99413242f09925d50e70ccb7e0e09f94d4`, submodules not present
  - https://github.com/ton-blockchain/nft-contract, branch `main`, commit `0b493104cd547d0fd52b7e6fd3c046fc365fe3d4`, submodules not present
- Local modification warnings: audit branch modifications are not upstream evidence
- Fetch/build limitations: static analysis only; acton and acton skills not installed

## Scope Validation

- Target component: base NFT item
- In scope: yes
- Eligible category: no
- Redirect required: none
- Relevant exclusions or warnings: the only initializer is the trusted collection

## Technical Finding Summary

The collection can choose an initial owner outside the workchain policy applied to later
transfers. This is collection-controlled mint policy, not an external privilege bypass.

## Vulnerability Existence

- Exact files/functions: `nft-item.fc` initialization branch; editable draft equivalent
- Verified code path: collection address is authenticated before owner data is stored
- Attacker-controlled input path: absent unless collection itself is malicious/compromised
- Assumptions: cross-workchain initial ownership causes material harm
- Already fixed: no

## Reproducibility

- Reproduced: partially
- Reproduction method: static
- Reproduction confidence: 100
- Missing reproduction evidence: concrete impact and external attacker path
- Live-target testing avoided: yes, forbidden

## Bug Bounty Eligibility

- Technical validity: invalid as a vulnerability
- Bounty eligibility: not eligible
- Realistic attacker prerequisites: no
- Security impact: trusted collection can create an item under its chosen ownership policy
- Low-priority notes: consistency hardening only

## Severity and Claim Validation

- Claimed impact/severity: Low
- Validated impact: no external security impact
- Overclaiming or downgrade notes: attacker control and concrete loss are absent

## Report Completeness Check

- Title: present
- Summary: present
- Affected component: present
- Affected commit: present
- Affected files/functions: present
- Attack prerequisites: present
- Trigger conditions: present
- Reproduction steps: present
- Expected result: present
- Actual result: present
- Proof of concept or evidence: present (source-level)
- Security impact: missing
- Suggested remediation: present
- Environment details: missing

## Common Error Scan

Trusted collection input is presented as attacker input, and no fund loss or permanent
unavailability is demonstrated.

## Final Verdict

Final verdict: REJECTED

Detailed reasoning: Initialization is one-shot and collection-authenticated. A malicious
collection choosing its own initial owner does not cross a security boundary.

Submission guidance: do not send.

Note: This self-check is not an official TON triage decision and does not guarantee a bounty. Invalid or low-quality reports may reduce reviewer trust and review priority.
