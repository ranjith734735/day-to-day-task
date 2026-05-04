@echo off
REM Daily Housemaid Task App - Push to GitHub Script

echo.
echo ================================
echo.
echo  Push to GitHub Repository
echo.
echo ================================
echo.

REM Navigate to project
cd /d "C:\Users\admin\Documents\my app\todo_app"

REM Initialize Git
echo Step 1: Initializing Git repository...
git init

REM Configure Git
echo.
echo Step 2: Configuring Git user...
git config user.name "GitHub User"
git config user.email "user@github.com"

REM Add files
echo.
echo Step 3: Adding all files to Git...
git add .

REM Create commit
echo.
echo Step 4: Creating initial commit...
git commit -m "Initial commit: Daily housemaid task scheduler app"

REM Add remote
echo.
echo Step 5: Adding remote repository...
git remote add origin https://github.com/ranjith734735/day-to-day-task.git

REM Set branch to main
echo.
echo Step 6: Setting branch to main...
git branch -M main

REM Push to GitHub
echo.
echo Step 7: Pushing to GitHub...
echo Note: You may be prompted to authenticate with GitHub
echo.
git push -u origin main

echo.
echo ================================
echo Push Complete!
echo Repository: https://github.com/ranjith734735/day-to-day-task
echo ================================
echo.

pause
