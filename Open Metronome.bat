@echo off
rem Opens Drum Metronome in its own app window (Microsoft Edge app mode, no tabs or address bar).
rem Keep this file in the same folder as metronome.html.
set "METRONOME_HTML=%~dp0metronome.html"
powershell -NoProfile -WindowStyle Hidden -Command "$u = ([System.Uri]$env:METRONOME_HTML).AbsoluteUri; Start-Process msedge -ArgumentList ('--app=' + $u), '--window-size=1200,900'"
