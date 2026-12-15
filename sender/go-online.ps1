# Starts the PC sender (minimized, auto-restarting) unless it is already running.
# Called by the admin page's "Go online" button via the ipoalerts-sender:// link,
# which install-go-online.ps1 registers on this PC.
$dir = $PSScriptRoot
$procs = Get-CimInstance Win32_Process -Filter "Name='node.exe' OR Name='cmd.exe'" |
  Where-Object { $_.CommandLine -like '*sender.js*' -or $_.CommandLine -like '*start-sender*' }
if ($procs) { exit 0 }
Start-Process -FilePath (Join-Path $dir 'start-sender-auto.bat') -WorkingDirectory $dir -WindowStyle Minimized
