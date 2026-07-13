# TON Bug Bounty Self-Check Report

## Short Assessment

DO NOT SEND!!!
Status: out-of-scope but technically valid.
Confidence: 100.
Fit bug bounty confidence: 100.
Component: NFT sale example.
Class: configuration-only issue.
Self-check report: reports/m-2-sale-fee-invariant/self-check-report.md.

## Repository State

- Analysis date UTC: 2026-07-13 15:00 UTC
- Input: `reports/m-2-sale-fee-invariant/bug-report.md`
- Bug bounty rules repository: https://github.com/ton-blockchain/bug-bounty
- Bug bounty rules commit: `fc351b9a114922ef5dd704ab53711f583df18df5`
- Repositories analyzed:
  - https://github.com/ton-blockchain/token-contract, branch `main`, commit `1182ad99413242f09925d50e70ccb7e0e09f94d4`, submodules not present
- Local modification warnings: audit branch modifications are not upstream evidence
- Fetch/build limitations: static analysis only; acton and acton skills not installed

## Scope Validation

- Target component: `nft-sale.fc`
- In scope: no
- Eligible category: no
- Redirect required: none
- Relevant exclusions or warnings: current rules explicitly state that sale contracts in this repository are examples and out of scope

## Technical Finding Summary

An operator can deploy an internally inconsistent example sale, causing its own purchases
to fail during computation.

## Vulnerability Existence

- Exact files/functions: `nft/nft-sale.fc`, `buy`
- Verified code path: seller payout subtracts both fees without a prior invariant
- Attacker-controlled input path: configuration is supplied by the trusted deployer, not a buyer
- Assumptions: pre-existing balance does not cover the configured deficit
- Already fixed: no

## Reproducibility

- Reproduced: partially
- Reproduction method: static
- Reproduction confidence: 95
- Missing reproduction evidence: local emulator trace; exact deployment builder is outside this repository
- Live-target testing avoided: yes, forbidden and unnecessary

## Bug Bounty Eligibility

- Technical validity: valid
- Bounty eligibility: not eligible
- Realistic attacker prerequisites: no
- Security impact: operator-created sale denial of service; authorized cancel remains available
- Low-priority notes: buyer value is not shown stolen

## Severity and Claim Validation

- Claimed impact/severity: Medium denial of service
- Validated impact: configuration error prevents purchase
- Overclaiming or downgrade notes: example contract and trusted configuration only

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
- Security impact: present
- Suggested remediation: present
- Environment details: missing

## Common Error Scan

The original severity overlooks the explicit example exclusion, trusted configuration, and
the authorized cancellation path.

## Final Verdict

Final verdict: REJECTED

Detailed reasoning: The arithmetic weakness exists, but the bounty rules explicitly exclude
this sale example and no untrusted party chooses the invalid fees.

Submission guidance: do not send; use it only as maintainability feedback.

Note: This self-check is not an official TON triage decision and does not guarantee a bounty. Invalid or low-quality reports may reduce reviewer trust and review priority.
