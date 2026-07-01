@echo off
echo ========================================
echo   GitHub Setup for MyKnowledge
echo ========================================
cd /d D:\MyKnowledge

echo Tao repo GitHub (can login truoc: gh auth login)...
gh repo create MyKnowledge --public --description "Personal knowledge management app"

echo Set remote origin...
git remote add origin https://github.com/vothanhhienag1996/MyKnowledge.git

echo Push code...
git push -u origin main

echo.
echo DONE! Repo: https://github.com/vothanhhienag1996/MyKnowledge
pause
