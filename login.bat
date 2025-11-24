@echo off
:: Login Screen
if not defined ESC for /F %%a in ('echo prompt $E ^| cmd') do set "ESC=%%a"

:LockScreen
cls
:: Draw Hero Background (Simplified)
echo %ESC%[1;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[2;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[3;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[4;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[5;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[6;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[7;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[8;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[9;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[10;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[11;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[12;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[13;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[14;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[15;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[16;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[17;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[18;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[19;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[20;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[21;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[22;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[23;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[24;1H%ESC%[44m                                                                                %ESC%[0m
echo %ESC%[25;1H%ESC%[44m                                                                                %ESC%[0m

:: Time and Date
echo %ESC%[5;10H%ESC%[44;37m%TIME:~0,5%%ESC%[0m
echo %ESC%[6;10H%ESC%[44;37m%DATE%%ESC%[0m

:: "Click to Unlock" or just wait for click
echo %ESC%[20;30H%ESC%[44;37mClick to Unlock%ESC%[0m

:WaitUnlock
for /f "tokens=1,2,3" %%a in ('call mouse_driver.bat') do (
    set "event=%%a"
)
if "%event%"=="MOUSE" goto :SignIn
if "%event%"=="KEY" goto :SignIn
goto :WaitUnlock

:SignIn
cls
:: Draw Background again
echo %ESC%[1;1H%ESC%[44m                                                                                %ESC%[0m
:: ... (Skip full redraw for brevity, just clear and draw center)
:: Actually, cls clears to black. We need to redraw BG or just draw a box.
:: Let's just draw the Sign In box.
color 17
cls
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo.
echo                       [ User Account ]
echo.
echo                       [  Sign In   ]
echo.
echo.

:WaitSignIn
for /f "tokens=1,2,3" %%a in ('call mouse_driver.bat') do (
    set "event=%%a"
    set "val1=%%b"
    set "val2=%%c"
)
if "%event%"=="MOUSE" (
    :: Check if clicked "Sign In" (Approx X=23-35, Y=13)
    if "%val2%"=="13" goto :Success
)
goto :WaitSignIn

:Success
exit /b
