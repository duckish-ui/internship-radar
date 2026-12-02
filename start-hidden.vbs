' Starts the Internship Radar server in the background with no window,
' unless it's already running. Output is written to data\server.log.
' Safe to run repeatedly (the scheduled task runs it every 10 minutes).
Set fso = CreateObject("Scripting.FileSystemObject")
Set sh = CreateObject("WScript.Shell")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
sh.CurrentDirectory = dir
If Not fso.FolderExists(dir & "\data") Then fso.CreateFolder(dir & "\data")

' Already running? The server writes its process ID to data\server.pid.
pidFile = dir & "\data\server.pid"
If fso.FileExists(pidFile) Then
  pid = Trim(fso.OpenTextFile(pidFile).ReadAll)
  If IsNumeric(pid) Then
    Set procs = GetObject("winmgmts:").ExecQuery("SELECT ProcessId FROM Win32_Process WHERE Name='node.exe' AND ProcessId=" & pid)
    If procs.Count > 0 Then WScript.Quit
  End If
End If

sh.Run "cmd /c node server.js >> data\server.log 2>&1", 0, False
