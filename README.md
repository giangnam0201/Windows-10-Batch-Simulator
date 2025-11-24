# Windows 10 Batch Simulator

A surprisingly functional Windows 10 simulator written entirely in **Windows Batch Script**, **PowerShell**, and **C#**.

![Win10 Sim](https://placeholder-image-url.com/banner.png)

## 🚀 Features

This isn't just a bunch of `echo` commands. It's a full GUI environment running inside your console.

*   **GUI Environment**: Custom rendering engine with "Windowed" app support.
*   **Real Mouse Support**: Integrated C# driver for actual mouse clicking and dragging.
*   **Virtual File System**: Browse, create, and manage files in a virtual C: drive.
*   **Real Internet Browser**: Connects to the real internet (via PowerShell) to search DuckDuckGo/Google.
*   **Full App Suite**:
    *   **Paint**: Draw pixel art and save it.
    *   **File Explorer**: Navigate folders.
    *   **Media Player**: Play .wav files with a visualizer.
    *   **Snake**: Fully playable game.
    *   **Task Manager**: View running system processes.
    *   **Notepad**: Write and save text files.
    *   **Calculator**: Functional math tool.
    *   **Settings**: Change system themes.
*   **System Simulation**: Boot animation, Login screen, and even a Blue Screen of Death (BSOD).

## 🛠️ Installation & Usage

1.  **Download**: Clone this repository or download the ZIP.
2.  **Run**: Double-click `boot.bat`.
3.  **Enjoy**: No external dependencies required (uses standard Windows tools).

> **Note**: Windows Defender might flag the mouse driver compilation. This is a false positive caused by the on-the-fly C# compilation. It is safe to allow.

## 🎮 Controls

| Action | Key / Mouse |
| :--- | :--- |
| **Interact** | Left Click |
| **Move Window/Icon** | Drag Mode (Click [Drag] on taskbar) |
| **Paint: Draw** | `Q` |
| **Paint: Save** | `V` |
| **Paint: Color** | `C` |
| **Snake: Move** | `W` `A` `S` `D` |

## 💻 Tech Stack

*   **Frontend**: Windows Batch Script (`.bat`) - Handles UI rendering and logic.
*   **Backend**: PowerShell (`.ps1`) - Handles internet requests, sound, and complex math.
*   **Input**: C# (`.cs`) - Compiled at runtime for low-level mouse input.

## 📂 Directory Structure

*   `boot.bat`: Main entry point.
*   `kernel.bat`: The core OS loop.
*   `gui_lib.bat`: Graphics library for drawing windows/desktop.
*   `apps\`: Folder containing all applications.
*   `virtual_drive\`: The simulated hard drive.

## 📝 License

This project is open source. Feel free to modify and distribute!
