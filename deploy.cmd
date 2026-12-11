@echo off
REM Publish D:\DS\P to cjoroot-dot/P (GitHub Pages)
REM Usage:  deploy.cmd "what changed"
setlocal
set "PS=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if exist "%ProgramFiles%\PowerShell\7\pwsh.exe" set "PS=%ProgramFiles%\PowerShell\7\pwsh.exe"
"%PS%" -NoProfile -ExecutionPolicy Bypass -File "%~dp0deploy.ps1" -Message %*
endlocal
