# CITCS Connect Development Server Startup Script (PowerShell)
# This script automatically starts both frontend and backend servers

Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "   CITCS Connect - Automatic Development Server Startup" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Check if Node.js is installed
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js found: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ ERROR: Node.js is not installed or not in PATH" -ForegroundColor Red
    Write-Host "  Please install Node.js from https://nodejs.org/" -ForegroundColor Yellow
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if MySQL/XAMPP is running
Write-Host "Checking for MySQL connection..." -ForegroundColor Yellow
$mysqlRunning = Test-NetConnection -ComputerName 127.0.0.1 -Port 3306 -WarningAction SilentlyContinue
if (-not $mysqlRunning.TcpTestSucceeded) {
    Write-Host "⚠ WARNING: MySQL might not be running!" -ForegroundColor Yellow
    Write-Host "  Please make sure XAMPP MySQL service is started." -ForegroundColor Yellow
    Write-Host "  You can start it from XAMPP Control Panel." -ForegroundColor Yellow
    Write-Host ""
}

# Install dependencies if needed
Write-Host "Checking dependencies..." -ForegroundColor Yellow
if (-not (Test-Path "node_modules")) {
    Write-Host "Installing root dependencies..." -ForegroundColor Cyan
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "✗ ERROR: Failed to install dependencies" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
}

if (-not (Test-Path "backend\node_modules")) {
    Write-Host "Installing backend dependencies..." -ForegroundColor Cyan
    Push-Location backend
    npm install
    Pop-Location
    if ($LASTEXITCODE -ne 0) {
        Write-Host "✗ ERROR: Failed to install backend dependencies" -ForegroundColor Red
        Read-Host "Press Enter to exit"
        exit 1
    }
}

Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "   Starting both servers..." -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Frontend will start on:  http://127.0.0.1:5173 (or next available port)" -ForegroundColor Green
Write-Host "Backend will start on:   http://127.0.0.1:8000" -ForegroundColor Green
Write-Host ""
Write-Host "Close this window to stop the servers." -ForegroundColor Yellow
Write-Host ""

# Start both servers
npm run dev:all
