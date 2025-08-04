; Welcome To Jyomama28s Auto Sword Swing Script For Minecraft
; Thank You To My Users And Supporters!
; Press F1 to start auto-clicking
; Click mouse button again to stop

#NoEnv
#SingleInstance Force
SendMode Input
SetWorkingDir %A_ScriptDir%

; Variables
clicking := false
clickDelay := 625  ; 0.625 seconds = 625 milliseconds

; F1 hotkey to start/stop auto-clicking
F1::
    if (!clicking) {
        clicking := true
        ToolTip, Auto-clicker started! Press F1 to stop.
        SetTimer, AutoClick, %clickDelay%
    } else {
        clicking := false
        SetTimer, AutoClick, Off
        ToolTip, Auto-clicker stopped.
        SetTimer, RemoveToolTip, 2000
    }
return

; Auto-click function
AutoClick:
    if (clicking) {
        Click
    }
return

; Remove tooltip after 2 seconds
RemoveToolTip:
    ToolTip
    SetTimer, RemoveToolTip, Off
return

; Optional: ESC key as emergency stop
Esc::
    clicking := false
    SetTimer, AutoClick, Off
    ToolTip, Auto-clicker stopped (ESC pressed).
    SetTimer, RemoveToolTip, 2000
return
