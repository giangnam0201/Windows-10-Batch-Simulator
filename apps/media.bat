@echo off
:: In-Console Media Player
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
chcp 65001 >nul

:MediaLoop
call "%~dp0..\gui_lib.bat" DrawDesktop %cursor_x% %cursor_y% 0
call "%~dp0..\gui_lib.bat" DrawWindow 15 5 50 15 "Media Player"

echo %ESC%[7;17H%ESC%[47;30mSelect a track to play:%ESC%[0m

set "music_dir=..\virtual_drive\Music"
set "count=0"
set "list_y=9"

for %%F in ("%music_dir%\*.wav") do (
    set /a count+=1
    set "track_!count!=%%F"
    set "track_name_!count!=%%~nxF"
    echo %ESC%[!list_y!;17H%ESC%[47;30m [!count!] %%~nxF                                %ESC%[0m
    set /a list_y+=1
)

if "%count%"=="0" (
    echo %ESC%[9;17H%ESC%[47;30m No .wav files found in Music folder.        %ESC%[0m
)

echo %ESC%[18;17H%ESC%[47;30mEnter track # or 'exit':%ESC%[0m
echo %ESC%[18;40H
set /p "choice=> "

if "%choice%"=="exit" exit /b

set /a idx=%choice%
if defined track_%idx% (
    echo %ESC%[19;17H%ESC%[47;30mPlaying: !track_name_%idx%! ...%ESC%[0m
    powershell -c "(New-Object Media.SoundPlayer '!track_%idx%!').PlaySync()"
    goto :MediaLoop
)

goto :MediaLoop
