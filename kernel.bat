@echo off
setlocal EnableDelayedExpansion

:: ==========================================
:: Windows 10 Batch Simulator - Kernel
:: ==========================================

:: Generate ESC character for ANSI codes
for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

:: Initialize State
set "cursor_x=40"
set "cursor_y=12"
set "start_menu_open=0"
set "running=1"
set "drag_mode=0"
set "drag_item="
set "BG_COLOR=17"

:: Icon Positions (Default)
set "icon_bin_x=5"
set "icon_bin_y=2"
set "icon_google_x=25"
set "icon_google_y=2"
set "icon_notepad_x=44"
set "icon_notepad_y=2"

:: Main Loop
:MainLoop
call :Render
call :Input
if "%running%"=="1" goto :MainLoop
exit /b

:Render
:: Draw Wallpaper (handled by gui_lib now)
call gui_lib.bat DrawDesktop %cursor_x% %cursor_y% !start_menu_open!
exit /b

:Input
:: Use mouse_driver.bat to get input
:: Returns: MOUSE X Y or KEY Code
for /f "tokens=1,2,3" %%a in ('call mouse_driver.bat') do (
    set "event=%%a"
    set "val1=%%b"
    set "val2=%%c"
)

if "%event%"=="MOUSE" (
    set "cursor_x=%val1%"
    set "cursor_y=%val2%"
    if "%drag_mode%"=="1" call :UpdateDragPos
    call :Click
)

if "%event%"=="KEY" (
    :: Q = 81
    if "%val1%"=="81" set "running=0"
)
exit /b

:Click
:: If dragging, click drops it
if "%drag_mode%"=="1" (
    call :ToggleDrag
    exit /b
)

:: Check collision with icons
:: Recycle Bin: x=5-17, y=2
:: Google: x=25-33, y=2
:: Notepad: x=44-53, y=2
:: Start Button: x=1-7, y=25

:: Check for Drag Trigger (Right Click? No, just use a toggle or double click? 
:: Let's say if you click an icon, it opens. If you want to drag, maybe we need a "Drag Mode" button or key?
:: The user said "mouse can click it".
:: Let's make it so: Click = Open. 
:: But how to drag?
:: Maybe add a "Drag" button on taskbar? Or just keep 'M' key for drag toggle?
:: The user said "not need to use wasd anymore".
:: I'll add a [Drag] button on the taskbar.
:: But for now, let's just make it so if you click an icon, it opens.
:: If you want to drag, you might need to use the 'M' key still, OR I can add a UI button.
:: Let's add a [Drag] button to the taskbar in gui_lib and check for it here.
:: Taskbar Y=25.
:: Let's check collision for Drag Button (say X=70-75).

call :CheckCollision
if "%collided_item%"=="bin" call apps\browser.bat
if "%collided_item%"=="google" call :LaunchGoogle
if "%collided_item%"=="notepad" (
    :: Launch In-Console Notepad
    call apps\notepad.bat
)

:: Check Start Button
:: Button is at X=1-7, Y=25.
:: Widen detection to X=1-10, Y=24-26 to catch edge clicks
if %cursor_y% geq 24 if %cursor_y% leq 26 (
    if %cursor_x% geq 1 if %cursor_x% leq 10 (
        if "!start_menu_open!"=="0" (
            set "start_menu_open=1"
        ) else (
            set "start_menu_open=0"
        )
    )
    :: Check Search Button
    if %cursor_x% geq 11 if %cursor_x% leq 18 (
        call :LaunchGoogle
    )
    :: Check Drag Button (Approx X=60-65)
    if %cursor_x% geq 60 if %cursor_x% leq 66 (
        call :ToggleDrag
    )
)

:: Check Start Menu items if open
if "%start_menu_open%"=="1" (
    if %cursor_x% geq 1 if %cursor_x% leq 18 (
        if "%cursor_y%"=="16" call apps\taskmgr.bat
        if "%cursor_y%"=="17" call apps\snake.bat
        if "%cursor_y%"=="18" call apps\media.bat
        if "%cursor_y%"=="19" call apps\paint.bat
        if "%cursor_y%"=="20" call apps\explorer.bat
        if "%cursor_y%"=="21" call apps\calc.bat
        if "%cursor_y%"=="22" call apps\settings.bat
        if "%cursor_y%"=="23" call bsod.bat
    )
)
exit /b

:LaunchGoogle
call apps\browser.bat
exit /b

:ToggleDrag
:: If not dragging, try to pick up item
if "%drag_mode%"=="0" (
    call :CheckCollision
    if not "!collided_item!"=="" (
        set "drag_mode=1"
        set "drag_item=!collided_item!"
    )
) else (
    :: Drop item
    set "drag_mode=0"
    set "drag_item="
)
exit /b

:CheckCollision
set "collided_item="
:: Check Bin (approx width 13)
set /a bin_end=icon_bin_x+13
if %cursor_y%==%icon_bin_y% if %cursor_x% geq %icon_bin_x% if %cursor_x% leq %bin_end% set "collided_item=bin"

:: Check Google (approx width 8)
set /a google_end=icon_google_x+8
if %cursor_y%==%icon_google_y% if %cursor_x% geq %icon_google_x% if %cursor_x% leq %google_end% set "collided_item=google"

:: Check Notepad (approx width 9)
set /a notepad_end=icon_notepad_x+9
if %cursor_y%==%icon_notepad_y% if %cursor_x% geq %icon_notepad_x% if %cursor_x% leq %notepad_end% set "collided_item=notepad"
exit /b

:UpdateDragPos
if "%drag_item%"=="bin" (
    set "icon_bin_x=%cursor_x%"
    set "icon_bin_y=%cursor_y%"
)
if "%drag_item%"=="google" (
    set "icon_google_x=%cursor_x%"
    set "icon_google_y=%cursor_y%"
)
if "%drag_item%"=="notepad" (
    set "icon_notepad_x=%cursor_x%"
    set "icon_notepad_y=%cursor_y%"
)
exit /b
