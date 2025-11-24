@echo off
setlocal
if exist "%~dp0mouse.exe" goto :Run

echo Compiling Mouse Driver...

:: Find csc.exe
set "CSC="
if exist "%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe" set "CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe"
if exist "%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe" set "CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe"

if not defined CSC (
    echo ERROR: csc.exe not found! Please install .NET Framework 4.0 or higher.
    pause
    exit /b 1
)

:: Extract C# code
set "start_line="
for /f "tokens=1 delims=:" %%a in ('findstr /n "^::C_SHARP_START" "%~f0"') do set "start_line=%%a"
if not defined start_line (
    echo ERROR: C# code marker not found.
    pause
    exit /b 1
)

more +%start_line% "%~f0" > "%~dp0mouse.cs"

:: Compile
"%CSC%" /nologo /out:"%~dp0mouse.exe" "%~dp0mouse.cs"
if exist "%~dp0mouse.cs" del "%~dp0mouse.cs"

if not exist "%~dp0mouse.exe" (
    echo ERROR: Compilation failed!
    pause
    exit /b 1
)

:Run
"%~dp0mouse.exe"
exit /b %errorlevel%

::C_SHARP_START
using System;
using System.Runtime.InteropServices;

class MouseInput {
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern IntPtr GetStdHandle(int nStdHandle);

    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool GetConsoleMode(IntPtr hConsoleHandle, out uint lpMode);

    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool SetConsoleMode(IntPtr hConsoleHandle, uint dwMode);

    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool ReadConsoleInput(IntPtr hConsoleInput, [Out] INPUT_RECORD[] lpBuffer, uint nLength, out uint lpNumberOfEventsRead);

    const int STD_INPUT_HANDLE = -10;
    const uint ENABLE_MOUSE_INPUT = 0x0010;
    const uint ENABLE_EXTENDED_FLAGS = 0x0080;
    const uint ENABLE_QUICK_EDIT_MODE = 0x0040;

    [StructLayout(LayoutKind.Explicit)]
    struct INPUT_RECORD {
        [FieldOffset(0)] public ushort EventType;
        [FieldOffset(4)] public KEY_EVENT_RECORD KeyEvent;
        [FieldOffset(4)] public MOUSE_EVENT_RECORD MouseEvent;
    }

    [StructLayout(LayoutKind.Sequential)]
    struct MOUSE_EVENT_RECORD {
        public COORD dwMousePosition;
        public uint dwButtonState;
        public uint dwControlKeyState;
        public uint dwEventFlags;
    }

    [StructLayout(LayoutKind.Sequential)]
    struct KEY_EVENT_RECORD {
        public bool bKeyDown;
        public ushort wRepeatCount;
        public ushort wVirtualKeyCode;
        public ushort wVirtualScanCode;
        public char uChar;
        public uint dwControlKeyState;
    }

    [StructLayout(LayoutKind.Sequential)]
    struct COORD {
        public short X;
        public short Y;
    }

    static void Main() {
        IntPtr handle = GetStdHandle(STD_INPUT_HANDLE);
        uint mode;
        GetConsoleMode(handle, out mode);
        mode |= ENABLE_MOUSE_INPUT; 
        mode &= ~ENABLE_QUICK_EDIT_MODE;
        mode |= ENABLE_EXTENDED_FLAGS;
        SetConsoleMode(handle, mode);

        INPUT_RECORD[] record = new INPUT_RECORD[1];
        uint read;

        while (true) {
            if (ReadConsoleInput(handle, record, 1, out read)) {
                if (record[0].EventType == 0x0002) { // MOUSE_EVENT
                    var mouse = record[0].MouseEvent;
                    // Check for Left Click (0x0001)
                    if ((mouse.dwButtonState & 0x0001) != 0) {
                        Console.WriteLine("MOUSE " + (mouse.dwMousePosition.X + 1) + " " + (mouse.dwMousePosition.Y + 1));
                        return;
                    }
                }
                if (record[0].EventType == 0x0001) { // KEY_EVENT
                    if (record[0].KeyEvent.bKeyDown) {
                        Console.WriteLine("KEY " + record[0].KeyEvent.wVirtualKeyCode);
                        return;
                    }
                }
            }
        }
    }
}
