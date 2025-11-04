@echo off
echo ===============================================
echo   Manufacturing Tracking System - Simple Mode
echo ===============================================
echo.
echo Starting React app (no Electron)...
echo.

REM Check if node_modules exists in project folder
if not exist "project\node_modules\" (
    echo Installing dependencies...
    cd project
    call npm install
    cd ..
)

echo.
echo Starting development server...
echo App will be available at: http://localhost:5173
echo.
echo Press Ctrl+C to stop
echo.

cd project
call npm run dev
