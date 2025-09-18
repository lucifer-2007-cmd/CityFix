@echo off
echo ========================================
echo    Next.js Project Local Setup ^& Run
echo ========================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Node.js is not installed or not in PATH
    echo Please install Node.js from https://nodejs.org/
    pause
    exit /b 1
)

REM Check if npm is available (using cmd to avoid PowerShell execution policy issues)
cmd /c "npm --version" >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: npm is not available
    pause
    exit /b 1
)

echo ✓ Node.js and npm are available
echo.

REM Create .env file if it doesn't exist
if not exist ".env" (
    echo Creating .env file...
    (
        echo # Database
        echo DATABASE_URL="file:./prisma/dev.db"
        echo.
        echo # NextAuth.js
        echo NEXTAUTH_URL="http://localhost:3000"
        echo NEXTAUTH_SECRET="your-secret-key-change-this-in-production"
        echo.
        echo # Email Configuration ^(optional^)
        echo EMAIL_FROM="noreply@localhost"
        echo EMAIL_SERVER_HOST="localhost"
        echo EMAIL_SERVER_PORT="587"
        echo EMAIL_SERVER_USER=""
        echo EMAIL_SERVER_PASSWORD=""
        echo.
        echo # Socket.IO
        echo SOCKET_IO_PORT="3000"
    ) > .env
    echo ✓ Created .env file
) else (
    echo ✓ .env file already exists
)
echo.

REM Install dependencies
echo Installing dependencies...
cmd /c "npm install"
if %errorlevel% neq 0 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)
echo ✓ Dependencies installed successfully
echo.

REM Generate Prisma client
echo Generating Prisma client...
cmd /c "npx prisma generate"
if %errorlevel% neq 0 (
    echo ERROR: Failed to generate Prisma client
    pause
    exit /b 1
)
echo ✓ Prisma client generated
echo.

REM Push database schema
echo Setting up database...
cmd /c "npx prisma db push"
if %errorlevel% neq 0 (
    echo ERROR: Failed to push database schema
    pause
    exit /b 1
)
echo ✓ Database schema pushed
echo.

REM Seed database if seed file exists
if exist "prisma\seed.ts" (
    echo Seeding database...
    cmd /c "npx tsx prisma/seed.ts"
    if %errorlevel% neq 0 (
        echo WARNING: Database seeding failed, but continuing...
    ) else (
        echo ✓ Database seeded successfully
    )
    echo.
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
