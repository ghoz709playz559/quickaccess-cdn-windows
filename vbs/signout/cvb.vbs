result = MsgBox("Do you want to LogOff your PC? Any Unsaved Data will be losed", 49, "QuickAccess (LogOff/SignOut)")

If result = 1 Then
    ' OK pressed
    CreateObject("WScript.Shell").Run "shutdown /l"
End If