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

## Keep it running in the background (Windows)

Run this once from the project folder:

```powershell
powershell -ExecutionPolicy Bypass -File .start.ps1
```

It creates a scheduled task called "Internship Radar" for your user account. The task starts the server, with no window, at login. It also checks every 10 minutes and restarts the server if it has stopped, for example after the laptop wakes from sleep. It runs on battery too. Output goes to `data/server.log`.

- Stop it (and keep it stopped): `powershell -ExecutionPolicy Bypass -File .stop.ps1`
- Start it again: `powershell -ExecutionPolicy Bypass -File .start.ps1`
- Remove the task completely: `Unregister-ScheduledTask -TaskName "Internship Radar"`
