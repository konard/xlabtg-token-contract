# TON Bug Bounty Self-Check Report

## Short Assessment

DO NOT SEND!!!
Status: incorrect.
Confidence: 98.
Fit bug bounty confidence: 100.
Component: NFT sale example.
Class: SDK misuse.
Self-check report: reports/l-6-second-nft/self-check-report.md.

## Repository State

- Analysis date UTC: 2026-07-13 15:00 UTC
- Input: `reports/l-6-second-nft/bug-report.md`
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
- Relevant exclusions or warnings: sale examples are explicitly out of scope; misuse by sending an unrelated asset to the wrong contract is not a demonstrated protocol exploit

## Technical Finding Summary

An address-specific sale does not accept a second initialization notification. The report
does not establish that an untrusted actor can force another owner's NFT into that state or
that the standard transfer permanently strands it.

## Vulnerability Existence

- Exact files/functions: initialized `recv_internal` dispatch
- Verified code path: unrecognized op throws
- Attacker-controlled input path: sender controls only an NFT they can transfer; no third-party victim path shown
- Assumptions: sending to a wrong recipient should be recoverable and notification failure cannot revert the transfer
- Already fixed: no

## Reproducibility

- Reproduced: no
- Reproduction method: static
- Reproduction confidence: 90
- Missing reproduction evidence: local NFT transfer trace and permanent-impact proof
- Live-target testing avoided: yes, forbidden

## Bug Bounty Eligibility

- Technical validity: invalid
- Bounty eligibility: not eligible
- Realistic attacker prerequisites: no victim scenario demonstrated
- Security impact: possible sender-inflicted asset misuse, unverified
- Low-priority notes: explicit op handling could improve clarity

## Severity and Claim Validation

- Claimed impact/severity: Low NFT stranding
- Validated impact: unknown; report proves only that the notification handler throws
- Overclaiming or downgrade notes: downstream ownership consequence was inferred without a trace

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

The claim extrapolates permanent asset loss from a notification exception without executing
the NFT's full transfer path; it also targets an explicitly excluded sale example.

## Final Verdict

Final verdict: REJECTED

Detailed reasoning: Only self-inflicted wrong-recipient behavior is proposed, permanent loss
is unproven, and sale examples are outside the bounty scope.

Submission guidance: do not send.

Note: This self-check is not an official TON triage decision and does not guarantee a bounty. Invalid or low-quality reports may reduce reviewer trust and review priority.
