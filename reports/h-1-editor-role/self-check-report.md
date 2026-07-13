# TON Bug Bounty Self-Check Report

## Short Assessment

DO NOT SEND!!!
Status: incorrect.
Confidence: 98.
Fit bug bounty confidence: 98.
Component: preliminary editable NFT item.
Class: out-of-scope unsupported component.
Self-check report: reports/h-1-editor-role/self-check-report.md.

## Repository State

- Analysis date UTC: 2026-07-13 15:00 UTC
- Input: `reports/h-1-editor-role/bug-report.md`
- Bug bounty rules repository: https://github.com/ton-blockchain/bug-bounty
- Bug bounty rules commit: `fc351b9a114922ef5dd704ab53711f583df18df5`
- Repositories analyzed:
  - https://github.com/ton-blockchain/token-contract, branch `main`, commit `1182ad99413242f09925d50e70ccb7e0e09f94d4`, submodules not present
  - https://github.com/ton-blockchain/nft-contract, branch `main`, commit `0b493104cd547d0fd52b7e6fd3c046fc365fe3d4`, submodules not present
- Local modification warnings: audit branch modifications are not used as upstream evidence
- Fetch/build limitations: static analysis only; acton and acton skills not installed

## Scope Validation

- Target component: `nft-item-editable-DRAFT.fc`
- In scope: no
- Eligible category: no
- Redirect required: none
- Relevant exclusions or warnings: rules exclude stubs/preliminary implementations; filename explicitly says `DRAFT`

## Technical Finding Summary

The contract intentionally models editor and owner as distinct roles. An authorized editor
retaining edit rights after sale is counterintuitive for an immutable NFT, but it is not an
authorization bypass in this editable draft.

## Vulnerability Existence

- Exact files/functions: `nft/nft-item-editable-DRAFT.fc`, `transfer_ownership`, `transfer_editorship`, `edit_content`
- Verified code path: ownership transfer preserves `editor_address`; edits require that exact address
- Attacker-controlled input path: only a previously authorized editor can trigger the behavior
- Assumptions: the claim assumes editorship should follow ownership, contrary to the explicit role design
- Already fixed: no; unchanged in latest source because this is intended draft behavior

## Reproducibility

- Reproduced: partially
- Reproduction method: static
- Reproduction confidence: 100
- Missing reproduction evidence: no local emulator trace; no evidence of an authorization bypass
- Live-target testing avoided: yes, forbidden and unnecessary

## Bug Bounty Eligibility

- Technical validity: invalid as a vulnerability
- Bounty eligibility: not eligible
- Realistic attacker prerequisites: no; actor must already hold the editor privilege
- Security impact: disclosed editability/trust risk only
- Low-priority notes: none

## Severity and Claim Validation

- Claimed impact/severity: High, post-sale content tampering
- Validated impact: authorized editor changes editable content
- Overclaiming or downgrade notes: no privilege boundary is crossed; draft component is excluded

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

The report treats documented role semantics as improper access control and targets a draft
implementation. It does not show an untrusted party becoming editor or bypassing the check.

## Final Verdict

Final verdict: REJECTED

Detailed reasoning: The code does what the separate editor role specifies, only the editor can
invoke it, and current rules exclude preliminary implementations.

Submission guidance: do not send; document the trust model for users instead.

Note: This self-check is not an official TON triage decision and does not guarantee a bounty. Invalid or low-quality reports may reduce reviewer trust and review priority.
