@echo off
:: In-Console File Explorer
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
chcp 65001 >nul

:: Set Root Directory
set "ROOT_DIR=%~dp0..\virtual_drive"
pushd "%ROOT_DIR%"
set "CURRENT_DIR=%CD%"

:ExplorerLoop
call "%~dp0..\gui_lib.bat" DrawDesktop %cursor_x% %cursor_y% 0
call "%~dp0..\gui_lib.bat" DrawWindow 5 3 70 20 "File Explorer"

:: Draw Address Bar
echo %ESC%[5;7H%ESC%[47;30m Path: %CD%                                                                    %ESC%[0m

:: List Files
set "list_y=7"
set "count=0"

echo %ESC%[%list_y%;7H%ESC%[47;30m [..] (Up)                                                                    %ESC%[0m
set /a list_y+=1

for /d %%D in (*) do (
    set /a count+=1
    set "item_!count!=%%D"
    set "type_!count!=DIR"
    echo %ESC%[!list_y!;7H%ESC%[47;30m [DIR]  %%D                                                                    %ESC%[0m
    set /a list_y+=1
    if !list_y! gtr 21 goto :EndList
)

for %%F in (*) do (
    set /a count+=1
    set "item_!count!=%%F"
    set "type_!count!=FILE"
    echo %ESC%[!list_y!;7H%ESC%[47;30m [FILE] %%F                                                                    %ESC%[0m
    set /a list_y+=1
    if !list_y! gtr 21 goto :EndList
)

:: Clear remaining lines
:ClearLoop
if !list_y! leq 21 (
    echo %ESC%[!list_y!;7H%ESC%[47;30m                                                                                %ESC%[0m
    set /a list_y+=1
    goto :ClearLoop
)

:EndList
:: Input
echo %ESC%[22;7H%ESC%[47;30m Enter ID to open, 'u' for Up, 'exit' to close:                               %ESC%[0m
echo %ESC%[22;55H
set /p "choice=> "

if "%choice%"=="exit" (
    popd
    exit /b
)
if "%choice%"=="u" (
    :: Check if we are at root
    if not "%CD%"=="%ROOT_DIR%" (
        cd ..
    )
    goto :ExplorerLoop
)

:: Check if number
set /a idx=%choice%
if defined item_%idx% (
    if "!type_%idx%!"=="DIR" (
        cd "!item_%idx%!"
        goto :ExplorerLoop
    )
    if "!type_%idx%!"=="FILE" (
        :: Open file (simple cat for now)
        cls
        type "!item_%idx%!"
        pause
        goto :ExplorerLoop
    )
)

goto :ExplorerLoop
