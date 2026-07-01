@echo off
echo ========================================
echo   MyKnowledge - Build APK
echo ========================================
cd /d D:\MyKnowledge

echo [1/4] Building React...
call npm run build
if %errorlevel% neq 0 ( echo BUILD FAILED at npm run build & pause & exit /b 1 )

echo [2/4] Syncing Capacitor...
call npx cap sync android
if %errorlevel% neq 0 ( echo BUILD FAILED at cap sync & pause & exit /b 1 )

echo [3/4] Building APK...
cd android
call gradlew.bat assembleDebug
if %errorlevel% neq 0 ( echo BUILD FAILED at gradle & pause & exit /b 1 )
cd ..

echo [4/4] Copying APK...
copy android\app\build\outputs\apk\debug\app-debug.apk MyKnowledge_new.apk /Y
echo.
echo ========================================
echo   BUILD COMPLETE: MyKnowledge_new.apk
echo ========================================
pause
