result = MsgBox("Do you want to Restart your PC? Any Unsaved Data will be losed", 49, "QuickAccess (Restart)")

If result = 1 Then
    ' OK pressed
    CreateObject("WScript.Shell").Run "shutdown /r /t 5 /a"
End If