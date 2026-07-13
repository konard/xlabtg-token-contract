# TON Bug Bounty Self-Check Report

## Short Assessment

DO NOT SEND!!!
Status: incorrect.
Confidence: 100.
Fit bug bounty confidence: 99.
Component: NFT collection ownership transfer.
Class: not attacker controlled.
Self-check report: reports/l-2-owner-address/self-check-report.md.

## Repository State

- Analysis date UTC: 2026-07-13 15:00 UTC
- Input: `reports/l-2-owner-address/bug-report.md`
- Bug bounty rules repository: https://github.com/ton-blockchain/bug-bounty
- Bug bounty rules commit: `fc351b9a114922ef5dd704ab53711f583df18df5`
- Repositories analyzed:
  - https://github.com/ton-blockchain/token-contract, branch `main`, commit `1182ad99413242f09925d50e70ccb7e0e09f94d4`, submodules not present
  - https://github.com/ton-blockchain/nft-contract, branch `main`, commit `0b493104cd547d0fd52b7e6fd3c046fc365fe3d4`, submodules not present
- Local modification warnings: audit branch modifications are not upstream evidence
- Fetch/build limitations: static analysis only; acton and acton skills not installed

## Scope Validation

- Target component: NFT collection
- In scope: yes
- Eligible category: no
- Redirect required: none
- Relevant exclusions or warnings: trusted owner/operator input is not attacker controlled

## Technical Finding Summary

An authenticated owner can intentionally relinquish control to an unusable address. This is
an irreversible administration choice/footgun, not an untrusted denial of service.

## Vulnerability Existence

- Exact files/functions: both collection op 3 handlers
- Verified code path: line 92 authenticates owner before parsing and storing the successor
- Attacker-controlled input path: absent without owner-key control
- Assumptions: assigning `addr_none` is unintended rather than renunciation
- Already fixed: no; identical behavior remains current

## Reproducibility

- Reproduced: partially
- Reproduction method: static
- Reproduction confidence: 100
- Missing reproduction evidence: none material to the rejected verdict
- Live-target testing avoided: yes, forbidden and unnecessary

## Bug Bounty Eligibility

- Technical validity: invalid as a vulnerability
- Bounty eligibility: not eligible
- Realistic attacker prerequisites: no
- Security impact: self-inflicted permanent loss of administrative control
- Low-priority notes: optional API hardening only

## Severity and Claim Validation

- Claimed impact/severity: Low permanent denial of service
- Validated impact: intentional trusted-owner state transition
- Overclaiming or downgrade notes: no external attacker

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

The candidate calls a fully authenticated owner decision an access-control or denial-of-service
vulnerability and does not show an untrusted input path.

## Final Verdict

Final verdict: REJECTED

Detailed reasoning: Only the current collection owner can choose the successor. The bounty
rules reject issues whose trigger is trusted/operator-controlled.

Submission guidance: do not send; consider only as defensive API hardening.

Note: This self-check is not an official TON triage decision and does not guarantee a bounty. Invalid or low-quality reports may reduce reviewer trust and review priority.
