#!/bin/bash

LOG_FILE="test.log"

# Use awk to do all processing in a single pass:
# 1. Tally passes and failures in variables
# 2. Print the final counts in the END block
# 3. Stores the final failure count in a variable to the shell

FAIL_COUNT=$(awk '
        /PASS$/ {passes++}
        /FAIL$/ {fails++}
        END {
            printf "Passed: %d\n", passes;
            printf "Failed: %d\n", fails;
            # Print the final failure count to standard output so the shell can capture it
            print fails > "/dev/stderr";
         
            }
' "$LOG_FILE" 2>/dev/null)

# Chefck the FAIL_COUNT variable captured by the shell script
if [ "$FAIL_COUNT" -gt 0 ]; then
    echo "--- ANALYSIS FAILED: There are $FAIL_COUNT failures. ---" >&2
    exit 1
else
    echo "--- ANALYSIS SUCCESSFUL: All tests passed. ---"
    exit 0
fi
