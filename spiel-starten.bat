@echo off
title Among Us Clone - Launcher
echo ===================================================
echo 🚀 Starte Among Us Clone...
echo ===================================================
echo.

:: Pruefe ob node_modules existiert
if not exist "node_modules" (
    echo [1/3] Installiere Abhaengigkeiten...
    call npm install --no-audit --no-fund
)

:: Pruefe ob .next Build existiert
if not exist ".next" (
    echo [2/3] Erstelle Production Build...
    call npm run build
)

echo [3/3] Starte Server und oeffne Browser...
start "" http://localhost:3000

call npm start

pause
