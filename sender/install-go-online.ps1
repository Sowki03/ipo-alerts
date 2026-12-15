# One-time setup on the PC that runs the sender: registers the ipoalerts-sender:// link
# so the admin page's "Go online" button can start the sender on this PC.
# Only touches the current user's settings (HKCU). To undo:
#   Remove-Item -Recurse HKCU:\Software\Classes\ipoalerts-sender
$script = Join-Path $PSScriptRoot 'go-online.ps1'
$key = 'HKCU:\Software\Classes\ipoalerts-sender'
New-Item -Path "$key\shell\open\command" -Force | Out-Null
Set-ItemProperty -Path $key -Name '(default)' -Value 'URL:IPO Alerts sender'
Set-ItemProperty -Path $key -Name 'URL Protocol' -Value ''
$cmd = "powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$script`""
Set-ItemProperty -Path "$key\shell\open\command" -Name '(default)' -Value $cmd
Write-Host "Registered ipoalerts-sender:// -> $cmd"
