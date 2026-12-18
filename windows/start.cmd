@echo off
rem Start the Minecraft server and the web ide inside WSL.
rem Assumes this repository was cloned at ~/python-minecraft
rem in the default WSL distribution.

wsl.exe --cd ~ ./python-minecraft/start.sh
if errorlevel 1 goto end

rem Give the web ide a few seconds to start, then open it
timeout /t 5 /nobreak >nul
start "" http://localhost:8080

:end
pause
