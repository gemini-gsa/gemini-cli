@echo off
REM Copyright 2026 Google LLC
REM SPDX-License-Identifier: Apache-2.0

set LOG_FILE=evidence-gWin.log
set OS_NAME=gWin

echo === Verification Log for %OS_NAME% === > %LOG_FILE%
echo Date: %DATE% %TIME% >> %LOG_FILE%
for /f "tokens=*" %%i in ('node -v 2^>nul') do echo Node version: %%i >> %LOG_FILE%
for /f "tokens=*" %%i in ('npm -v 2^>nul') do echo NPM version: %%i >> %LOG_FILE%
echo OS: Windows >> %LOG_FILE%
echo ====================================== >> %LOG_FILE%
echo. >> %LOG_FILE%

echo Starting verification on %OS_NAME%...
echo Detailed output is being logged to %LOG_FILE%
echo.

REM Step 1: Clean
echo | set /p="Running Clean... "
echo === STEP: Clean === >> %LOG_FILE%
echo Command: npm run clean >> %LOG_FILE%
echo -------------------------------------- >> %LOG_FILE%
call npm run clean >> %LOG_FILE% 2>&1
if %ERRORLEVEL% neq 0 (
    echo FAILED (Exit Code: %ERRORLEVEL%^)
    echo Result: FAILED >> %LOG_FILE%
    goto failed
)
echo SUCCESS
echo Result: SUCCESS >> %LOG_FILE%
echo. >> %LOG_FILE%

REM Step 2: Install Dependencies
echo | set /p="Running Install Dependencies... "
echo === STEP: Install Dependencies === >> %LOG_FILE%
echo Command: npm ci >> %LOG_FILE%
echo -------------------------------------- >> %LOG_FILE%
call npm ci >> %LOG_FILE% 2>&1
if %ERRORLEVEL% neq 0 (
    echo FAILED (Exit Code: %ERRORLEVEL%^)
    echo Result: FAILED >> %LOG_FILE%
    goto failed
)
echo SUCCESS
echo Result: SUCCESS >> %LOG_FILE%
echo. >> %LOG_FILE%

REM Step 3: Build All
echo | set /p="Running Build All... "
echo === STEP: Build All === >> %LOG_FILE%
echo Command: npm run build:all >> %LOG_FILE%
echo -------------------------------------- >> %LOG_FILE%
call npm run build:all >> %LOG_FILE% 2>&1
if %ERRORLEVEL% neq 0 (
    echo FAILED (Exit Code: %ERRORLEVEL%^)
    echo Result: FAILED >> %LOG_FILE%
    goto failed
)
echo SUCCESS
echo Result: SUCCESS >> %LOG_FILE%
echo. >> %LOG_FILE%

REM Step 4: Lint
echo | set /p="Running Lint... "
echo === STEP: Lint === >> %LOG_FILE%
echo Command: npm run lint >> %LOG_FILE%
echo -------------------------------------- >> %LOG_FILE%
call npm run lint >> %LOG_FILE% 2>&1
if %ERRORLEVEL% neq 0 (
    echo FAILED (Exit Code: %ERRORLEVEL%^)
    echo Result: FAILED >> %LOG_FILE%
    goto failed
)
echo SUCCESS
echo Result: SUCCESS >> %LOG_FILE%
echo. >> %LOG_FILE%

REM Step 5: Type Check
echo | set /p="Running Type Check... "
echo === STEP: Type Check === >> %LOG_FILE%
echo Command: npm run typecheck >> %LOG_FILE%
echo -------------------------------------- >> %LOG_FILE%
call npm run typecheck >> %LOG_FILE% 2>&1
if %ERRORLEVEL% neq 0 (
    echo FAILED (Exit Code: %ERRORLEVEL%^)
    echo Result: FAILED >> %LOG_FILE%
    goto failed
)
echo SUCCESS
echo Result: SUCCESS >> %LOG_FILE%
echo. >> %LOG_FILE%

REM Step 6: Unit & Script Tests
echo | set /p="Running Unit & Script Tests... "
echo === STEP: Unit & Script Tests === >> %LOG_FILE%
echo Command: npm run test:ci >> %LOG_FILE%
echo -------------------------------------- >> %LOG_FILE%
call npm run test:ci >> %LOG_FILE% 2>&1
if %ERRORLEVEL% neq 0 (
    echo FAILED (Exit Code: %ERRORLEVEL%^)
    echo Result: FAILED >> %LOG_FILE%
    goto failed
)
echo SUCCESS
echo Result: SUCCESS >> %LOG_FILE%
echo. >> %LOG_FILE%

REM Step 7: E2E/Integration Tests
echo | set /p="Running E2E/Integration Tests... "
echo === STEP: E2E/Integration Tests === >> %LOG_FILE%
echo Command: npm run test:e2e >> %LOG_FILE%
echo -------------------------------------- >> %LOG_FILE%
call npm run test:e2e >> %LOG_FILE% 2>&1
if %ERRORLEVEL% neq 0 (
    echo FAILED (Exit Code: %ERRORLEVEL%^)
    echo Result: FAILED >> %LOG_FILE%
    goto failed
)
echo SUCCESS
echo Result: SUCCESS >> %LOG_FILE%
echo. >> %LOG_FILE%

echo.
echo ====================================================
echo All verification steps completed successfully!
echo Verification evidence saved to: %LOG_FILE%
echo ====================================================
exit /b 0

:failed
echo.
echo ====================================================
echo STEP FAILED! Please check %LOG_FILE% for detailed error logs.
echo ====================================================
exit /b 1
