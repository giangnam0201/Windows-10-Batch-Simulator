@echo off
:: In-Console Calculator
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

:CalcLoop
:: Draw Desktop Background first (to simulate window)
:: We need cursor_x and cursor_y. Since we are in a 'call', we can access parent vars?
:: Actually, kernel variables are global.
call "%~dp0..\gui_lib.bat" DrawDesktop %cursor_x% %cursor_y% 0

:: Draw Calculator Window (X=20, Y=5, W=30, H=10)
call "%~dp0..\gui_lib.bat" DrawWindow 20 5 30 10 "Calculator"

:: Draw Content
echo %ESC%[7;22H%ESC%[47;30mEnter expression:%ESC%[0m
echo %ESC%[8;22H%ESC%[47;30m(e.g. 1+1) or 'exit'%ESC%[0m

:: Input (Position cursor inside window)
echo %ESC%[10;22H
set /p "expr=> "
if "%expr%"=="exit" exit /b

set /a result=%expr%

:: Draw Result
call gui_lib.bat DrawDesktop %cursor_x% %cursor_y% 0
call gui_lib.bat DrawWindow 20 5 30 10 "Calculator"
echo %ESC%[7;22H%ESC%[47;30mResult: %result%%ESC%[0m
echo %ESC%[12;22H%ESC%[47;30mPress any key...%ESC%[0m
pause >nul
goto :CalcLoop
