@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0"
set ARGS=
for /f "usebackq delims=" %%i in ("jvm-args.txt") do set ARGS=!ARGS! %%i
java %ARGS% -jar forge-1.12.2.jar nogui
endlocal
