-- Rivals AFK Helper för August
-- Trycker mellanslag var 4:e minut för att hålla dig aktiv i Roblox

display dialog "🎮 Rivals AFK Helper

Trycker SPACE var 4:e minut.
Håller dig aktiv i Rivals!

Stäng av: Klicka STOP eller stäng Script Editor" buttons {"START!"} default button 1 with title "August's AFK Bot" with icon note

set loopCount to 0

repeat 360 times -- 360 x 4 min = 24 timmar
    delay 240 -- 4 minuter
    tell application "System Events"
        key code 49 -- SPACE
    end tell
    set loopCount to loopCount + 1
    log "✓ Tryck " & loopCount & " - Fortfarande AFK!"
end repeat

display dialog "🎉 24 timmar klar! Du är en legend!" buttons {"Nice!"} default button 1
