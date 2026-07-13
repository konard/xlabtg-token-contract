# TON Bug Bounty Self-Check Report

## Short Assessment

DO NOT SEND!!!
Status: incorrect.
Confidence: 97.
Fit bug bounty confidence: 97.
Component: editable NFT collection.
Class: not attacker controlled.
Self-check report: reports/m-1-royalty-mutation/self-check-report.md.

## Repository State

- Analysis date UTC: 2026-07-13 15:00 UTC
- Input: `reports/m-1-royalty-mutation/bug-report.md`
- Bug bounty rules repository: https://github.com/ton-blockchain/bug-bounty
- Bug bounty rules commit: `fc351b9a114922ef5dd704ab53711f583df18df5`
- Repositories analyzed:
  - https://github.com/ton-blockchain/token-contract, branch `main`, commit `1182ad99413242f09925d50e70ccb7e0e09f94d4`, submodules not present
  - https://github.com/ton-blockchain/nft-contract, branch `main`, commit `0b493104cd547d0fd52b7e6fd3c046fc365fe3d4`, submodules not present
- Local modification warnings: audit branch modifications are not upstream evidence
- Fetch/build limitations: static analysis only; acton and acton skills not installed

## Scope Validation

- Target component: editable NFT collection
- In scope: yes
- Eligible category: no
- Redirect required: none
- Relevant exclusions or warnings: operator/owner-controlled input and behavior without an untrusted exploitation path are not accepted

## Technical Finding Summary

The owner can replace collection content and royalty parameters. This is a centralization
and integration-trust property, not an access-control vulnerability by an external attacker.

## Vulnerability Existence

- Exact files/functions: `nft/nft-collection-editable.fc`, op 4, `royalty_params`
- Verified code path: line 92 authenticates the collection owner before line 133 stores both cells
- Attacker-controlled input path: absent unless the attacker already controls the trusted owner key
- Assumptions: consumers may incorrectly assume royalty immutability
- Already fixed: no; identical code remains in latest repositories

## Reproducibility

- Reproduced: partially
- Reproduction method: static
- Reproduction confidence: 100
- Missing reproduction evidence: no external attacker path or concrete downstream fund impact
- Live-target testing avoided: yes, forbidden and unnecessary

## Bug Bounty Eligibility

- Technical validity: invalid as an external vulnerability
- Bounty eligibility: not eligible
- Realistic attacker prerequisites: no; trusted owner privilege is required
- Security impact: owner can exercise the mutability explicitly granted by the editable contract
- Low-priority notes: integration documentation could improve

## Severity and Claim Validation

- Claimed impact/severity: Medium, royalty manipulation and getter denial of service
- Validated impact: trusted owner can write malformed or surprising royalty state
- Overclaiming or downgrade notes: self-inflicted owner configuration is not attacker controlled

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

The claim omits that all mutation paths are behind the collection-owner authentication at
line 92 and turns a trusted-role design choice into an attacker finding.

## Final Verdict

Final verdict: REJECTED

Detailed reasoning: No untrusted sender can reach the mutation. The report demonstrates an
owner footgun and mutable economic policy, not a bounty-eligible privilege bypass.

Submission guidance: do not send; document or harden the owner policy separately.

Note: This self-check is not an official TON triage decision and does not guarantee a bounty. Invalid or low-quality reports may reduce reviewer trust and review priority.
