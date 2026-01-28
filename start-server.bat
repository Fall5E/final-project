@echo off
echo ================================
echo Workout App - Backend Server
echo ================================
echo.

cd workout-app-db

echo Checking for node_modules...
if not exist "node_modules\" (
    echo Installing dependencies...
    call npm install
    echo.
)

echo Starting server on http://localhost:3000
echo Press Ctrl+C to stop the server
echo.
call npm start
