@echo off
:: In-Console Snake Game
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"
chcp 65001 >nul

:: Initialize Game
set "snake_x=10"
set "snake_y=5"
set "food_x=15"
set "food_y=8"
set "score=0"

:GameLoop
call "%~dp0..\gui_lib.bat" DrawDesktop %cursor_x% %cursor_y% 0
call "%~dp0..\gui_lib.bat" DrawWindow 10 3 40 15 "Snake - Score: %score%"

:: Draw Arena Box
echo %ESC%[5;12H%ESC%[47;30m+----------------------------------+%ESC%[0m
for /L %%y in (1,1,10) do (
    set /a draw_y=5+%%y
    echo %ESC%[!draw_y!;12H%ESC%[47;30m^|                                  ^|%ESC%[0m
)
echo %ESC%[16;12H%ESC%[47;30m+----------------------------------+%ESC%[0m

:: Draw Snake
set /a draw_sx=12+snake_x
set /a draw_sy=5+snake_y
echo %ESC%[%draw_sy%;%draw_sx%H%ESC%[47;32mO%ESC%[0m

:: Draw Food
set /a draw_fx=12+food_x
set /a draw_fy=5+food_y
echo %ESC%[%draw_fy%;%draw_fx%H%ESC%[47;31m*%ESC%[0m

:: Input (Turn based for simplicity in Batch)
echo %ESC%[18;12H%ESC%[47;30mWASD to Move, X to Exit%ESC%[0m
choice /c wasdx /n
if "%errorlevel%"=="1" set /a snake_y-=1
if "%errorlevel%"=="2" set /a snake_x-=1
if "%errorlevel%"=="3" set /a snake_y+=1
if "%errorlevel%"=="4" set /a snake_x+=1
if "%errorlevel%"=="5" exit /b

:: Collision Check (Walls)
if %snake_x% leq 0 goto :GameOver
if %snake_x% geq 35 goto :GameOver
if %snake_y% leq 0 goto :GameOver
if %snake_y% geq 11 goto :GameOver

:: Collision Check (Food)
if %snake_x%==%food_x% if %snake_y%==%food_y% (
    set /a score+=10
    :: Move food randomly (simple pseudo random)
    set /a food_x=%random% %% 30 + 2
    set /a food_y=%random% %% 9 + 2
)

goto :GameLoop

:GameOver
echo %ESC%[10;20H%ESC%[41;37m GAME OVER %ESC%[0m
pause >nul
exit /b
