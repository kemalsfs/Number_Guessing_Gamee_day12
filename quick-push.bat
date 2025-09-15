@echo off
echo Setting up Git repository...
git init
git add .
git commit -m "Initial commit"

echo.
echo Now you need to:
echo 1. Go to https://github.com/new
echo 2. Create a repository with the name: %~n1
echo 3. Copy the repository URL
echo 4. Run these commands:
echo    git remote add origin YOUR_REPO_URL
echo    git branch -M main
echo    git push -u origin main
echo.
pause
