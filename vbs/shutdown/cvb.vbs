result = MsgBox("Do you want to Shutdown your PC? Any Unsaved Data will be losed", 49, "QuickAccess (Shutdown)")

If result = 1 Then
    ' OK pressed
    CreateObject("WScript.Shell").Run "shutdown /s /t 5"
End If