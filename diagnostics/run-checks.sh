#!/bin/bash

cd /workspaces/chess-coach

mkdir -p diagnostics

flutter analyze > diagnostics/flutter-analyze.txt 2>&1
ANALYZE=$?

flutter test > diagnostics/flutter-tests.txt 2>&1
TEST=$?

{
  echo "===== CHESS COACH BUILD CHECK ====="
  echo "Flutter analyze exit code: $ANALYZE"
  echo "Flutter test exit code: $TEST"
  echo ""
  echo "===== ANALYSIS ====="
  cat diagnostics/flutter-analyze.txt
  echo ""
  echo "===== TESTS ====="
  cat diagnostics/flutter-tests.txt
} > diagnostics/summary.txt

echo "Checks completed."
echo "Results: diagnostics/summary.txt"

if [ "$ANALYZE" -ne 0 ] || [ "$TEST" -ne 0 ]; then
  exit 1
fi

echo "ALL CHECKS PASSED"
