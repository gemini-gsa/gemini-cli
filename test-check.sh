#!/usr/bin/env bash

# Copyright 2026 Google LLC
# SPDX-License-Identifier: Apache-2.0

# Detect OS
OS_TYPE=$(uname)
if [ "$OS_TYPE" = "Darwin" ]; then
  LOG_FILE="evidence-gMac.log"
  OS_NAME="gMac"
elif [ "$OS_TYPE" = "Linux" ]; then
  LOG_FILE="evidence-gLinux.log"
  OS_NAME="gLinux"
else
  LOG_FILE="evidence-unknown.log"
  OS_NAME="Unknown Unix"
fi

# Initialize log file
echo "=== Verification Log for $OS_NAME ===" > "$LOG_FILE"
echo "Date: $(date)" >> "$LOG_FILE"
echo "Node version: $(node -v 2>/dev/null || echo 'Not Installed')" >> "$LOG_FILE"
echo "NPM version: $(npm -v 2>/dev/null || echo 'Not Installed')" >> "$LOG_FILE"
echo "OS: $(uname -a)" >> "$LOG_FILE"
echo "======================================" >> "$LOG_FILE"
echo "" >> "$LOG_FILE"

echo "Starting verification on $OS_NAME..."
echo "Detailed output is being logged to $LOG_FILE"
echo ""

# Helper function to run a step and log output
run_step() {
  local step_name=$1
  local command=$2

  echo -n "Running $step_name... "
  echo "=== STEP: $step_name ===" >> "$LOG_FILE"
  echo "Command: $command" >> "$LOG_FILE"
  echo "--------------------------------------" >> "$LOG_FILE"

  # Execute command and redirect stdout/stderr to log file
  eval "$command" >> "$LOG_FILE" 2>&1
  local status=$?

  echo "--------------------------------------" >> "$LOG_FILE"
  if [ $status -eq 0 ]; then
    echo "SUCCESS"
    echo "Result: SUCCESS" >> "$LOG_FILE"
    echo "" >> "$LOG_FILE"
  else
    echo "FAILED (Exit Code: $status)"
    echo "Result: FAILED" >> "$LOG_FILE"
    echo "" >> "$LOG_FILE"
    echo "Error: Step '$step_name' failed with exit code $status."
    echo "Please check $LOG_FILE for detailed error logs."
    exit $status
  fi
}

# Run verification steps
run_step "Clean" "npm run clean"
run_step "Install Dependencies" "npm ci"
run_step "Build All" "npm run build:all"
run_step "Lint" "npm run lint"
run_step "Type Check" "npm run typecheck"
run_step "Unit & Script Tests" "npm run test:ci"
run_step "E2E/Integration Tests" "npm run test:e2e"

echo ""
echo "===================================================="
echo "All verification steps completed successfully!"
echo "Verification evidence saved to: $LOG_FILE"
echo "===================================================="
exit 0
