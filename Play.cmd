@echo off
setlocal
cd /d "%~dp0game" || goto failed
if not exist Cardgame.pck goto failed
if not exist Cardgame.exe (
    tar.exe -xf Engine.zip Cardgame.exe || goto failed
)
start "" ".\Cardgame.exe"
exit /b 0
:failed
echo Extract the entire game folder, then run Play.cmd again.
pause
exit /b 1
