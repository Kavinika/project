#!/bin/bash

set -e

echo "[BUILD] Cleaning..."
rm -rf build/
mkdir build

echo "[BUILD] Compiling..."
gcc src/main.c -o build/app.out

echo "[BUILD] Done."
