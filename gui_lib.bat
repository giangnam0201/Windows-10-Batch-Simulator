@echo off
call :%*
exit /b

:DrawDesktop
:: Arguments: %1=cursor_x, %2=cursor_y, %3=start_menu_open (0/1)
:: Generate ESC if not set (safe check)
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

:: Turn off cursor
echo %ESC%[?25l

:: Set Base Color (Blue) - This clears the screen to Blue
if not defined BG_COLOR set "BG_COLOR=17"
color %BG_COLOR%
cls

:: Draw Hero Wallpaper Accents (Purple/Magenta)
:: We only draw the "light" coming from the left
:: Use 45m (Magenta)
:: Draw a block on the left side
echo %ESC%[10;1H%ESC%[45m                    %ESC%[0m
echo %ESC%[11;1H%ESC%[45m                      %ESC%[0m
echo %ESC%[12;1H%ESC%[45m                        %ESC%[0m
echo %ESC%[13;1H%ESC%[45m                          %ESC%[0m
echo %ESC%[14;1H%ESC%[45m                            %ESC%[0m
echo %ESC%[15;1H%ESC%[45m                          %ESC%[0m
echo %ESC%[16;1H%ESC%[45m                        %ESC%[0m
echo %ESC%[17;1H%ESC%[45m                      %ESC%[0m
echo %ESC%[18;1H%ESC%[45m                    %ESC%[0m

:: Draw Icons (Transparent Background if possible, or match BG color)
:: Since we can't easily match BG color dynamically without complex logic, we'll just use Blue BG for top icons
echo %ESC%[2;5H%ESC%[44;37m[Recycle Bin]%ESC%[0m
echo %ESC%[2;25H%ESC%[44;37m[Google]%ESC%[0m
echo %ESC%[2;44H%ESC%[44;37m[Notepad]%ESC%[0m

:: Draw Taskbar (Black/Dark Gray)
echo %ESC%[25;1H%ESC%[40;37m[START]  [Search]                                     [Drag]      %TIME:~0,5%      %ESC%[0m

:: Draw Start Menu if open
if "%3"=="1" call :DrawStartMenu

:: Draw Cursor
:: Use Reverse Video for cursor to make it visible against any background
echo %ESC%[%2;%1H%ESC%[7m %ESC%[0m

:: Debug Info (Top Right)
echo %ESC%[1;60H%ESC%[40;37m X:%1 Y:%2 Menu:%3 %ESC%[0m
exit /b

:DrawStartMenu
echo %ESC%[15;1H%ESC%[40;37m _________________ %ESC%[0m
echo %ESC%[16;1H%ESC%[40;37m^|  [TaskMgr]      ^|%ESC%[0m
echo %ESC%[17;1H%ESC%[40;37m^|  [Snake]        ^|%ESC%[0m
echo %ESC%[18;1H%ESC%[40;37m^|  [Media]        ^|%ESC%[0m
echo %ESC%[19;1H%ESC%[40;37m^|  [Paint]        ^|%ESC%[0m
echo %ESC%[20;1H%ESC%[40;37m^|  [Explorer]     ^|%ESC%[0m
echo %ESC%[21;1H%ESC%[40;37m^|  [Calculator]   ^|%ESC%[0m
echo %ESC%[22;1H%ESC%[40;37m^|  [Settings]     ^|%ESC%[0m
echo %ESC%[23;1H%ESC%[40;37m^|  [Shut Down]    ^|%ESC%[0m
echo %ESC%[24;1H%ESC%[40;37m^|_________________^|%ESC%[0m
exit /b

:DrawWindow
:: Arguments: %1=x, %2=y, %3=w, %4=h, %5=title
:: Draws a white box with a title bar
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

set "wx=%1"
set "wy=%2"
set "ww=%3"
set "wh=%4"
set "wt=%~5"

:: Draw Body (White background)
set /a body_start=wy+1
set /a body_end=wy+wh-1

:: Create a line of spaces of length %ww%
set "spaces="
for /L %%i in (1,1,%ww%) do set "spaces=!spaces! "

:: Draw Title Bar
set "title_bar= %wt%%spaces%"
call set "title_bar=%%title_bar:~0,%ww%%%"
echo %ESC%[%wy%;%wx%H%ESC%[47;30m%title_bar%%ESC%[0m

:: Draw Body Lines
for /L %%i in (%body_start%,1,%body_end%) do (
    echo %ESC%[%%i;%wx%H%ESC%[47m%spaces%%ESC%[0m
)
exit /b
