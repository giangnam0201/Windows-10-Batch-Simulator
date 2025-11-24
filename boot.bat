@echo off
title Windows 10 Simulator
color 07
cls

:: ==========================================
:: Windows 10 Batch Simulator - Boot Loader
:: ==========================================

:: Set variables
set "sim_version=1.0"
set "user_name=User"
set "resolution_x=80"
set "resolution_y=25"

:: Hide cursor (if possible via escape codes, otherwise just proceed)
:: ANSI Escape sequence to hide cursor: \033[?25l (Requires Windows 10 1511+)
echo  [?25l

:: Boot Animation
call :BootAnimation

echo Boot Animation Complete.
:: timeout /t 2 /nobreak >nul

:StartKernel
cd /d "%~dp0"
:: Pre-compile mouse driver
if not exist "mouse.exe" (
    echo Initializing Drivers...
    call mouse_driver.bat >nul 2>&1
)
echo Drivers Initialized.

:: Setup Environment (PowerShell)
echo Setting up Environment...
call setup.bat
echo Environment Setup Complete.

:: Login Screen
echo Starting Login Screen...
call login.bat
echo Login Complete.

if exist kernel.bat (
    echo Starting Kernel...
    call kernel.bat
) else (
    echo FATAL ERROR: kernel.bat not found!
    pause
    exit
)

:BootAnimation
cls
color 0f
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo                       ,;,.
echo                       ,;;;;,
echo              ,;;;;;;;;;;;;;;;;;;;;;;;;,
echo             ,;;;;;;;;;;;;;;;;;;;;;;;;;;;
echo             ;;;;;;;;;;;;;;;;;;;;;;;;;;;;
echo             ;;;;;;;;;;;;;;;;;;;;;;;;;;;;
echo             ;;;;;;;;;;;;;;;;;;;;;;;;;;;;
echo             ;;;;;;;;;;;;;;;;;;;;;;;;;;;;
echo.
echo.
echo.
echo.
echo                    Starting Windows...
echo.
timeout /t 2 /nobreak >nul
cls
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo                       ,;,.
echo                       ,;;;;,
echo              ,;;;;;;;;;;;;;;;;;;;;;;;;,
echo             ,;;;;;;;;;;;;;;;;;;;;;;;;;;;
echo             ;;;;;;;;;;;;;;;;;;;;;;;;;;;;
echo             ;;;;;;;;;;;;;;;;;;;;;;;;;;;;
echo             ;;;;;;;;;;;;;;;;;;;;;;;;;;;;
echo             ;;;;;;;;;;;;;;;;;;;;;;;;;;;;
echo.
echo.
echo.
echo.
echo                    Please Wait...
echo.
timeout /t 2 /nobreak >nul
exit /b
