@echo off
REM CITCS Connect Development Server Startup Script
REM This script automatically starts both frontend and backend servers

echo.
echo ================================================================
echo   CITCS Connect - Automatic Development Server Startup
echo ================================================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ERROR: Node.js is not installed or not in PATH
    echo Please install Node.js from https://nodejs.org/
    echo.
    pause
    exit /b 1
)

REM Check if MySQL/XAMPP is running (optional check)
echo Checking for MySQL connection...
netstat -an | findstr "3306" >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo WARNING: MySQL might not be running!
    echo Please make sure XAMPP MySQL service is started.
    echo You can start it from XAMPP Control Panel.
    echo.
)

REM Install dependencies if needed
echo Checking dependencies...
if not exist "node_modules" (
    echo Installing root dependencies...
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo ERROR: Failed to install dependencies
        pause
        exit /b 1
    )
)

if not exist "backend\node_modules" (
    echo Installing backend dependencies...
    cd backend
    call npm install
    cd ..
    if %ERRORLEVEL% NEQ 0 (
        echo ERROR: Failed to install backend dependencies
        pause
        exit /b 1
    )
)

echo.
echo ================================================================
echo   Starting both servers...
echo ================================================================
echo.
echo Frontend will start on:  http://127.0.0.1:5173 (or next available port)
echo Backend will start on:   http://127.0.0.1:8000
echo.
echo Close this window to stop the servers.
echo.

REM Start both servers using npm
call npm run dev:all

pause
