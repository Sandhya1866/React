@echo off
echo Building and Deploying Task Manager...
echo.

echo Step 1: Building Frontend for Production...
cd Frontend
call npm run build
if %errorlevel% neq 0 (
    echo Frontend build failed!
    pause
    exit /b 1
)

echo.
echo Step 2: Committing changes to Git...
cd ..
git add .
git commit -m "Production build and deployment updates"
git push origin main

echo.
echo Step 3: Deployment Instructions
echo.
echo Backend Deployment (Railway):
echo 1. Go to https://railway.app
echo 2. Connect your GitHub repository
echo 3. Select Backend folder
echo 4. Add environment variables
echo.
echo Frontend Deployment (Vercel):
echo 1. Go to https://vercel.com
echo 2. Import your GitHub repository
echo 3. Select Frontend folder
echo 4. Add REACT_APP_API_URL environment variable
echo.
echo Press any key to continue...
pause > nul