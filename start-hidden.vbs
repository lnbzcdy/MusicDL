' ============================================================
'  MusicDL - hidden launcher
'  Called by the "MusicDL" scheduled task at user logon.
'  Runs start-silent.bat with a fully hidden window (0), no wait.
' ============================================================
Option Explicit

Dim fso, sh, base, bat, cmd
Set fso = CreateObject("Scripting.FileSystemObject")
Set sh  = CreateObject("WScript.Shell")

base = fso.GetParentFolderName(WScript.ScriptFullName)
bat  = base & "\start-silent.bat"

If Not fso.FileExists(bat) Then
  WScript.Quit 1
End If

sh.CurrentDirectory = base
cmd = "cmd /c """ & bat & """"
' 0 = hidden window, False = do not wait
sh.Run cmd, 0, False

WScript.Quit 0
