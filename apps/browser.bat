@echo off
:: In-Console Browser (Google Simulator)
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
chcp 65001 >nul

:BrowserHome
call "%~dp0..\gui_lib.bat" DrawDesktop %cursor_x% %cursor_y% 0
call "%~dp0..\gui_lib.bat" DrawWindow 10 3 60 18 "Google Chrome"

echo %ESC%[6;30H%ESC%[47;30mG  o  o  g  l  e%ESC%[0m
echo %ESC%[8;20H%ESC%[47;30m[ Search Google or type a URL      ]%ESC%[0m
echo %ESC%[12;20H%ESC%[47;30mType 'exit' to close.%ESC%[0m

echo %ESC%[9;20H
set /p "query=> "
if "%query%"=="exit" exit /b

:SearchResults
:SearchResults
call gui_lib.bat DrawDesktop %cursor_x% %cursor_y% 0
call gui_lib.bat DrawWindow 10 3 60 18 "Google Chrome - %query%"

echo %ESC%[5;12H%ESC%[47;30mSearching Google for: %query%...%ESC%[0m
echo %ESC%[6;12H%ESC%[47;30mPlease wait...%ESC%[0m

:: Call Backend
powershell -ExecutionPolicy Bypass -File "apps\browser_backend.ps1" "%query%"

:: Read Results
set "line_count=0"
set "start_y=5"
if exist "%temp%\win10_sim_browser_results.txt" (
    for /F "usebackq tokens=*" %%L in ("%temp%\win10_sim_browser_results.txt") do (
        set /a line_count+=1
        set /a current_y=start_y+line_count
        if !current_y! leq 19 (
            set "line_content=%%L"
            :: Pad with spaces to ensure full width (60 chars window, ~58 safe)
            set "line_content=!line_content!                                                            "
            :: Truncate to 58 chars
            set "line_content=!line_content:~0,58!"
            echo %ESC%[!current_y!;12H%ESC%[47;30m!line_content!%ESC%[0m
        )
    )
) else (
    echo %ESC%[7;12H%ESC%[47;30mError: No results file found.                                     %ESC%[0m
)

:: Clear remaining lines
:ClearBrowserLoop
if !current_y! leq 18 (
    set /a current_y+=1
    echo %ESC%[!current_y!;12H%ESC%[47;30m                                                          %ESC%[0m
    goto :ClearBrowserLoop
)

echo %ESC%[19;12H%ESC%[47;30mPress any key to search again...                                %ESC%[0m
pause >nul
goto :BrowserHome
