# TON Bug Bounty Self-Check Report

## Short Assessment

DO NOT SEND!!!
Status: incorrect.
Confidence: 99.
Fit bug bounty confidence: 100.
Component: NFT sale example.
Class: out-of-scope known peculiarity.
Self-check report: reports/m-3-sale-transfer-bounce/self-check-report.md.

## Repository State

- Analysis date UTC: 2026-07-13 15:00 UTC
- Input: `reports/m-3-sale-transfer-bounce/bug-report.md`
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
- Relevant exclusions or warnings: sale examples are explicitly out of scope; rules reject reports that treat documented TON asynchronous behavior as a vulnerability

## Technical Finding Summary

Cross-contract transactions are not atomic, but the normal initialization path proves that
the sale owns the NFT before accepting purchases. No attacker-controlled reason for the NFT
transfer to fail was demonstrated.

## Vulnerability Existence

- Exact files/functions: `nft/nft-sale.fc`, initialization branch and `buy`
- Verified code path: initialization accepts `ownership_assigned` only from the stored NFT; purchase then sends a standard owner-authorized transfer
- Attacker-controlled input path: absent
- Assumptions: requires abnormal preinitialized deployment or unrelated NFT failure
- Already fixed: no; no verified vulnerability exists

## Reproducibility

- Reproduced: no
- Reproduction method: static
- Reproduction confidence: 98
- Missing reproduction evidence: realistic failing destination path and local trace
- Live-target testing avoided: yes, forbidden

## Bug Bounty Eligibility

- Technical validity: invalid
- Bounty eligibility: not eligible
- Realistic attacker prerequisites: no
- Security impact: theoretical abnormal-state loss only
- Low-priority notes: none

## Severity and Claim Validation

- Claimed impact/severity: Medium fund loss
- Validated impact: none in the normal verified flow
- Overclaiming or downgrade notes: assumes non-atomicity itself is a vulnerability and invents an abnormal state

## Report Completeness Check

- Title: present
- Summary: present
- Affected component: present
- Affected commit: present
- Affected files/functions: present
- Attack prerequisites: present
- Trigger conditions: present
- Reproduction steps: missing
- Expected result: present
- Actual result: missing
- Proof of concept or evidence: missing
- Security impact: inferred
- Suggested remediation: present
- Environment details: missing

## Common Error Scan

Known asynchronous semantics, out-of-scope example, unsupported abnormal state, and no
attacker-controlled failure path or reproduction.

## Final Verdict

Final verdict: REJECTED

Detailed reasoning: Normal initialization establishes ownership, while the claimed failure
requires an unverified abnormal deployment. The component is explicitly out of scope.

Submission guidance: do not send.

Note: This self-check is not an official TON triage decision and does not guarantee a bounty. Invalid or low-quality reports may reduce reviewer trust and review priority.
