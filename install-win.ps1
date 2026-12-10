# Install display-switch on Windows: starts at logon in the desktop session.
# Copy this folder's win\display_switch.exe, display-switch-win.ini and wake.ps1 to D:\tools\display-switch first
# (for example from the Mac: scp -r ~/kvm-display/{win/display_switch.exe,display-switch-win.ini,wake.ps1} <windows-host>:D:/tools/display-switch/)
$d = "D:\tools\display-switch"
New-Item -ItemType Directory -Force "$env:APPDATA\display-switch" | Out-Null
Copy-Item "$d\display-switch-win.ini" "$env:APPDATA\display-switch\display-switch.ini" -Force
schtasks /create /tn display-switch /tr "$d\display_switch.exe" /sc onlogon /ru $env:USERNAME /it /rl limited /f
schtasks /run /tn display-switch
