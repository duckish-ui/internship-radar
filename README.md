# Internship Radar

A live dashboard that pulls internship listings from three sources and flags new ones as they appear.

| Source | What's pulled |
|---|---|
| [Simplify Summer 2027](https://github.com/SimplifyJobs/Summer2027-Internships) | Summer 2027 listings in Software and AI/ML/Data (no Quant, Product or Hardware) |
| [Vansh Summer 2027](https://github.com/vanshb03/Summer2027-Internships) | All active listings |
| [empluzzed (software)](https://empluzzed.fyi/internships?role=software) | Same filter as `?role=software`: software, AI/ML, and cloud roles |

## Run

Needs Node 18 or newer. No `npm install` step.

```
node server.js
```

Then open http://localhost:3000.

- The server checks all three sources every 5 minutes. To change that, set `POLL_MINUTES` (PowerShell: `$env:POLL_MINUTES=2; node server.js`).
- Listings found after the first run are marked **NEW**. Open pages update live, show a pop-up, and send a desktop notification once you click **Enable alerts**.
- **Mark all seen** clears the NEW badges. **Check now** runs a check right away.
- `data/state.json` stores what has already been seen. Delete it to start over.

The server only checks while it's running, so keep the terminal open.

## Start automatically at login (Windows)

`start-hidden.vbs` runs the server in the background with no window and logs to `data/server.log`. To start it every time you log in, put a shortcut to it in your Startup folder. Run this in PowerShell from the project folder:

```powershell
$ws = New-Object -ComObject WScript.Shell
$s = $ws.CreateShortcut((Join-Path ([Environment]::GetFolderPath("Startup")) "Internship Radar.lnk"))
$s.TargetPath = "$env:WINDIRSystem32wscript.exe"
$s.Arguments = '"' + (Resolve-Path .start-hidden.vbs) + '"'
$s.Save()
```

- Stop it: `powershell -ExecutionPolicy Bypass -File .stop.ps1`
- Start it again without logging out: double-click `start-hidden.vbs`
- Turn off auto-start: delete "Internship Radar" from the Startup folder (Win+R, then `shell:startup`)
