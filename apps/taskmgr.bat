@echo off
:: In-Console Task Manager
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
chcp 65001 >nul

:TaskMgrLoop
call "%~dp0..\gui_lib.bat" DrawDesktop %cursor_x% %cursor_y% 0
call "%~dp0..\gui_lib.bat" DrawWindow 10 3 60 20 "Task Manager"

echo %ESC%[5;12H%ESC%[47;30m Image Name                     PID    Mem Usage %ESC%[0m
echo %ESC%[6;12H%ESC%[47;30m ========================== ======== ============ %ESC%[0m

:: Fetch Process List (Top 10 by Memory)
set "list_y=7"
for /f "tokens=1-5 skip=3" %%a in ('tasklist /nh /sort /+5') do (
    set "p_name=%%a"
    set "p_pid=%%b"
    set "p_mem=%%e"
    
    :: Simple formatting (cutting strings is hard in loop without delayed expansion issues, just printing raw for now)
    :: Actually, tasklist output is fixed width usually.
    if !list_y! leq 20 (
         echo %ESC%[!list_y!;12H%ESC%[47;30m %%a %%b %%e K                                      %ESC%[0m
         set /a list_y+=1
    )
)

echo %ESC%[22;12H%ESC%[47;30mPress 'R' to Refresh, 'X' to Exit%ESC%[0m
choice /c rx /n
if "%errorlevel%"=="1" goto :TaskMgrLoop
if "%errorlevel%"=="2" exit /b
