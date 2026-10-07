@echo off
rem Reprise for Windows: runs reprise-init-win.ps1 next to this file.
rem ExecutionPolicy Bypass applies only to this run.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0reprise-init-win.ps1" %*
exit /b %ERRORLEVEL%
