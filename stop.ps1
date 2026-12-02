# Stops Internship Radar and pauses the scheduled task so it doesn't restart.
# Run start.ps1 to turn it back on.
if (Get-ScheduledTask -TaskName "Internship Radar" -ErrorAction SilentlyContinue) {
  Disable-ScheduledTask -TaskName "Internship Radar" | Out-Null
}
$pidFile = Join-Path $PSScriptRoot "data\server.pid"
if (Test-Path $pidFile) {
  $id = [int](Get-Content $pidFile)
  $proc = Get-Process -Id $id -ErrorAction SilentlyContinue
  if ($proc -and $proc.ProcessName -eq "node") { Stop-Process -Id $id -Force }
  Remove-Item $pidFile -ErrorAction SilentlyContinue
}
Write-Host "Stopped Internship Radar. It won't restart until you run start.ps1."
