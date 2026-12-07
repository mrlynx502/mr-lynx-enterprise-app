@echo off
setlocal
 title MR LYNX - Android APK Builder
 echo ================================================
 echo   MR LYNX COMPUTER CONSULTANT ENTERPRISE
 echo              Android APK Builder
 echo ================================================
 echo.
 where node >nul 2>nul
 if errorlevel 1 (
   echo Node.js was not found. Install the Node.js LTS version from https://nodejs.org/ then reopen this file.
   pause
   exit /b 1
 )
 echo Node.js detected:
 node --version
 echo.
 echo Step 1 of 3: Installing project dependencies...
 call npm install
 if errorlevel 1 (
   echo Dependency installation failed. Check your internet connection and try again.
   pause
   exit /b 1
 )
 echo.
 echo Step 2 of 3: Sign in to your Expo account.
 call npx eas-cli@latest login
 if errorlevel 1 (
   echo Expo login did not complete. Run this file again after resolving the login issue.
   pause
   exit /b 1
 )
 echo.
 echo Step 3 of 3: Starting the Android APK cloud build...
 call npx eas-cli@latest build --platform android --profile preview
 if errorlevel 1 (
   echo The build did not complete. Read the error above and try again.
   pause
   exit /b 1
 )
 echo.
 echo Build command finished. Open the build URL shown above to download your APK.
 echo Transfer the APK to your Android phone and open it to install.
 pause
