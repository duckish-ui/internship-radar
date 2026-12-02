# Stops the background Internship Radar server.
$pidFile = Join-Path $PSScriptRoot "data\server.pid"
if (-not (Test-Path $pidFile)) { Write-Host "Internship Radar isn't running."; return }
$id = [int](Get-Content $pidFile)
$proc = Get-Process -Id $id -ErrorAction SilentlyContinue
if ($proc -and $proc.ProcessName -eq "node") {
  Stop-Process -Id $id -Force
  Write-Host "Stopped Internship Radar."
} else {
  Write-Host "Internship Radar isn't running."
}
Remove-Item $pidFile -ErrorAction SilentlyContinue
