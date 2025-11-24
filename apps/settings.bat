@echo off
:: In-Console Settings
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

:SettingsMenu
call "%~dp0..\gui_lib.bat" DrawDesktop %cursor_x% %cursor_y% 0
call "%~dp0..\gui_lib.bat" DrawWindow 20 5 40 12 "Settings"

echo %ESC%[7;22H%ESC%[47;30m[1] System Color: Blue (Default)%ESC%[0m
echo %ESC%[8;22H%ESC%[47;30m[2] System Color: Green (Matrix)%ESC%[0m
echo %ESC%[9;22H%ESC%[47;30m[3] System Color: Red (Error)%ESC%[0m
echo %ESC%[10;22H%ESC%[47;30m[4] Exit%ESC%[0m

choice /c 1234 /n
if "%errorlevel%"=="1" set "BG_COLOR=17" & goto :SettingsMenu
if "%errorlevel%"=="2" set "BG_COLOR=0A" & goto :SettingsMenu
if "%errorlevel%"=="3" set "BG_COLOR=4F" & goto :SettingsMenu
if "%errorlevel%"=="4" exit /b
