@echo off
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"
cd /d "%ROOT%\mandy"
start "" /min powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%ROOT%\Watch-GTA6.ps1"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& '%ROOT%\mandy\scripts\play-d3d12.ps1' -Game '%ROOT%\Game' -SeriesS -FrameGen 2 -Fullscreen -Log -More @{ LEONIDA_WINDOWS_BAR_MB='0'; LEONIDA_CARD_BUFFERS_MB='1024'; LEONIDA_PIPELINE_WAIT_MS='50'; LEONIDA_SCREEN_WAIT_MS='200'; LEONIDA_PIPELINE_WORKERS='4'; LEONIDA_TEXTURE_NO_WAIT='1'; LEONIDA_CARD_AWAKE='1'; LEONIDA_REMAP_SPANS='1'; LEONIDA_PASSES_AHEAD='2'; LEONIDA_SEND_CHANGED='1'; LEONIDA_TITLE_PRIORITIES='1' }"
pause
