@echo off
:: In-Console Notepad
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

:Editor
call "%~dp0..\gui_lib.bat" DrawDesktop %cursor_x% %cursor_y% 0
call "%~dp0..\gui_lib.bat" DrawWindow 15 4 50 15 "Notepad"

echo %ESC%[6;17H%ESC%[47;30mType your text below.%ESC%[0m
echo %ESC%[7;17H%ESC%[47;30mType ':save' to save, ':exit' to quit.%ESC%[0m

set "lines=0"
:InputLoop
set /a lines+=1
set /a line_y=8+lines
if %line_y% gtr 17 (
    :: Simple scroll or stop
    set /a lines-=1
    goto :InputLoop
)

echo %ESC%[%line_y%;17H
set /p "line_%lines%=> "
if "!line_%lines%!"==":exit" exit /b
if "!line_%lines%!"==":save" goto :Save
goto :InputLoop

:Save
echo %ESC%[18;17H
set /p "filename=Save as (filename.txt): "
if exist "%filename%" del "%filename%"
for /L %%i in (1,1,%lines%) do (
    if not "!line_%%i!"==":save" (
        echo !line_%%i!>> "%filename%"
    )
)
echo %ESC%[19;17H%ESC%[47;30mSaved to %filename%%ESC%[0m
pause >nul
exit /b
