@echo off
:: BSOD
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

color 17
cls
echo.
echo.
echo.
echo   %ESC%[1m:(%ESC%[0m
echo.
echo   Your PC ran into a problem and needs to restart.
echo   We're just collecting some error info, and then we'll restart for you.
echo.
echo   0%% complete
echo.
echo.
echo.
echo   For more information about this issue and possible fixes, visit https://www.windows.com/stopcode
echo.
echo   If you call a support person, give them this info:
echo   Stop code: CRITICAL_PROCESS_DIED
echo.

timeout /t 5 >nul
:: Reboot
start "" "%~dp0boot.bat"
exit
