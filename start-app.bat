@echo off
echo ===============================================
echo   Manufacturing Tracking System - Desktop App
echo ===============================================
echo.
echo Starting application...
echo.

REM Check if node_modules exists in root
if not exist "node_modules\" (
    echo Installing Electron dependencies...
    call npm install
)

REM Check if node_modules exists in project folder
if not exist "project\node_modules\" (
    echo Installing React app dependencies...
    cd project
    call npm install
    cd ..
)

echo.
echo Launching desktop app...
echo.

call npm start
