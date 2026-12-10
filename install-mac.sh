#!/bin/sh
# Install display-switch on the Mac as a login LaunchAgent. Run: sh ~/kvm-display/install-mac.sh
set -e
D="$HOME/kvm-display"
cp "$D/display-switch-mac.ini" "$HOME/Library/Preferences/display-switch.ini"
xattr -dr com.apple.quarantine "$D/mac/display_switch" 2>/dev/null || true
chmod +x "$D/mac/display_switch"
P="$HOME/Library/LaunchAgents/com.jasper.display-switch.plist"
cat > "$P" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>com.jasper.display-switch</string>
  <key>ProgramArguments</key><array><string>$D/mac/display_switch</string></array>
  <key>RunAtLoad</key><true/><key>KeepAlive</key><true/>
  <key>StandardOutPath</key><string>/tmp/display-switch.out</string>
  <key>StandardErrorPath</key><string>/tmp/display-switch.err</string>
</dict></plist>
PL
launchctl bootout "gui/$(id -u)/com.jasper.display-switch" 2>/dev/null || true
launchctl bootstrap "gui/$(id -u)" "$P"
sleep 2; launchctl print "gui/$(id -u)/com.jasper.display-switch" | grep -E '^\s*(state|pid) ='
