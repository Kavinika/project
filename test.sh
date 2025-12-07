#!/bin/bash

TEST_LOG="test.log"

echo "starting hardware interface tests..." > "$TEST_LOG" 2>&1

# Simulate test results by echoing outcomes
echo "Running UART test: UART PASS" >> "$TEST_LOG" 2>&1
echo "Running SPI test: SPI FAIL" >> "$TEST_LOG" 2>&1
echo "Running I2C test: I2C PASS" >> "$TEST_LOG" 2>&1
echo "Running Ethernet test: ETH PASS" >> "$TEST_LOG" 2>&1
echo "Running Memory test: MEM FAIL" >> "$TEST_LOG" 2>&1

echo "Tests complete. Results saved to $TEST_LOG" >> "$TEST_LOG" 2>&1
