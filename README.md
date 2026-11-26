# Kamaitachi no Yoru x3 mouse helper

A small AutoHotkey v2 script that adds mouse controls to *Kamaitachi no Yoru x3* (Steam, `kama3.exe`). The game only accepts the keyboard, so the script turns mouse actions into the key presses the game already understands.

It sends keys only while `kama3.exe` is the active window. Other programs are not affected.

## Controls

| Mouse | Sends | Use |
|---|---|---|
| Left click | Enter | Advance dialogue |
| Right click, hold | Tab | Open the menu |
| Right click, tap | Escape (once) | Close one menu level |
| Scroll wheel up | Up + Right | Move up / forward in menus |
| Scroll wheel down | Down + Left | Move down / back in menus |

## Requirements

- Windows
- [AutoHotkey v2](https://www.autohotkey.com/) (the `.bat` expects it at `C:\Program Files\AutoHotkey\v2\AutoHotkey64.exe`; edit the path if yours is elsewhere)

## Usage

1. Put `kama3_click_advance.ahk` and `start_click_advance.bat` in the same folder.
2. Double-click `start_click_advance.bat`, or run the `.ahk` file directly.
3. Start the game. Controls work while its window is focused.

To turn the helper off, press `Ctrl+Alt+M` or use the tray menu item "Click-to-advance". To quit it, right-click the AutoHotkey tray icon and choose Exit.

## Limitations

- The mouse cursor is still hidden in fullscreen. This script does not address that.
- You can't click individual menu items or choices. Navigation uses the wheel and keys.
- A right-click closes only one menu level. If you're in a submenu, you may need another right-click to get back to the main menu.
- Tested by one person on Windows 10 with the Steam version. Your results may differ.

## License

No license yet. Add one before accepting contributions.
