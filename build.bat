@echo off
cd /d "%~dp0"
where npm >nul 2>nul || (echo Install Node.js LTS from nodejs.org first & pause & exit /b)
call npm install && call npm run build
if errorlevel 1 (echo Build failed - see the message above) else (echo Done: dist\FriendOrFoe.exe)
pause
