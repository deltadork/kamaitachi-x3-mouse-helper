#Requires AutoHotkey v2.0
#SingleInstance Force
; Kamaitachi no Yoru x3 helper. Active only while kama3.exe is the foreground window.
;   Left click       : Enter (advance dialogue)
;   Right click HOLD : Tab (open the menu)
;   Right click TAP  : Escape (one press; closes one menu level)
;   Wheel up         : Up + Right
;   Wheel down       : Down + Left
;
; Toggle on/off: Ctrl+Alt+M (or the tray menu item "Click-to-advance").
; Quit: right-click the tray icon > Exit.
; Debug log: kama3_click_advance.log in this folder (set debugLog := true to enable).

global clickAdvanceEnabled := true
global debugLog := true
global logPath := A_ScriptDir "\kama3_click_advance.log"
global holdThresholdSec := 0.25

Log(msg) {
    global debugLog, logPath
    if debugLog
        FileAppend(FormatTime(A_Now, "HH:mm:ss") "  " msg "`n", logPath)
}

A_TrayMenu.Add()  ; separator
A_TrayMenu.Add("Click-to-advance (Ctrl+Alt+M)", ToggleClickAdvance)
A_TrayMenu.Check("Click-to-advance (Ctrl+Alt+M)")
A_IconTip := "kama3 click-to-advance: ON"

ToggleClickAdvance(*) {
    global clickAdvanceEnabled
    clickAdvanceEnabled := !clickAdvanceEnabled
    Suspend(!clickAdvanceEnabled)  ; Suspend(true) disables the hotkeys below
    if clickAdvanceEnabled {
        A_TrayMenu.Check("Click-to-advance (Ctrl+Alt+M)")
        A_IconTip := "kama3 click-to-advance: ON"
    } else {
        A_TrayMenu.Uncheck("Click-to-advance (Ctrl+Alt+M)")
        A_IconTip := "kama3 click-to-advance: OFF"
    }
    Log("toggle -> " (clickAdvanceEnabled ? "ON" : "OFF"))
    ToolTip("kama3 click-to-advance: " (clickAdvanceEnabled ? "ON" : "OFF"))
    SetTimer(() => ToolTip(), -1200)
}

; The toggle must stay active while suspended, otherwise it could never re-enable.
#SuspendExempt
^!m::ToggleClickAdvance()
#SuspendExempt false

; Hotkeys below only fire while kama3.exe is the active window.
#HotIf WinActive("ahk_exe kama3.exe")

; Left click: send Enter as a short held press, not a zero-length tap.
; No "~": the original click is swallowed so the game gets only the Enter.
LButton::
{
    Log("click -> Enter")
    Send("{Enter down}")
    Sleep(40)
    Send("{Enter up}")
}

; Right click: hold = Tab (opens the menu), tap = Escape x4 (closes it from any depth).
; Stateless: the decision is made from how long the button is held, so nothing can drift.
; In dialogue Escape does nothing, so a stray tap is harmless.
RButton::
{
    if KeyWait("RButton", "T" holdThresholdSec) {
        ; released before the threshold -> tap
        Log("right tap -> Escape")
        Send("{Escape down}")
        Sleep(40)
        Send("{Escape up}")
    } else {
        ; still held past the threshold -> hold
        Log("right hold -> Tab")
        Send("{Tab down}")
        Sleep(120)  ; long enough that the game's per-frame key check can't miss it
        Send("{Tab up}")
        KeyWait("RButton")  ; wait for release so Tab fires only once per hold
    }
}

; Scroll wheel: one notch = a combined press, same held-press timing as Enter.
WheelUp::
{
    Log("wheel up -> Up + Right")
    Send("{Up down}{Right down}")
    Sleep(40)
    Send("{Up up}{Right up}")
}

WheelDown::
{
    Log("wheel down -> Down + Left")
    Send("{Down down}{Left down}")
    Sleep(40)
    Send("{Down up}{Left up}")
}
#HotIf
