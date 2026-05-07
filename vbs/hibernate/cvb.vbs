result = MsgBox("Your PC will go in a Hibernate state, and pick up where you left once you turned on your PC, Are you sure you want to Hibernate?", 49, "QuickAccess (Hibernate)")

If result = 1 Then
    ' OK pressed
    CreateObject("WScript.Shell").Run "shutdown /h"
End If