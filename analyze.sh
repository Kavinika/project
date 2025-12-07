#!/bin/bash

LOG_FILE="test.log"

# Use awk to do all processing in a single pass:
# 1. Tally passes and failures in variables
# 2. Print the final counts in the END block
# 3. Stores the final failure count in a variable to the shell

PASS=$(grep -i -c "PASS" "$LOG_FILE")
FAIL=$(grep -i -c "FAIL" "$LOG_FILE")

echo "Passed: $PASS"
echo "Failed: $FAIL"

if [ "$FAIL" -gt 0 ]; then
    echo "--- ANALYSIS FAILED: $FAIL tests failed ---"
    exit 1
else
    echo "___ ANALYSIS SUCCESSFUL: All tests passed ___"
    exit 0
fi
