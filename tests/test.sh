#!/bin/bash
set -uo pipefail

pytest /tests/test_outputs.py -rA --ctrf /tmp/ctrf/ctrf.json
STATUS=$?

mkdir -p /logs/verifier
cp /tmp/ctrf/ctrf.json /logs/verifier/ctrf.json 2>/dev/null || true

if [ $STATUS -eq 0 ]; then
  echo 1 > /logs/verifier/reward.txt
else
  echo 0 > /logs/verifier/reward.txt
fi