#!/bin/bash
set -uo pipefail

mkdir -p /logs/verifier

# Install pytest and run the tests simply
pip install pytest
pytest /tests/test_output.py -rA > /logs/verifier/test-stdout.txt

EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
  echo 1.0 > /logs/verifier/reward.txt
else
  echo 0.0 > /logs/verifier/reward.txt
fi

exit 0