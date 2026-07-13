# Multi-Environment Testing & Verification Guide

This guide provides step-by-step instructions for coworkers to clone the
repository, run the full test suite, and verify the correct execution of all
tests across different operating systems (**gLinux**, **gMac**, and **gWin**).

To make verification as simple and reliable as possible, we have provided
automated scripts for both Unix-like systems (Linux/macOS) and Windows. These
scripts are **100% aligned with the GitHub CI pipeline** to guarantee that if
they pass locally, the CI pipeline will pass without any issues.

---

## Prerequisites

Before starting, ensure your machine has the following installed:

1. **Git:** For cloning the repository.
2. **Node.js:** Version `>=20.0.0` (recommended `~20.19.0`).
3. **NPM:** Installed automatically with Node.js.

---

## Step 1: Clone the Repository

Open your terminal (or Command Prompt/PowerShell on Windows) and run:

```bash
# Clone the repository
git clone https://github.com/google-gemini/gemini-cli.git

# Navigate into the project directory
cd gemini-cli
```

---

## Step 2: Run the Automated Verification Script

We have created automated scripts that handle cleaning, dependency installation,
building, linting, type checking, and running both unit and E2E/integration
tests. These scripts automatically redirect all detailed output to a
platform-specific log file.

### Option A: On Linux (gLinux) or macOS (gMac)

1. Ensure the script is executable:
   ```bash
   chmod +x test-check.sh
   ```
2. Run the script:
   ```bash
   ./test-check.sh
   ```
3. The script will dynamically detect your OS and generate:
   - **gLinux:** `evidence-gLinux.log`
   - **gMac:** `evidence-gMac.log`

### Option B: On Windows (gWin)

1. Open Command Prompt (cmd) as Administrator or standard user.
2. Run the batch file:
   ```cmd
   test-check.bat
   ```
3. The script will generate:
   - **gWin:** `evidence-gWin.log`

---

## Step 3: Manual Verification (Alternative)

If you prefer to run the steps manually instead of using the automated scripts,
execute the following commands in order (these are the exact commands run by the
scripts and the GitHub CI pipeline):

```bash
# 1. Clean previous build artifacts
npm run clean

# 2. Install dependencies cleanly
npm ci

# 3. Build all packages and companions
npm run build:all

# 4. Run ESLint and Prettier
npm run lint

# 5. Run TypeScript type checking
npm run typecheck

# 6. Run all unit and script tests
npm run test:ci

# 7. Run E2E/Integration tests
npm run test:e2e
```

---

## Step 4: How to Identify Success or Failure

### 1. Console Output

- **Success:**
  - The console will print `SUCCESS` for each step.
  - At the end, you will see: `All verification steps completed successfully!`
  - The process exit code will be `0`.
- **Failure:**
  - The console will print `FAILED (Exit Code: X)` for the step that failed.
  - The script will terminate immediately (fail-fast) to prevent compounding
    errors.
  - The process exit code will be non-zero (e.g., `1`).

### 2. Quick Verification Commands (Copy-Paste)

To quickly verify the results of the execution without opening the full log
file, you can run the following commands in your terminal:

#### On Linux (gLinux) or macOS (gMac):

- **To verify that all steps succeeded:**
  ```bash
  grep -E "Result: SUCCESS" evidence-gLinux.log  # Use evidence-gMac.log on macOS
  ```
- **To check if there were any failures or errors:**
  ```bash
  grep -E "Result: FAILED|failed|Error" evidence-gLinux.log  # Use evidence-gMac.log on macOS
  ```
- **To see the test summaries directly:**
  ```bash
  grep -E "Test Files|Tests" evidence-gLinux.log  # Use evidence-gMac.log on macOS
  ```

#### On Windows (gWin) in Command Prompt:

- **To verify that all steps succeeded:**
  ```cmd
  findstr "Result: SUCCESS" evidence-gWin.log
  ```
- **To check if there were any failures or errors:**
  ```cmd
  findstr "Result: FAILED failed Error" evidence-gWin.log
  ```
- **To see the test summaries directly:**
  ```cmd
  findstr "Test Files Tests" evidence-gWin.log
  ```

---

## Troubleshooting Common Issues

1. **Node.js Version Mismatch:**
   - If you see compilation or runtime errors, verify your Node.js version with
     `node -v`. Ensure it is `>=20.0.0`.
2. **Permission Denied (Linux/macOS):**
   - If `./test-check.sh` fails with a permission error, run
     `chmod +x test-check.sh` first.
3. **Dependency Installation Failures:**
   - If `npm ci` fails, try running `npm cache clean --force` and then retry.
