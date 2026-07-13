#!/usr/bin/env bash
set -euo pipefail

expected_ids=(
  h-1-editor-role
  m-1-royalty-mutation
  m-2-sale-fee-invariant
  m-3-sale-transfer-bounce
  l-1-ico-provisioning
  l-2-owner-address
  l-3-init-workchain
  l-4-editor-renunciation
  l-5-cancel-bounce
  l-6-second-nft
)

for id in "${expected_ids[@]}"; do
  directory="reports/$id"
  test -f "$directory/bug-report.md"
  test -f "$directory/self-check-report.md"
  test "$(find "$directory" -maxdepth 1 -type f | wc -l)" -eq 2
  grep -q '^# TON Security Bug Report' "$directory/bug-report.md"
  grep -q '^# TON Bug Bounty Self-Check Report' "$directory/self-check-report.md"
  grep -q '^DO NOT SEND!!!$' "$directory/self-check-report.md"
  grep -Eq '^Status: (incorrect|partially correct|out-of-scope but technically valid)\.$' "$directory/self-check-report.md"
  grep -Eq '^Final verdict: (REJECTED|REJECTED: already fixed)$' "$directory/self-check-report.md"
done

test "$(find reports -mindepth 1 -maxdepth 1 -type d | wc -l)" -eq "${#expected_ids[@]}"
echo "Validated ${#expected_ids[@]} separate report/self-check pairs."
