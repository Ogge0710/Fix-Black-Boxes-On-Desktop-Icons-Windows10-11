@echo off
:: =============================================
:: System Repair Script (English)
:: Run as Administrator!
:: =============================================

:: Check for administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo.
    echo ERROR: You must run this script as Administrator.
    echo.
    echo Right-click the file and select "Run as administrator".
    echo.
    pause
    exit /b
)

:: Reset screen
cls
echo =============================================
echo   SYSTEM REPAIR SCRIPT
echo =============================================
echo.
echo Do you want to run ALL commands automatically
echo without confirming each step?
echo.
echo [Y] Yes - Run all steps automatically
echo [N] No - I want to confirm each step
echo.
choice /c YN /m "Choose (Y/N):"
if %errorLevel% equ 1 goto AUTO
if %errorLevel% equ 2 goto MANUAL

:: ============ AUTOMATIC MODE ============
:AUTO
echo.
echo [AUTOMATIC MODE] Running all steps without confirmation...
echo.
goto STEP1

:: ============ MANUAL MODE ============
:MANUAL
echo.
echo [MANUAL MODE] You will confirm each step.
echo.
pause
goto CONFIRM_STEP1


:: ----------------------------------------
:: STEP 1: Close Explorer and delete IconCache.db
:: ----------------------------------------
:CONFIRM_STEP1
echo.
echo --- STEP 1 of 6 ---
echo Close Explorer and delete IconCache.db?
choice /c YN /m "Run this step? (Y/N):"
if %errorLevel% equ 2 goto SKIP_ICONCACHE
:STEP1
echo.
echo [1/6] Closing Windows Explorer...
taskkill /f /im explorer.exe >nul 2>&1
timeout /t 2 >nul

echo [2/6] Deleting IconCache.db...
if exist "%localappdata%\IconCache.db" (
    del /f /q "%localappdata%\IconCache.db"
    echo. IconCache.db has been deleted.
) else (
    echo. IconCache.db not found.
)
echo.
goto NEXT1

:SKIP_ICONCACHE
echo.
echo [SKIPPED] Delete IconCache.db.
echo.
:NEXT1
if /i "%errorLevel%"=="AUTO" goto STEP2
pause
goto STEP2


:: ----------------------------------------
:: STEP 2: sfc /scannow
:: ----------------------------------------
:CONFIRM_STEP2
echo.
echo --- STEP 2 of 6 ---
echo Run SFC /SCANNOW (scan system files)?
choice /c YN /m "Run this step? (Y/N):"
if %errorLevel% equ 2 goto SKIP_SFC
:STEP2
echo.
echo [3/6] Running sfc /scannow...
echo.
sfc /scannow
echo.
echo SFC scan completed.
goto NEXT2

:SKIP_SFC
echo.
echo [SKIPPED] sfc /scannow.
echo.
:NEXT2
if /i "%errorLevel%"=="AUTO" goto STEP3
pause
goto STEP3


:: ----------------------------------------
:: STEP 3: DISM /CheckHealth
:: ----------------------------------------
:CONFIRM_STEP3
echo.
echo --- STEP 3 of 6 ---
echo Run DISM /CheckHealth?
choice /c YN /m "Run this step? (Y/N):"
if %errorLevel% equ 2 goto SKIP_DISM1
:STEP3
echo.
echo [4/6] Running DISM /Online /Cleanup-Image /CheckHealth...
echo.
DISM /Online /Cleanup-Image /CheckHealth
echo.
echo DISM CheckHealth completed.
goto NEXT3

:SKIP_DISM1
echo.
echo [SKIPPED] DISM CheckHealth.
echo.
:NEXT3
if /i "%errorLevel%"=="AUTO" goto STEP4
pause
goto STEP4


:: ----------------------------------------
:: STEP 4: DISM /ScanHealth
:: ----------------------------------------
:CONFIRM_STEP4
echo.
echo --- STEP 4 of 6 ---
echo Run DISM /ScanHealth?
choice /c YN /m "Run this step? (Y/N):"
if %errorLevel% equ 2 goto SKIP_DISM2
:STEP4
echo.
echo [5/6] Running DISM /Online /Cleanup-Image /ScanHealth...
echo.
DISM /Online /Cleanup-Image /ScanHealth
echo.
echo DISM ScanHealth completed.
goto NEXT4

:SKIP_DISM2
echo.
echo [SKIPPED] DISM ScanHealth.
echo.
:NEXT4
if /i "%errorLevel%"=="AUTO" goto STEP5
pause
goto STEP5


:: ----------------------------------------
:: STEP 5: DISM /RestoreHealth
:: ----------------------------------------
:CONFIRM_STEP5
echo.
echo --- STEP 5 of 6 ---
echo Run DISM /RestoreHealth (repair system)?
choice /c YN /m "Run this step? (Y/N):"
if %errorLevel% equ 2 goto SKIP_DISM3
:STEP5
echo.
echo [6/6] Running DISM /Online /Cleanup-Image /RestoreHealth...
echo.
DISM /Online /Cleanup-Image /RestoreHealth
echo.
echo DISM RestoreHealth completed.
goto NEXT5

:SKIP_DISM3
echo.
echo [SKIPPED] DISM RestoreHealth.
echo.
:NEXT5
if /i "%errorLevel%"=="AUTO" goto RESTART
pause


:: ----------------------------------------
:: STEP 6: Restart Computer
:: ----------------------------------------
:RESTART
echo.
echo All selected steps are complete.
echo Your computer will restart in 15 seconds...
echo.
echo You can cancel by closing this window.
timeout /t 15
shutdown /r /t 0