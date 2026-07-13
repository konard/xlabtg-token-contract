# TON Bug Bounty Self-Check Report

## Short Assessment

DO NOT SEND!!!
Status: incorrect.
Confidence: 99.
Fit bug bounty confidence: 100.
Component: NFT sale example.
Class: out-of-scope known peculiarity.
Self-check report: reports/l-5-cancel-bounce/self-check-report.md.

## Repository State

- Analysis date UTC: 2026-07-13 15:00 UTC
- Input: `reports/l-5-cancel-bounce/bug-report.md`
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
- Relevant exclusions or warnings: sale examples are explicitly out of scope; asynchronous behavior alone is not accepted

## Technical Finding Summary

The report assumes an owner-authorized standard NFT transfer fails after normal sale
initialization but supplies no reachable reason or attacker control for that failure.

## Vulnerability Existence

- Exact files/functions: sale op 3 cancel branch
- Verified code path: only seller/marketplace can cancel; normal initialization demonstrates sale ownership
- Attacker-controlled input path: absent
- Assumptions: downstream transfer fails for an unspecified reason
- Already fixed: no verified issue exists

## Reproducibility

- Reproduced: no
- Reproduction method: static
- Reproduction confidence: 98
- Missing reproduction evidence: realistic failure trigger and local transaction trace
- Live-target testing avoided: yes, forbidden

## Bug Bounty Eligibility

- Technical validity: invalid
- Bounty eligibility: not eligible
- Realistic attacker prerequisites: no
- Security impact: theoretical stranding only
- Low-priority notes: none

## Severity and Claim Validation

- Claimed impact/severity: Low NFT stranding
- Validated impact: none in demonstrated normal flow
- Overclaiming or downgrade notes: hypothetical asynchronous failure is treated as an exploit

## Report Completeness Check

- Title: present
- Summary: present
- Affected component: present
- Affected commit: present
- Affected files/functions: present
- Attack prerequisites: present
- Trigger conditions: missing
- Reproduction steps: missing
- Expected result: present
- Actual result: missing
- Proof of concept or evidence: missing
- Security impact: inferred
- Suggested remediation: present
- Environment details: missing

## Common Error Scan

Out-of-scope example, known asynchronous semantics, no attacker-controlled trigger, and no
reproduction.

## Final Verdict

Final verdict: REJECTED

Detailed reasoning: The candidate neither establishes a failing destination path nor an
attacker-controlled trigger, and the contract is expressly excluded.

Submission guidance: do not send.

Note: This self-check is not an official TON triage decision and does not guarantee a bounty. Invalid or low-quality reports may reduce reviewer trust and review priority.
