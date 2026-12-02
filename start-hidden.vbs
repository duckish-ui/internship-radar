' Starts the Internship Radar server in the background with no window.
' Output is written to data\server.log. Open http://localhost:3000 to view.
Set fso = CreateObject("Scripting.FileSystemObject")
Set sh = CreateObject("WScript.Shell")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
sh.CurrentDirectory = dir
If Not fso.FolderExists(dir & "\data") Then fso.CreateFolder(dir & "\data")
sh.Run "cmd /c node server.js >> data\server.log 2>&1", 0, False
