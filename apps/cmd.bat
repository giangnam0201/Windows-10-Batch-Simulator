@echo off
:: Simulated Command Prompt
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

cls
color 07
echo Microsoft Windows [Version 10.0.19045.3693]
echo (c) Microsoft Corporation. All rights reserved.
echo.

:CmdLoop
set /p "cmd_input=%cd%>"
if "%cmd_input%"=="exit" exit /b
if "%cmd_input%"=="ver" echo Microsoft Windows [Version 10.0.19045.3693]
if "%cmd_input%"=="cls" cls
if "%cmd_input%"=="dir" dir
if "%cmd_input%"=="help" echo Supported commands: ver, cls, dir, exit, echo
echo %cmd_input% | findstr /b "echo" >nul && echo %cmd_input:~5%

echo.
goto :CmdLoop
