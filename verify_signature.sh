#!/bin/bash
set -e

echo "Importing public key..."
gpg --import docs/proofs/public-key.asc

echo "Verifying Motohiro Suzuki signature..."
gpg --verify docs/proofs/signatures/history.motohiro.asc docs/proofs/history.json

echo "OK: Stage324 audit history is signed and verifiable."
