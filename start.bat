@echo off
title Bizpilot - Onboarding Application Server
echo ========================================================
echo   Starting Bizpilot First-Time Onboarding Application
echo ========================================================
echo.

:: Ensure Node.js is in PATH (checks local installation)
if exist "C:\Users\Sys\nodejs" (
    set "PATH=C:\Users\Sys\nodejs;%PATH%"
)

:: Switch to the repository directory
cd /d "%~dp0"

echo [1/2] Checking Node.js environment...
node -v >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not recognized. Please verify Node.js is installed.
    pause
    exit /b 1
)

echo [2/2] Opening application in browser and starting dev server...
echo.
echo URL: http://localhost:3000/
echo.
echo (Press Ctrl+C to terminate the server)
echo.

:: Open default web browser to the application
start "" http://localhost:3000/#features
timeout /t 3 >nul
start "" http://localhost:3000/#register

:: Launch the Vite development server
:: Dev server is started as a background task; no need to launch here

:: End of script
