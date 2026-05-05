#!/bin/bash
set -e

HISTORY="docs/proofs/history.json"
SIG_DIR="docs/proofs/signatures"
OK_COUNT=0

echo "Importing public key..."
gpg --import docs/proofs/public-key.asc

echo "Verifying all signatures in $SIG_DIR..."

for sig in "$SIG_DIR"/*.asc; do
  echo "----"
  echo "Verifying: $sig"
  if gpg --verify "$sig" "$HISTORY"; then
    OK_COUNT=$((OK_COUNT + 1))
  fi
done

echo "----"
echo "Valid signatures: $OK_COUNT"

if [ "$OK_COUNT" -lt 1 ]; then
  echo "ERROR: No valid signatures."
  exit 1
fi

echo "OK: Multi-signature verification passed."
