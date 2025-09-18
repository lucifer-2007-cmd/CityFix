# Batch Files for Local Development

This project includes several batch files to help you run the Next.js application locally on Windows.

## Available Batch Files

### 1. `run-project.bat` (Recommended for first-time setup)
This is the main setup script that will:
- Check if Node.js and npm are installed
- Create a `.env` file with required environment variables
- Install all project dependencies
- Generate Prisma client
- Set up the database schema
- Seed the database (if seed file exists)
- Start the development server

**Usage:**
```cmd
.\run-project.bat
```

### 2. `start-project.bat` (Quick start)
Use this when you've already run `run-project.bat` and just want to start the development server quickly.

**Usage:**
```cmd
.\start-project.bat
```

### 3. `build-and-run.bat` (Production build)
This script will:
- Build the project for production
- Start the production server

**Usage:**
```cmd
.\build-and-run.bat
```

## Prerequisites

- **Node.js**: Download and install from [nodejs.org](https://nodejs.org/)
- **Windows**: These batch files are designed for Windows Command Prompt

## What the Scripts Do

### Environment Setup
The scripts automatically create a `.env` file with the following variables:
```
DATABASE_URL="file:./prisma/dev.db"
NEXTAUTH_URL="http://localhost:3000"
NEXTAUTH_SECRET="your-secret-key-change-this-in-production"
EMAIL_FROM="noreply@localhost"
EMAIL_SERVER_HOST="localhost"
EMAIL_SERVER_PORT="587"
EMAIL_SERVER_USER=""
EMAIL_SERVER_PASSWORD=""
SOCKET_IO_PORT="3000"
```

### Database Setup
- Uses SQLite database (`prisma/dev.db`)
- Automatically pushes the Prisma schema
- Seeds the database with initial data (if available)

### Development Server
- Runs on `http://localhost:3000`
- Includes Socket.IO for real-time features
- Hot reload enabled for development

## Troubleshooting

### If you get "command not found" errors:
- Make sure Node.js is installed and added to your PATH
- Try running the batch file from Command Prompt instead of PowerShell

### If the database setup fails:
- Make sure you have write permissions in the project directory
- Check if the `prisma` folder exists

### If the server won't start:
- Check if port 3000 is already in use
- Make sure all dependencies are installed (`npm install`)

## Manual Commands

If you prefer to run commands manually:

```cmd
# Install dependencies
npm install

# Generate Prisma client
npx prisma generate

# Push database schema
npx prisma db push

# Seed database (optional)
npx tsx prisma/seed.ts

# Start development server
npm run dev

# Build for production
npm run build

# Start production server
npm start
```

## Project Features

This Next.js application includes:
- **Authentication**: NextAuth.js with OTP verification
- **Database**: Prisma ORM with SQLite
- **Real-time**: Socket.IO for live updates
- **UI Components**: shadcn/ui with Tailwind CSS
- **Maps**: Leaflet integration for location features
- **File Upload**: Image upload functionality
- **Notifications**: Real-time notification system

## Support

If you encounter any issues:
1. Check the console output for error messages
2. Ensure all prerequisites are installed
3. Try running the commands manually to isolate the issue
4. Check the main README.md for additional project information

