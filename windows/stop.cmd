@echo off
rem Save the world and stop the Minecraft server and the web ide inside WSL.
rem Assumes this repository was cloned at ~/python-minecraft
rem in the default WSL distribution.

wsl.exe --cd ~ ./python-minecraft/stop.sh

pause
