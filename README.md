# One KVM button switches the monitor too

A USB-only KVM (UGREEN 2-port USB switch) moves the keyboard and trackpad between a Mac and a Windows PC.
No video cable goes through the KVM: the Mac (HDMI) and the PC (DisplayPort) plug straight into one monitor.
When the keyboard arrives on a computer, that computer tells the monitor over DDC/CI to switch to its input,
so one press moves keyboard, trackpad and screen together.

The engine is [display-switch](https://github.com/haimgel/display-switch) by Haim Gelfenbeyn (MIT).
This repo is only our setup around it: configs, install scripts, and the release binaries we run
(display-switch 1.4.1, with its LICENSE in `mac/` and `win/`). The setup was done with Claude.

## Hardware
- KVM: UGREEN USB Switch for 2 PCs, USB only: https://amzn.to/498IVwX (Amazon affiliate link)
- One monitor that answers DDC/CI on both inputs (ours: a Samsung 32" 4K)

## Files
| File | What it is |
|---|---|
| `display-switch-mac.ini` | Mac config. Watches the keyboard's USB id; switches only one monitor (by UUID) with [m1ddc](https://github.com/waydabber/m1ddc) on Apple silicon |
| `display-switch-win.ini` | Windows config. Switches input via DDC, then runs `wake.ps1` |
| `install-mac.sh` | Copies the config and installs a login LaunchAgent |
| `install-win.ps1` | Copies the config and adds a logon scheduled task in the desktop session |
| `wake.ps1` | Nudges the mouse 1 px so a sleeping Windows display wakes after the switch |
| `mac/`, `win/` | display-switch 1.4.1 release binaries + upstream LICENSE |

## Adapt it
- `usb_device`: your keyboard's `vendor:product` id (Mac: `system_profiler SPUSBDataType`; Windows: Device Manager).
- Input codes: ours are 5 = HDMI (Mac), 15 = DisplayPort (Windows). Monitors differ; read yours with
  `m1ddc display <id> get input` on the Mac.
- The Mac config names the monitor by UUID (`m1ddc display list`) so other displays are never touched.

## Gotchas we hit
- Windows DDC only works from the logged-in desktop session; over ssh (session 0) no monitors are visible.
  That is why the Windows side runs as a logon task with `/it`.
- Some monitors in the chain did not answer DDC at all; only the shared one needs to.
