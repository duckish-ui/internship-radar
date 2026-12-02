# Starts Internship Radar in the background and keeps it running:
# a scheduled task starts it at login and restarts it within 10 minutes if it stops.
# Safe to run again; it won't start a second copy.
$task = "Internship Radar"
if (-not (Get-ScheduledTask -TaskName $task -ErrorAction SilentlyContinue)) {
  $action   = New-ScheduledTaskAction -Execute "wscript.exe" -Argument ('"' + (Join-Path $PSScriptRoot "start-hidden.vbs") + '"') -WorkingDirectory $PSScriptRoot
  $every10  = New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(1) -RepetitionInterval (New-TimeSpan -Minutes 10)
  $logon    = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
  $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable -MultipleInstances IgnoreNew -ExecutionTimeLimit (New-TimeSpan -Minutes 5)
  Register-ScheduledTask -TaskName $task -Action $action -Trigger $every10, $logon -Settings $settings -Description "Keeps the Internship Radar dashboard running (localhost:3000)" | Out-Null
}
Enable-ScheduledTask -TaskName $task | Out-Null
Start-ScheduledTask -TaskName $task
Write-Host "Internship Radar is starting. Open http://localhost:3000"
