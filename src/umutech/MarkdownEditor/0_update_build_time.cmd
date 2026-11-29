echo off
cd /d "%~dp0"
set TARGET=.\res\build_time.h
pwsh.exe ..\generate_build_time.ps1 %TARGET%
type %TARGET%
pause
