@echo off
cd /d "%~dp0mandy"
powershell -NoProfile -ExecutionPolicy Bypass -Command "& 'E:\GTA.6.Recomp-InsaneRamZes\mandy\scripts\play-d3d12.ps1' -Game 'E:\GTA.6.Recomp-InsaneRamZes\Game' -SeriesS -FrameGen 2 -Fullscreen -Log -More @{ LEONIDA_WINDOWS_BAR_MB='0'; LEONIDA_CARD_BUFFERS_MB='1024'; LEONIDA_CONTROLS='gamepad'; LEONIDA_PROMPTS='xbox' }"
pause
