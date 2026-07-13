# TON Bug Bounty Self-Check Report

## Short Assessment

DO NOT SEND!!!
Status: out-of-scope but technically valid.
Confidence: 100.
Fit bug bounty confidence: 100.
Component: Jetton ICO example.
Class: out-of-scope unsupported component.
Self-check report: reports/l-1-ico-provisioning/self-check-report.md.

## Repository State

- Analysis date UTC: 2026-07-13 15:00 UTC
- Input: `reports/l-1-ico-provisioning/bug-report.md`
- Bug bounty rules repository: https://github.com/ton-blockchain/bug-bounty
- Bug bounty rules commit: `fc351b9a114922ef5dd704ab53711f583df18df5`
- Repositories analyzed:
  - https://github.com/ton-blockchain/token-contract, branch `main`, commit `1182ad99413242f09925d50e70ccb7e0e09f94d4`, submodules not present
  - https://github.com/ton-blockchain/jetton-contract, branch `main`, commit `d55f228edb0eb477cb4845d67e0dacc6489c6b57`, submodules not present
- Local modification warnings: audit branch modifications are not upstream evidence
- Fetch/build limitations: static analysis only; acton and acton skills not installed

## Scope Validation

- Target component: `jetton-minter-ICO.fc`
- In scope: no
- Eligible category: no
- Redirect required: none
- Relevant exclusions or warnings: ICO and supplementary contracts are explicitly examples and out of scope

## Technical Finding Summary

The demo's forwarded value is below the receiver's nominal storage-plus-gas constants, so
the response/excess path is not funded as a production purchase flow would expect.

## Vulnerability Existence

- Exact files/functions: ICO purchase branch and wallet `receive_tokens`
- Verified code path: `0.01 TON - 0.01 TON - 0.015 TON` is non-positive before response handling
- Attacker-controlled input path: public purchase reaches it, but it harms only the caller's expected demo behavior
- Assumptions: fixed gas constants accurately describe the execution budget
- Already fixed: no

## Reproducibility

- Reproduced: partially
- Reproduction method: static
- Reproduction confidence: 95
- Missing reproduction evidence: local sandbox balance trace
- Live-target testing avoided: yes, forbidden

## Bug Bounty Eligibility

- Technical validity: valid
- Bounty eligibility: not eligible
- Realistic attacker prerequisites: no external victim attack path
- Security impact: demo wallet provisioning/response defect; tokens are still credited
- Low-priority notes: no theft or critical service impact

## Severity and Claim Validation

- Claimed impact/severity: Low
- Validated impact: low robustness defect in an excluded demo
- Overclaiming or downgrade notes: none beyond bounty eligibility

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
- Proof of concept or evidence: present (source arithmetic)
- Security impact: present
- Suggested remediation: present
- Environment details: missing

## Common Error Scan

The candidate correctly notes a defect but overlooks the express ICO-example exclusion and
does not demonstrate theft or a third-party victim.

## Final Verdict

Final verdict: REJECTED

Detailed reasoning: Technically plausible provisioning issue, but the exact component is
explicitly out of scope and the impact is limited to example behavior.

Submission guidance: do not send; retain as example-code maintenance feedback.

Note: This self-check is not an official TON triage decision and does not guarantee a bounty. Invalid or low-quality reports may reduce reviewer trust and review priority.
