# Wake the Windows display: nudge the mouse 1px and back (counts as user input).
Add-Type @"
using System; using System.Runtime.InteropServices;
public class W { [DllImport("user32.dll")] public static extern void mouse_event(uint f, int dx, int dy, uint d, IntPtr e); }
"@
[W]::mouse_event(1,1,0,0,[IntPtr]::Zero); Start-Sleep -Milliseconds 200; [W]::mouse_event(1,-1,0,0,[IntPtr]::Zero)
"woke " + (Get-Date -Format T) | Out-File D:\tools\display-switch\wake.txt
