@echo off
:: In-Console Paint
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
chcp 65001 >nul

:: Initialize Canvas (10x10 grid)
for /L %%y in (1,1,10) do (
    for /L %%x in (1,1,20) do (
        set "pixel_%%x_%%y= "
    )
)
set "brush_char=█"
set "brush_color=30"

:PaintLoop
call "%~dp0..\gui_lib.bat" DrawDesktop %cursor_x% %cursor_y% 0
call "%~dp0..\gui_lib.bat" DrawWindow 10 3 60 20 "Paint"

:: Draw Canvas Frame
echo %ESC%[6;15H%ESC%[47;30m+----------------------+%ESC%[0m
for /L %%y in (1,1,10) do (
    set /a draw_y=6+%%y
    echo %ESC%[!draw_y!;15H%ESC%[47;30m^|                      ^|%ESC%[0m
)
echo %ESC%[17;15H%ESC%[47;30m+----------------------+%ESC%[0m

:: Draw Pixels
for /L %%y in (1,1,10) do (
    set /a draw_y=6+%%y
    for /L %%x in (1,1,20) do (
        set /a draw_x=15+%%x
        if defined pixel_%%x_%%y (
            echo %ESC%[!draw_y!;!draw_x!H%ESC%[47;!brush_color!m!pixel_%%x_%%y!%ESC%[0m
        )
    )
)

:: Controls
echo %ESC%[6;40H%ESC%[47;30mControls:%ESC%[0m
echo %ESC%[7;40H%ESC%[47;30mWASD: Move Cursor%ESC%[0m
echo %ESC%[8;40H%ESC%[47;30mQ: Draw/Erase%ESC%[0m
echo %ESC%[9;40H%ESC%[47;30mC: Change Color%ESC%[0m
echo %ESC%[10;40H%ESC%[47;30mV: Save%ESC%[0m
echo %ESC%[11;40H%ESC%[47;30mX: Exit%ESC%[0m

:: Cursor (Fake cursor for Paint)
if not defined p_x set "p_x=1"
if not defined p_y set "p_y=1"
set /a c_draw_x=15+p_x
set /a c_draw_y=6+p_y
echo %ESC%[%c_draw_y%;%c_draw_x%H%ESC%[7m %ESC%[0m

:: Input
choice /c wasdqcvx /n
if "%errorlevel%"=="1" if %p_y% gtr 1 set /a p_y-=1
if "%errorlevel%"=="2" if %p_x% gtr 1 set /a p_x-=1
if "%errorlevel%"=="3" if %p_y% lss 10 set /a p_y+=1
if "%errorlevel%"=="4" if %p_x% lss 20 set /a p_x+=1
if "%errorlevel%"=="5" (
    :: Toggle Pixel
    if "!pixel_%p_x%_%p_y%!"==" " (
        set "pixel_%p_x%_%p_y%=%brush_char%"
    ) else (
        set "pixel_%p_x%_%p_y%= "
    )
)
if "%errorlevel%"=="6" (
    :: Change Color
    if "%brush_color%"=="30" (set "brush_color=31") else (
    if "%brush_color%"=="31" (set "brush_color=32") else (
    if "%brush_color%"=="32" (set "brush_color=34") else (
    set "brush_color=30")))
)
if "%errorlevel%"=="7" goto :Save
if "%errorlevel%"=="8" exit /b

goto :PaintLoop

:Save
echo %ESC%[19;15H
set /p "filename=Save as (art.txt): "
set "filepath=..\virtual_drive\Pictures\%filename%"
if exist "%filepath%" del "%filepath%"
(
for /L %%y in (1,1,10) do (
    set "line="
    for /L %%x in (1,1,20) do (
        set "line=!line!!pixel_%%x_%%y!"
    )
    echo !line!
)
) > "%filepath%"
echo %ESC%[20;15H%ESC%[47;30mSaved to Pictures\%filename%%ESC%[0m
pause >nul
goto :PaintLoop
