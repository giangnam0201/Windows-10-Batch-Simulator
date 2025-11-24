@echo off
:: Setup Console via PowerShell
:: Sets window size to 80x26 and plays sound

echo Setting up Windows 10 Simulator Environment...

:: Create a temporary PowerShell script
set "ps_script=%temp%\win10_sim_setup.ps1"
echo $host.UI.RawUI.WindowTitle = "Windows 10 Simulator" > "%ps_script%"
echo $size = $host.UI.RawUI.WindowSize >> "%ps_script%"
echo $size.Width = 80 >> "%ps_script%"
echo $size.Height = 26 >> "%ps_script%"
echo $host.UI.RawUI.WindowSize = $size >> "%ps_script%"
echo $host.UI.RawUI.BufferSize = $size >> "%ps_script%"
echo. >> "%ps_script%"
echo # Play Startup Sound >> "%ps_script%"
echo $sound = New-Object System.Media.SoundPlayer >> "%ps_script%"
echo $sound.SoundLocation = "c:\Windows\Media\Windows Logon.wav" >> "%ps_script%"
echo if (Test-Path $sound.SoundLocation) { $sound.PlaySync() } >> "%ps_script%"

:: Run PowerShell script
powershell -ExecutionPolicy Bypass -File "%ps_script%"

:: Clean up
del "%ps_script%"
exit /b
