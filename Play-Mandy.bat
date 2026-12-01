@echo off
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"
cd /d "%ROOT%\mandy"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& '%ROOT%\mandy\scripts\play-d3d12.ps1' -Game '%ROOT%\Game' -SeriesS -FrameGen 2 -Fullscreen -Log -More @{ LEONIDA_WINDOWS_BAR_MB='0'; LEONIDA_CARD_BUFFERS_MB='1024'; LEONIDA_CONTROLS='gamepad'; LEONIDA_PROMPTS='xbox' }"
pause
