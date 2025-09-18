@echo off
echo ========================================
echo    Starting Next.js Project
echo ========================================
echo.

REM Check if .env file exists
if not exist ".env" (
    echo ERROR: .env file not found!
    echo Please run run-project.bat first to set up the project
    pause
    exit /b 1
)

REM Check if node_modules exists
if not exist "node_modules" (
    echo ERROR: Dependencies not installed!
    echo Please run run-project.bat first to set up the project
    pause
    exit /b 1
)

REM Start the development server
echo Starting development server...
echo.
echo ========================================
echo    Server will start on http://localhost:3000
echo    Press Ctrl+C to stop the server
echo ========================================
echo.

cmd /c "npm run dev:win"

REM If the server stops, pause to show any error messages
pause
