#!/bin/bash
# Kör detta på August's Mac för att skapa en riktig .app

mkdir -p "Rivals AFK Helper.app/Contents/MacOS"
mkdir -p "Rivals AFK Helper.app/Contents/Resources"

# Info.plist
cat > "Rivals AFK Helper.app/Contents/Info.plist" << 'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key>
    <string>Rivals AFK Helper</string>
    <key>CFBundleExecutable</key>
    <string>run</string>
    <key>CFBundleIdentifier</key>
    <string>com.august.rivals-afk</string>
    <key>CFBundleVersion</key>
    <string>1.0</string>
    <key>CFBundleIconFile</key>
    <string>icon</string>
</dict>
</plist>
PLIST

# Körbar fil
cat > "Rivals AFK Helper.app/Contents/MacOS/run" << 'SCRIPT'
#!/bin/bash
osascript -e '
display dialog "🎮 Rivals AFK Helper

Trycker SPACE var 4:e minut.
Håller dig aktiv i 24 timmar!

Tips: Växla till Roblox efter start!" buttons {"STOP", "START! 🚀"} default button 2 with title "August'\''s AFK Bot"

if button returned of result is "START! 🚀" then
    display notification "AFK Helper startad! Växla till Roblox nu." with title "🎮 Rivals"
    repeat 360 times
        delay 240
        tell application "System Events" to key code 49
    end repeat
    display dialog "🎉 24 timmar klar!" buttons {"GG!"} default button 1
end if
'
SCRIPT

chmod +x "Rivals AFK Helper.app/Contents/MacOS/run"

echo "✅ App skapad! Dra 'Rivals AFK Helper.app' till Applications"
